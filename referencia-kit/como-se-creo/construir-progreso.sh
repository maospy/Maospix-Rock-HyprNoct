#!/bin/bash
# Construye la ISO (iso/construir.sh) mostrando una barra con porcentaje.
# El detalle completo queda en un registro nuevo junto al repositorio.
# Uso: bash iso/construir-progreso.sh
#
# Porcentaje aproximado por etapas (según las marcas del log):
#   0-3   paquete MaosPix y repositorio local
#   3-28  instalación de paquetes  ("installing X..." / total de la lista)
#   28-33 hooks posteriores         ("( k/N)")
#   33-35 GRUB, SYSLINUX y limpieza
#   35-95 compresión squashfs       ("a/b  NN%")
#   95-100 imagen ISO (xorriso)     ("NN.NN% done")
set -o pipefail
cd "$(dirname "$0")/.." || exit 1
LOG=$(mktemp -- "../maospix-iso.XXXXXXXX.log") || exit 1
printf 'Maospix-CACHY-HYPR. Registro: %s\n' "$LOG"
# Solicitar la credencial antes de redirigir la salida al medidor.
sudo -v || exit 1

inicio=$(date +%s)
bash iso/construir.sh 2>&1 | tee "$LOG" | stdbuf -o0 tr '\r' '\n' | awk -v inicio="$inicio" '
function barra(p, etapa,   n, b, i, t) {
    if (p < ult) p = ult; ult = p
    n = int(p / 2.5); b = ""
    for (i = 0; i < 40; i++) b = b (i < n ? "#" : ".")
    t = systime() - inicio
    printf "\r\033[K[%s] %3d%%  %02d:%02d  %s", b, p, int(t/60), t%60, etapa
    fflush()
}
BEGIN { ult = 0; total = 0; inst = 0; barra(0, "Preparando…") }
/==> Making package|Creando el paquete|==> Creando/  { barra(1, "Armando el paquete MaosPix") }
/repo-add|Agregando|Adding package/                 { barra(2, "Repositorio local") }
/Installing packages to/                            { barra(3, "Descargando paquetes"); fase = "pkg" }
fase == "pkg" && /^[a-z0-9-]+\/[^ ]+ +[^ ]+ +[0-9.]+ [KMG]iB/ { total++ }
/^installing |^instalando /                         { inst++; if (total > 0) barra(3 + 25 * inst / total, "Instalando paquetes (" inst "/" total ")") }
/^\( *[0-9]+\/[0-9]+\)/ {
    if (match($0, /[0-9]+\/[0-9]+/)) { split(substr($0, RSTART, RLENGTH), h, "/")
        if (h[2] > 0) barra(28 + 5 * h[1] / h[2], "Configurando el sistema (" h[1] "/" h[2] ")") }
}
/Setting up SYSLINUX|Setting up GRUB|Cleaning up in pacstrap/ { barra(33, "Preparando el arranque (GRUB/SYSLINUX)") }
/Creating SquashFS image/                           { barra(35, "Comprimiendo el sistema (squashfs)"); fase = "sq" }
fase == "sq" && / [0-9]+\/[0-9]+ +[0-9]+%/ {
    if (match($0, /[0-9]+%/)) { q = substr($0, RSTART, RLENGTH - 1) + 0
        if (match($0, /[0-9]+\/[0-9]+ +[0-9]+%/)) { split(substr($0, RSTART), w, "/"); grande = (w[2] + 0 > 100000) }
        if (grande) barra(35 + 60 * q / 100, "Comprimiendo el sistema (squashfs " q "%)") }
}
/Creating ISO image/                                { barra(95, "Creando la imagen ISO"); fase = "iso" }
/% done/ {
    if (match($0, /[0-9.]+% done/)) { q = substr($0, RSTART, RLENGTH - 6) + 0
        barra(95 + 5 * q / 100, "Creando la imagen ISO (" int(q) "%)") }
}
/^Listo: / { listo = $0 }
/ERROR|error: |failed|falló/ { err = $0 }
END {
    if (listo != "") { barra(100, "¡Terminado!"); printf "\n%s\n", listo }
    else { printf "\n"; if (err != "") print "Último error visto: " err }
}'
estado=$?
if [ $estado -eq 0 ] && grep -q "^Listo: " "$LOG"; then
    grep -E "^(SHA-256|Manifiesto): " "$LOG"
else
    echo "La construcción falló. Revisá las últimas líneas de $LOG:"
    tail -n 15 "$LOG"
    exit 1
fi
