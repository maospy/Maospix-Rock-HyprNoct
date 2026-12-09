#!/usr/bin/env bash
# Instala el escritorio XFCE en esta PC (y la actualiza, como corresponde en Arch).
# Uso:  bash instalar-xfce.sh      después, para entrar al escritorio:  startxfce4
sudo pacman -Syu --needed xorg-server xorg-xinit xfce4 xfce4-terminal mousepad ristretto \
    xfce4-screenshooter thunar-archive-plugin && echo && echo "Listo. Para abrir el escritorio escribe:  startxfce4"
