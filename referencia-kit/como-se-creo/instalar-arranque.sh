#!/usr/bin/env bash
# Instala los temas de arranque MaosPix: GRUB (menú) y Plymouth (animación de inicio).
# Uso: sudo bash scripts/instalar-arranque.sh
# NOTA: desde el paquete maospix-cachy-hypr los temas ya vienen instalados; este script queda
# solo para sistemas sin el paquete. Si se usó antes de instalarlo, instalar el paquete con
# --overwrite '/usr/share/grub/themes/maospix/*' --overwrite '/usr/share/plymouth/themes/maospix/*'
# Para volver a CachyOS: restaurar /etc/default/grub.bak-FECHA, 'plymouth-set-default-theme -R cachyos'
# y 'grub-mkconfig -o /boot/grub/grub.cfg'.
set -euo pipefail

[[ $EUID -eq 0 ]] || { echo "Ejecutar con sudo."; exit 1; }

REPO=$(cd "$(dirname "$0")/.." && pwd)
FECHA=$(date +%Y%m%d-%H%M)

echo "== 1. Copiar los temas al sistema =="
install -d /usr/share/grub/themes /usr/share/plymouth/themes
rm -rf /usr/share/grub/themes/maospix /usr/share/plymouth/themes/maospix
cp -r "$REPO/assets/boot/grub/maospix"     /usr/share/grub/themes/maospix
cp -r "$REPO/assets/boot/plymouth/maospix" /usr/share/plymouth/themes/maospix
chown -R root:root /usr/share/grub/themes/maospix /usr/share/plymouth/themes/maospix

echo "== 2. GRUB: usar el tema MaosPix =="
cp -a /etc/default/grub "/etc/default/grub.bak-$FECHA"
echo "Copia de seguridad: /etc/default/grub.bak-$FECHA"
if grep -q '^GRUB_THEME=' /etc/default/grub; then
    sed -i "s|^GRUB_THEME=.*|GRUB_THEME='/usr/share/grub/themes/maospix/theme.txt'|" /etc/default/grub
else
    echo "GRUB_THEME='/usr/share/grub/themes/maospix/theme.txt'" >> /etc/default/grub
fi
grep '^GRUB_THEME' /etc/default/grub
grub-mkconfig -o /boot/grub/grub.cfg

echo "== 3. Plymouth: tema MaosPix y regenerar el initramfs =="
plymouth-set-default-theme -R maospix

echo "== 4. Comprobación =="
echo "-- Plymouth: $(plymouth-set-default-theme)"
grep -m1 'theme' /boot/grub/grub.cfg
echo
echo "Listo. Reiniciar para ver el menú de GRUB y la animación de arranque MaosPix."
