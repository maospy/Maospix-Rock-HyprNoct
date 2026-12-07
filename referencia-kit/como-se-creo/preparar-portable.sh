#!/usr/bin/env bash
# Prepara una instalación de CachyOS (GRUB) para que el disco arranque en cualquier PC x86-64.
# Uso: sudo bash scripts/preparar-portable.sh
set -euo pipefail

[[ $EUID -eq 0 ]] || { echo "Ejecutar con sudo."; exit 1; }

ESP=/boot/efi
FECHA=$(date +%Y%m%d-%H%M)

echo "== 1. Repos genéricos =="
if grep -E '^\[[^]]*-(v3|v4|znver4)\]' /etc/pacman.conf; then
    echo "ERROR: hay repos optimizados (arriba). Quitarlos y ejecutar 'pacman -Syuu' antes de seguir."
    exit 1
fi
echo "OK: sin repos -v3/-v4/-znver4."

echo "== 2. Paquetes: Qtile de respaldo, microcódigo y drivers libres =="
pacman -S --needed --noconfirm qtile intel-ucode amd-ucode mesa vulkan-intel vulkan-radeon

echo "== 3. Initramfs sin 'autodetect' (con todos los drivers) =="
if grep -qE '^HOOKS=.*\bautodetect\b' /etc/mkinitcpio.conf; then
    cp -a /etc/mkinitcpio.conf "/etc/mkinitcpio.conf.bak-$FECHA"
    sed -i -E '/^HOOKS=/ s/ ?\bautodetect\b//' /etc/mkinitcpio.conf
    echo "Copia de seguridad: /etc/mkinitcpio.conf.bak-$FECHA"
fi
grep '^HOOKS' /etc/mkinitcpio.conf
mkinitcpio -P

echo "== 4. GRUB: archivo de arranque de respaldo EFI/BOOT/BOOTX64.EFI =="
# --removable escribe solo la ruta genérica que buscan todas las placas;
# no toca la entrada ya registrada en la NVRAM de esta PC.
grub-install --target=x86_64-efi --efi-directory="$ESP" --removable
grub-mkconfig -o /boot/grub/grub.cfg

echo "== 5. Comprobación final =="
echo "-- Repos:";     grep '^\[' /etc/pacman.conf
echo "-- HOOKS:";     grep '^HOOKS' /etc/mkinitcpio.conf
echo "-- Drivers en el initramfs:"
lsinitcpio /boot/initramfs-linux-cachyos.img | grep -oE '(nvme|ahci|xhci-pci|i915|amdgpu)\.ko[^/]*$' | sort -u
echo "-- Respaldo EFI:"; ls -l "$ESP/EFI/BOOT/BOOTX64.EFI"
echo
echo "Listo. En la PC de destino: UEFI, Secure Boot desactivado, SATA en AHCI."
