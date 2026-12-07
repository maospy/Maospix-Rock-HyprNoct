# Replicar MaosPix en otra distro

## 1. Qué es portable y qué es de CachyOS

| Pieza | ¿Portable? | Notas |
|---|---|---|
| `config/hypr`, `config/noctalia`, `config/fastfetch`, `bin/`, `temas/`, `assets/` | Sí | Es todo lo de MaosPix |
| Configuración base (`base-cachyos/config-original`) | Sí (texto) | Viene de `cachyos-hypr-noctalia` (GPL): GTK, qt6ct, kitty, uwsm/env, dolphinrc, mimeapps… |
| Kernel `linux-cachyos` | Solo Arch/CachyOS | En otra distro: kernel de la distro (no hace falta para el escritorio) |
| `cachyos-fish-config`, `cachyos-settings`, ananicy-cpp | Arch | Opcionales; en fish, quitar el `source` |
| Hooks de pacman, `os-release`, PKGBUILD | Solo pacman | En Fedora/Debian: reemplazar por un RPM/DEB o copiar a mano |
| Calamares/ISO | Solo archiso | Ver `como-se-creo/` |

## 2. Requisitos del escritorio

Programas: `hyprland` (con configuración **Lua**, ≥ 0.57 como el observado), `noctalia` (5.x),
`noctalia-greeter` + `greetd`, `uwsm`, `xdg-desktop-portal-hyprland`, `xdg-desktop-portal-gtk`,
`kitty`, `dolphin`, `kde-cli-tools`, `gnome-text-editor`, `gnome-calculator`, `swash`, `hyprpicker`,
`grim`, `slurp`, `wl-clipboard`, `brightnessctl`, `ddcutil`, `qt6ct`, `nwg-look`, `adw-gtk-theme`,
cursor **Bibata-Modern-Ice**, `noto-fonts` + emoji, una Nerd Font, `fastfetch`, `micro`, `btop`,
`python3` ≥ 3.11, `git`, `xorg-xhost`, PipeWire + WirePlumber, NetworkManager, un *secret service*
(gnome-keyring o kwallet). Navegador: Brave/Firefox. Respaldo: `qtile` (opcional).

Lista exacta de dependencias de CachyOS: `paquetes/deps-cachyos-hypr-noctalia.txt`.

## 3. Por distro

**Arch / EndeavourOS / Manjaro** (lo más directo):
```
sudo pacman -S --needed hyprland noctalia noctalia-greeter greetd uwsm xdg-desktop-portal-hyprland \
  xdg-desktop-portal-gtk kitty dolphin kde-cli-tools gnome-text-editor gnome-calculator swash \
  hyprpicker grim slurp wl-clipboard brightnessctl ddcutil qt6ct nwg-look adw-gtk-theme \
  noto-fonts noto-fonts-emoji ttf-meslo-nerd fastfetch micro btop python git xorg-xhost gnome-keyring
```
Verificar antes con `pacman -Si` cuáles existen en ese momento; el cursor Bibata y `brave-bin`
vienen de AUR (o copiar `~/.local/share/icons/Bibata-Modern-Ice` de CachyOS). Se puede reutilizar el
PKGBUILD quitando la dependencia `cachyos-hypr-noctalia` y metiendo `base-cachyos/config-original`
en el skel.

**Fedora / openSUSE / Debian / Ubuntu**: Hyprland y Noctalia no siempre están en los repos oficiales
ni en la versión necesaria. Comprobar en el momento (COPR/OBS/PPA o compilar desde
github.com/hyprwm/Hyprland y github.com/noctalia-dev/noctalia). Si el Hyprland disponible **no
admite Lua**, hay que traducir `config/hypr/*.lua` a `hyprland.conf` (los atajos y reglas son los
mismos; ver tablas en CAMBIOS-MAOSPIX.md y `config/hypr/atajos.txt`). No mezclar repos de Arch.

## 4. Pasos

1. Instalar los paquetes del punto 3.
2. Rutas del sistema que la configuración espera (con sudo, solo copia):
   ```
   sudo install -Dm644 assets/logo/*.png -t /usr/share/maospix/logo/
   sudo install -Dm644 temas/maospix/colors.toml -t /usr/share/maospix/themes/maospix/
   sudo install -Dm644 config/noctalia/palettes/maospix.json /usr/share/maospix/themes/maospix/noctalia.json
   sudo install -Dm644 assets/wallpapers/* -t /usr/share/maospix/themes/maospix/backgrounds/
   sudo install -Dm755 bin/maospix-* -t /usr/local/bin/
   ```
   (Alternativa sin sudo: cambiar las rutas `/usr/share/maospix/...` del `config.toml` y de fastfetch
   a `~/.local/share/maospix/...` y poner `bin/` en `~/.local/bin`.)
3. Configuración del usuario: `bash instalar-usuario.sh` (copia de seguridad previa automática).
4. Teclado: `/etc/vconsole.conf` con `XKBLAYOUT=latam` (o `localectl set-x11-keymap latam pc105`).
   Idioma: `LANG=es_PY.UTF-8` (o el que se quiera).
5. Pantalla de acceso: greetd con `command = "/usr/bin/noctalia-greeter-session"` (ver
   `sistema/etc/greetd-config.toml` y los scripts de `/usr/share/noctalia-greeter/`), luego
   `noctalia greeter-sync`. Habilitar `greetd.service`.
6. Entrar en la sesión **Hyprland (uwsm)**. Al primer inicio `maospix-theme init` aplica MaosPix.
7. Opcional: tema GRUB (`assets/boot/grub/maospix` → `/usr/share/grub/themes/`, `GRUB_THEME` en
   `/etc/default/grub`, regenerar `grub.cfg`) y Plymouth (`assets/boot/plymouth/maospix`,
   `plymouth-set-default-theme -R maospix`). Solo si la distro usa GRUB/Plymouth.
8. Ajustar en otra distro: `maospix-menu` → "Actualizar el sistema" usa `sudo pacman -Syu`
   (cambiar por `dnf upgrade`, `apt full-upgrade`, etc.); `os-release` no aplicarlo fuera de Arch.

## 5. Comprobación

- `hyprctl version`, `noctalia msg status`, `maospix-theme list`, `SUPER + F1` muestra atajos,
  `SUPER + ALT + Espacio` abre el menú, la barra muestra tres cuadros con borde cian.
- `SUPER + 1…0` cambia de espacio; la ñ funciona; capturas abren Swash.
