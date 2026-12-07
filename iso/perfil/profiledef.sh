#!/usr/bin/env bash
# shellcheck disable=SC2034
# Perfil de la ISO de Maospix-ARCH-HYPR-NOCT (derivado de releng de archiso, GPL-3.0).

iso_name="maospix-arch-hypr-noct"
iso_label="MAOSPIX_$(date --date="@${SOURCE_DATE_EPOCH:-$(date +%s)}" +%Y%m)"
iso_publisher="MaosPix <https://github.com/maospy>"
iso_application="Maospix-ARCH-HYPR-NOCT en vivo / instalador"
iso_version="$(date --date="@${SOURCE_DATE_EPOCH:-$(date +%s)}" +%Y.%m.%d)"
install_dir="arch"
buildmodes=('iso')
bootmodes=('bios.syslinux'
           'uefi.systemd-boot')
pacman_conf="pacman.conf"
airootfs_image_type="squashfs"
airootfs_image_tool_options=('-comp' 'zstd' '-Xcompression-level' '15' '-b' '1M')
file_permissions=(
  ["/etc/shadow"]="0:0:400"
  ["/etc/sudoers.d/00-maospix-live"]="0:0:440"
  ["/root"]="0:0:750"
  ["/root/.automated_script.sh"]="0:0:755"
  ["/root/.gnupg"]="0:0:700"
  ["/usr/local/bin/choose-mirror"]="0:0:755"
  ["/usr/local/bin/Installation_guide"]="0:0:755"
  ["/usr/local/bin/livecd-sound"]="0:0:755"
  ["/usr/local/bin/maospix-instalar"]="0:0:755"
  ["/usr/local/bin/maospix-live-preparar"]="0:0:755"
)
