#!/bin/sh
set -eu

# Lo ejecuta el hook 46 al instalar cachyos-calamares en la ISO.
# 1) Pone la configuración MaosPix sobre la de CachyOS.
rm -f /etc/calamares/settings.conf
cp -a /usr/share/maospix/calamares/. /etc/calamares/

# 2) grubcfg de CachyOS solo actúa si se eligió "grub" en la pantalla
#    packagechooser_bootloader, que MaosPix no muestra (siempre usa GRUB).
#    Sin esto /etc/default/grub queda de fábrica: "Arch Linux", sin tema
#    y arrancando el kernel LTS.
f=/usr/lib/calamares/modules/grubcfg/main.py
sed -i 's/^\( *bootloader = libcalamares\.globalstorage\.value("packagechooser_bootloader")\)$/\1 or "grub"/' "$f"
if ! grep -Fq 'value("packagechooser_bootloader") or "grub"' "$f"; then
    echo "MAOSPIX: no se pudo parchear $f (¿cambió cachyos-calamares?)" >&2
    exit 1
fi
