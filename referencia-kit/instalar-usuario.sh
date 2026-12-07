#!/usr/bin/env bash
# Copia la configuración MaosPix a la carpeta personal del usuario actual.
# - No usa sudo y no borra nada: antes de copiar, guarda lo que haya en
#   ~/.config/maospix-respaldo-FECHA/.
# - Las rutas del sistema (/usr/share/maospix, bin) se instalan aparte: ver REPLICAR-EN-OTRA-DISTRO.md.
set -euo pipefail

[[ $EUID -ne 0 ]] || { echo "Ejecutar como usuario normal, no como root." >&2; exit 1; }
ORIGEN=$(dirname -- "$(realpath -e -- "${BASH_SOURCE[0]}")")
CONF=${XDG_CONFIG_HOME:-$HOME/.config}
RESPALDO="$CONF/maospix-respaldo-$(date +%Y%m%d-%H%M%S)"

# Configuración base de CachyOS (GTK, qt6ct, kitty, uwsm…) y encima la de MaosPix.
BASE="$ORIGEN/base-cachyos/config-original"
MAOSPIX="$ORIGEN/config"

# Si un destino es un enlace simbólico (como en la PC de desarrollo, donde apunta al repo),
# copiar encima escribiría dentro del destino del enlace: detenerse.
for dir in "$BASE" "$MAOSPIX"; do
    for item in "$dir"/* ; do
        if [[ -L "$CONF/$(basename -- "$item")" ]]; then
            echo "$CONF/$(basename -- "$item") es un enlace simbólico; no se copia nada. Revisarlo a mano." >&2
            exit 1
        fi
    done
done

mkdir -p -- "$RESPALDO"
for dir in "$BASE" "$MAOSPIX"; do
    for item in "$dir"/* ; do
        nombre=$(basename -- "$item")
        if [[ -e "$CONF/$nombre" && ! -e "$RESPALDO/$nombre" ]]; then
            cp -a -- "$CONF/$nombre" "$RESPALDO/"   # copia de seguridad (si era enlace, se guarda el enlace)
        fi
    done
done

mkdir -p -- "$CONF"
cp -a -- "$BASE/." "$CONF/"
cp -a -- "$MAOSPIX/." "$CONF/"
rm -f -- "$CONF/noctalia/palettes/.gitignore"

echo "Configuración MaosPix copiada en $CONF"
echo "Respaldo de lo anterior: $RESPALDO"
echo "Falta (con sudo): logo, fondos y tema en /usr/share/maospix y bin/ en el PATH."
