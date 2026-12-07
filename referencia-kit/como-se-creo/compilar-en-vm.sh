#!/usr/bin/env bash
set -euo pipefail
[[ $EUID -ne 0 ]] || { echo "Ejecutar como usuario normal dentro de la VM." >&2; exit 1; }
CD=$(dirname -- "$(realpath -- "${BASH_SOURCE[0]}")")
NOMBRE=maospix-kit-v3-sin-eurooffice.tar.gz
cd -- "$CD"
sha256sum -c -- "$NOMBRE.sha256"

TRABAJO=$(mktemp -d -- "$HOME/maospix-v3.XXXXXXXX")
mkdir -- "$TRABAJO/iso-salida"
tar -xzf "$NOMBRE" -C "$TRABAJO"
SALIDA="$TRABAJO/iso-salida"
printf 'Archivos de esta ejecución: %s\n' "$SALIDA"
python3 -m http.server 8000 --bind 0.0.0.0 --directory "$SALIDA" > "$TRABAJO/transferencia.log" 2>&1 &
SERVIDOR=$!
trap 'kill "$SERVIDOR" 2>/dev/null || true' EXIT
estado=0
bash "$TRABAJO/maospix-cachyos/iso/construir.sh" 2>&1 | tee "$SALIDA/compilacion.log" || estado=$?
printf 'Resultado de la compilación: %s\n' "$estado" | tee "$SALIDA/resultado.txt"
echo "Transferencia activa. Pulsa Ctrl+C solo después de recuperar la salida."
wait "$SERVIDOR"
