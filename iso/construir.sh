#!/usr/bin/env bash
# Construye la ISO de Maospix-ARCH-HYPR-NOCT.
# Uso (como usuario normal, en una terminal: pedirá la contraseña de sudo una vez):
#     bash iso/construir.sh 2>&1 | tee ~/maospix-iso.log
# Resultado: ~/maospix-iso-salida/maospix-arch-hypr-noct-FECHA-x86_64.iso (+ .sha256)
set -euo pipefail

REPO=$(dirname -- "$(dirname -- "$(realpath -e -- "${BASH_SOURCE[0]}")")")
TRABAJO="${MAOSPIX_TRABAJO:-$HOME/maospix-iso-trabajo}"
SALIDA="${MAOSPIX_SALIDA:-$HOME/maospix-iso-salida}"

[[ $EUID -ne 0 ]] || { echo "Ejecutar como usuario normal (el script usa sudo solo para mkarchiso)." >&2; exit 1; }
for h in mkarchiso makepkg repo-add sha256sum; do
    command -v "$h" >/dev/null || { echo "Falta $h. Instalar: sudo pacman -S --needed archiso base-devel pacman-contrib" >&2; exit 1; }
done

echo "==> Limpiando el área de trabajo $TRABAJO"
if [[ -d "$TRABAJO" ]]; then sudo rm -rf -- "$TRABAJO"; fi
mkdir -p "$TRABAJO"/{paquete,repo} "$SALIDA"

echo "==> 1/4 Construyendo el paquete maospix-arch-hypr-noct"
# makepkg toma los archivos del repo ($startdir/..): se copia el repo entero a un lugar temporal
mkdir -p "$TRABAJO/fuente"
tar -C "$REPO" --exclude=./.git --exclude=./referencia-kit --exclude=./paquete/pkg --exclude=./paquete/src \
    --exclude='*.pkg.tar.*' -cf - . | tar -C "$TRABAJO/fuente" -xf -
( cd "$TRABAJO/fuente/paquete" && PKGDEST="$TRABAJO/repo" makepkg -f --nodeps --noconfirm >/dev/null )
repo-add -q "$TRABAJO/repo/maospix-local.db.tar.gz" "$TRABAJO"/repo/*.pkg.tar.zst
ls -1 "$TRABAJO/repo"

echo "==> 2/4 Preparando el perfil"
PERFIL="$TRABAJO/perfil"
cp -a "$REPO/iso/perfil" "$PERFIL"
sed -i "s|@REPO_LOCAL@|$TRABAJO/repo|" "$PERFIL/pacman.conf"
# Repo local dentro de la ISO (lo usa el instalador)
install -d "$PERFIL/airootfs/opt/maospix/repo"
cp -a "$TRABAJO"/repo/. "$PERFIL/airootfs/opt/maospix/repo/"
# Tema MaosPix para el GRUB de la ISO (UEFI): mkarchiso copia grub/ a /boot/grub de la ISO
install -d "$PERFIL/grub/themes"
cp -r "$REPO/assets/boot/grub/maospix" "$PERFIL/grub/themes/maospix"
# Módulo smbios para que el GRUB del live detecte VirtualBox (ver grub/grub.cfg)
install -Dm644 /usr/lib/grub/x86_64-efi/smbios.mod "$PERFIL/grub/x86_64-efi/smbios.mod"
# Instalador
install -Dm755 "$REPO/instalador/maospix-instalar" "$PERFIL/airootfs/usr/local/bin/maospix-instalar"
install -Dm644 "$REPO/instalador/maospix-generar-config.py" "$REPO/instalador/paquetes.txt" \
               -t "$PERFIL/airootfs/usr/share/maospix/instalador/"

# ISO de prueba: deja entrar por SSH a liveuser con la clave de esta PC (para revisar registros).
# Para una ISO pública: MAOSPIX_DEPURACION=0 bash iso/construir.sh
if [[ "${MAOSPIX_DEPURACION:-1}" == 1 && -s "$HOME/.ssh/id_ed25519.pub" ]]; then
    echo "    (ISO de PRUEBA: con acceso SSH de depuración para liveuser)"
    install -Dm644 "$HOME/.ssh/id_ed25519.pub" "$PERFIL/airootfs/etc/maospix-depuracion/authorized_keys"
fi

echo "==> 3/4 mkarchiso (pide sudo una sola vez; tarda bastante)"
# Todo lo que necesita root va en una sola llamada a sudo: si no, tras ~20 min de mkarchiso
# el permiso de sudo ya expiró y pediría la contraseña otra vez al final.
U_ID=$(id -u); G_ID=$(id -g)
sudo sh -c '
    unshare --mount --propagation private -- mkarchiso -v -w "$1/work" -o "$1/iso" "$2" || exit 1
    chown -R "$3:$4" "$1/iso"
    rm -rf -- "$1/work"
' maospix "$TRABAJO" "$PERFIL" "$U_ID" "$G_ID"

echo "==> 4/4 Resultado"
# Las ISOs anteriores pasan a anteriores/ para que en la carpeta quede solo la nueva
mkdir -p "$SALIDA/anteriores"
find "$SALIDA" -maxdepth 1 -name '*.iso*' -exec mv -t "$SALIDA/anteriores/" {} +
ISO_ORIG=$(ls -1 "$TRABAJO"/iso/*.iso | head -1)
ISO="$SALIDA/maospix-arch-hypr-noct-$(date +%Y.%m.%d-%H%M)-x86_64.iso"
mv -- "$ISO_ORIG" "$ISO"
( cd "$SALIDA" && sha256sum "$(basename "$ISO")" > "$(basename "$ISO").sha256" )
ls -lh "$ISO"
cat "$ISO.sha256"
echo "Listo."
