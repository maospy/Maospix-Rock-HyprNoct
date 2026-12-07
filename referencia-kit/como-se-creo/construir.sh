#!/usr/bin/env bash
# Construir en un entorno desechable, como usuario normal.
set -euo pipefail
shopt -s nullglob

fallar() { printf 'Error: %s\n' "$*" >&2; exit 1; }
[[ $EUID -ne 0 ]] || fallar "Ejecutar como usuario normal."

REPO=$(realpath -e -- "$(dirname -- "${BASH_SOURCE[0]}")/..")
BASE=$(dirname -- "$REPO")
for comando in git mkarchiso makepkg repo-add xorriso unshare sudo; do
    command -v "$comando" >/dev/null || fallar "Falta $comando."
done

RAIZ_SALIDA="$BASE/iso-salida"
[[ ! -L "$RAIZ_SALIDA" ]] || fallar "iso-salida es un enlace simbólico."
mkdir -p -- "$RAIZ_SALIDA"
[[ $(realpath -e -- "$RAIZ_SALIDA") == "$RAIZ_SALIDA" ]] ||
    fallar "iso-salida no coincide con su ruta canónica."

VERSION=$(date -u +%Y.%m.%d)
SALIDA=$(mktemp -d -- "$RAIZ_SALIDA/v3-$VERSION.XXXXXXXX")
TRABAJO=$(mktemp -d -- "$BASE/iso-build.XXXXXXXX")
LOCAL="$TRABAJO/repo-local"
mkdir -- "$LOCAL" "$TRABAJO/paquetes"
printf 'Trabajo: %s\nSalida: %s\n' "$TRABAJO" "$SALIDA"
# mktemp crea un directorio privado. mkarchiso y pacman nunca reutilizan el workdir anterior.

echo "== 1. Paquete maospix-cachy-hypr =="
(cd "$REPO/paquete" && BUILDDIR="$TRABAJO/paquetes" PKGDEST="$LOCAL" makepkg --nodeps --noconfirm)

echo "== 2. Repo local (maospix-cachy-hypr) =="
repo-add "$LOCAL/maospix-local.db.tar.gz" "$LOCAL"/*.pkg.tar.zst
{
    printf 'Commit: '
    git --no-optional-locks -C "$REPO" rev-parse HEAD
    git --no-optional-locks -C "$REPO" status --short
    pacman -Q archiso mkinitcpio-archiso
    (cd "$LOCAL" && sha256sum -- *.pkg.tar.zst)
} > "$SALIDA/compilacion.txt"

echo "== 3. Perfil ArchISO =="
cp -a -- "$REPO/iso/perfil" "$TRABAJO/perfil"
# Escapar caracteres de reemplazo de sed en la ruta de compilación.
ruta_repo=$(printf '%s\n' "$LOCAL" | sed 's/[&|\\]/\\&/g')
sed -i "s|@REPO_LOCAL@|$ruta_repo|" "$TRABAJO/perfil/pacman.conf"
sed -i "s/CACHYOS_VERSION=\"GIT\"/CACHYOS_VERSION=\"$VERSION v3\"/" "$TRABAJO/perfil/grub/grub.cfg"
printf '%s v3\n' "$VERSION" > "$TRABAJO/perfil/airootfs/etc/version-tag"

echo "== 4. mkarchiso =="
sudo unshare --mount --propagation private -- mkarchiso -v -w "$TRABAJO/work" \
    -o "$SALIDA" "$TRABAJO/perfil" 2>&1 | tee "$SALIDA/mkarchiso.log"

imagenes=("$SALIDA"/*.iso)
(( ${#imagenes[@]} == 1 )) && [[ -s ${imagenes[0]} ]] ||
    fallar "mkarchiso no dejó exactamente una imagen ISO válida."
NOMBRE="maospix-cachy-hypr-$VERSION-x86_64-v3-${SALIDA##*.}"
mv -- "${imagenes[0]}" "$SALIDA/$NOMBRE.iso"
(cd "$SALIDA" && sha256sum -- "$NOMBRE.iso" > "$NOMBRE.iso.sha256")
xorriso -abort_on FAILURE -osirrox on -indev "$SALIDA/$NOMBRE.iso" \
    -extract /arch/pkglist.x86_64.txt "$SALIDA/$NOMBRE.paquetes.txt"
printf 'Listo: %s\n' "$SALIDA/$NOMBRE.iso"
printf 'SHA-256: %s\n' "$SALIDA/$NOMBRE.iso.sha256"
printf 'Manifiesto: %s\n' "$SALIDA/$NOMBRE.paquetes.txt"
