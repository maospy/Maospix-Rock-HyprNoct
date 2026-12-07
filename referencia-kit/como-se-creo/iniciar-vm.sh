#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "${BASH_SOURCE[0]}")"
modo=${1:-instalar}
disco=cachyos-build.qcow2
fuentes=maospix-fuentes-compilacion.iso
instalador=cachyos-desktop-linux-261123.iso
[[ -f $disco && ! -L $disco && -f $fuentes && ! -L $fuentes ]] || {
    echo "Falta el disco virtual o el CD de fuentes." >&2
    exit 1
}
aceleracion=(-accel tcg,thread=multi -cpu max)
if [[ -r /dev/kvm && -w /dev/kvm ]]; then
    aceleracion=(-accel kvm -cpu host)
fi
arranque=(-boot order=c)
case $modo in
    instalar)
        [[ -f $instalador && ! -L $instalador ]] || {
            echo "Falta el medio oficial de CachyOS ya verificado." >&2
            exit 1
        }
        arranque=(-boot once=d,menu=on -drive "file=$instalador,media=cdrom,readonly=on,index=2")
        ;;
    compilar) ;;
    *) echo "Uso: bash iniciar-vm.sh [instalar|compilar]" >&2; exit 1 ;;
esac
exec qemu-system-x86_64 -machine q35 "${aceleracion[@]}" -m 4096 -smp 2 \
    -name Maospix-construccion -display gtk -device qemu-xhci -device usb-tablet \
    -qmp unix:consola-vm.sock,server=on,wait=off \
    -nic user,model=virtio-net-pci,hostfwd=tcp:127.0.0.1:18080-:8000 \
    -drive "file=$disco,format=qcow2,if=virtio" \
    -drive "file=$fuentes,media=cdrom,readonly=on,index=3" "${arranque[@]}"
