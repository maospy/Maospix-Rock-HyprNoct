# Detalles técnicos de Maospix-CACHY-HYPR

Datos leídos del sistema en marcha el 2026-12-06 (solo lectura). Equipo: PC del Celeron G5905.

## 1. Pila del sistema

| Capa | Componente | Versión observada | Origen |
|---|---|---|---|
| Base | CachyOS (Arch) rolling | — | repos `[cachyos] [core] [extra] [multilib]` (genéricos x86-64, **sin** `-v3/-v4`) |
| Kernel | `linux-cachyos` | 7.3.5-2 | CachyOS |
| Kernel respaldo | `linux-cachyos-lts` | 6.18.64-1 | CachyOS |
| Compositor | Hyprland, **configuración en Lua** | 0.57.2-2 | extra |
| Shell (barra, dock, paneles, lanzador, notificaciones, bloqueo, OSD, portapapeles) | Noctalia 5 (C++ nativo, ya no Quickshell) | 5.6.0-2 | extra · github.com/noctalia-dev/noctalia (MIT) |
| Pantalla de acceso | noctalia-greeter sobre greetd | 1.7.2-1 / 0.10.3-2 | extra |
| Sesión | uwsm (`hyprland-uwsm.desktop`) | 0.27.2-1 | extra |
| Config base | `cachyos-hypr-noctalia` | 1.2.6-2 | cachyos (GPL) |
| Identidad MaosPix | `maospix-cachy-hypr` | 2026.12.02 | paquete propio (`paquetes/PKGBUILD`) |
| Sesión de respaldo | Qtile | 0.37.1-1 | extra |
| Terminal / shell | kitty 0.51.1 / fish 4.9.3 (`cachyos-fish-config`) | | |
| Archivos | Dolphin 26.08.3 (en mosaico) | | |
| Navegador | Brave (`brave-bin`, en el dock) y Firefox (por defecto en `$BROWSER`) | | |
| Capturas | `noctalia msg screenshot-*` → Swash 1.5.1 (editor) | | |
| Color | hyprpicker 0.4.8 | | |
| Portales | xdg-desktop-portal-hyprland 1.5.0 + -gtk 1.15.3 | | |
| Audio | PipeWire 1.6.12 + WirePlumber 0.5.19 | | |
| Red | NetworkManager 1.58.1, systemd-resolved | | |
| Arranque | GRUB 2.16 (tema MaosPix) + Plymouth (tema `maospix`) | | |
| Disco | Btrfs + snapper + `grub-btrfs` (snapshots en el menú de GRUB) + btrfs-assistant | | |

Lista completa: `paquetes/explicitos.txt` (182 paquetes) y `paquetes/todos-con-version.txt`.

## 2. Cómo está montada la configuración

- En la máquina de desarrollo, `~/.config/hypr`, `~/.config/noctalia`, `~/.config/fastfetch` son
  **enlaces simbólicos** al repo (`maospix-cachyos/config/...`), `~/.local/share/maospix` → `assets/`
  y `~/.local/share/maospix-bin` → `bin/`.
- En un sistema instalado con el paquete, todo va a rutas del sistema:
  - `/usr/bin/maospix-{menu,theme,bienvenida}`
  - `/usr/share/maospix/{logo,themes/maospix,os-release,skel}`
  - `/usr/share/grub/themes/maospix`, `/usr/share/plymouth/themes/maospix`
  - Hook pacman `maospix-skel`: copia `/usr/share/maospix/skel/.` → `/etc/skel/` tras instalar o
    actualizar `maospix-cachy-hypr` **o** `cachyos-hypr-noctalia` (así MaosPix siempre gana).
  - Hook pacman `maospix-os-release`: reescribe `/etc/os-release` tras actualizar `filesystem`.
- La configuración depende de estas rutas fijas: `/usr/share/maospix/themes/maospix/backgrounds/`,
  `/usr/share/maospix/logo/maospix-128.png` (lanzador) y `maospix-512.png` (fastfetch). Al replicar,
  hay que crearlas o cambiar las rutas en `config/noctalia/config.toml` y `config/fastfetch/config.jsonc`.

## 3. Hyprland (`config/hypr/`)

- `hyprland.lua` carga 12 módulos de `config/` y, al final, `~/.local/state/maospix/hypr-tema.lua`
  (bordes del tema activo, generado por `maospix-theme`; con `pcall` para que no falle si no existe).
- **Sintaxis Lua (`hl.config`, `hl.bind`, `hl.window_rule`…)**: requiere un Hyprland con soporte de
  configuración Lua (el observado es 0.57.2). Un Hyprland más viejo solo lee `hyprland.conf` y
  habría que traducir. Ver REPLICAR-EN-OTRA-DISTRO.md.
- Aspecto (`decorations.lua`, sin cambios de CachyOS): gaps 3/8, borde 2 px, redondeo 10, opacidad
  activa 0,95 / inactiva 0,85, blur 5×4. Animaciones (`animations.lua`): curvas `quick`, resorte `easy`, slide.
- Entrada (`inputs.lua`, **MaosPix**): el teclado se lee de `/etc/vconsole.conf` (XKBLAYOUT, XKBVARIANT,
  XKBMODEL, XKBOPTIONS); si no hay, `latam`. Aceleración `flat`. Gestos: 4 dedos horizontal = espacio,
  3 dedos abajo/arriba/izquierda = cerrar/pantalla completa/flotante.
- `misc.lua`: swallow de terminales, VRR 3, `direct_scanout = 2`, `xwayland.force_zero_scaling`,
  sin noticias ni pedidos de donación.
- Monitores: `preferred / auto / auto` (nada fijado al hardware). `variables.lua`: TERMINAL=kitty,
  FILE_MANAGER=dolphin, BROWSER=firefox, EDITOR=gnome-text-editor, CALCULATOR=gnome-calculator, 3
  espacios por monitor (`NUM_WPM`). Espacios 1–3 persistentes.
- Atajos: ver `config/hypr/atajos.txt` (lista en español, la que muestra `SUPER + F1`). Atajos por
  *keycode* (`code:10`…`code:19`) para que funcionen con cualquier distribución de teclado.
- `xdph.conf`: `screencopy { allow_token_by_default = true }`.
- Autostart (`autostart.lua`): `dbus-update-activation-environment`, `noctalia`, `xhost +SI:localuser:root`
  y `maospix-theme init; maospix-bienvenida`.

## 4. Noctalia (`config/noctalia/config.toml`)

- `ui_scale = 1.20`, `[shell] lang = "es"`, `setup_wizard_enabled = false`, agente polkit de Noctalia,
  apps lanzadas como servicios systemd.
- **Barra (la pieza más personalizada):** flotante a 8 px de los bordes, fondo transparente, sin
  sombra ni blur, 35 px, escala 1,10, esquinas rectas. Tres cuadros (`capsule_group`) con borde
  `primary`, relleno `surface` al 95 %, padding 8:
  - `izquierda`: launcher (logo MaosPix), reloj `HH:MM  día dd/mm/aa`, temperatura, GPU, RAM.
  - `centro`: espacios de trabajo (píldoras), ventana activa.
  - `derecha`: multimedia (oculta sin reproducción), bandeja, notificaciones, red, volumen, sesión (rojo).
- **Dock estilo Omarchy 4.5:** esquinas rectas, borde 2 px `primary`, opacidad 0,95, sin ampliación,
  sombra ni blur, con puntos. Anclados en el config: kitty, Brave, EuroOffice (el paquete quita
  EuroOffice). En el estado del usuario (`settings.toml`) además: Dolphin y QEMU.
- Menú de sesión flotante, centrado: bloquear (1), cerrar sesión (2), suspender (3), reiniciar (4),
  apagar (5), con cuenta atrás de 3 s en los tres últimos.
- Capturas: no se guardan directo, se mandan a Swash (`pipe_command`).
- Tema: `source = "custom"`, `custom_palette = "maospix"`, modo oscuro. Plantillas que Noctalia
  aplica: btop, gtk3, gtk4, kcolorscheme, kitty, qt, alacritty.
- Fondos: `/usr/share/maospix/themes/maospix/backgrounds`, por defecto `01-neon-horizonte.jpg`.
- **Estado actual del usuario** (no copiado): tema activo `ghostwire`, fondo de ghostwire en DP-2 e
  Itauguá en VGA-1, capturas en `~/Imágenes` como JPEG.

## 5. Paleta MaosPix

| Rol | Color |
|---|---|
| Fondo (navy) | `#0f1524` |
| Acento / primary (cian) | `#4fd8e8` |
| Secondary (azul) | `#88a8d8` |
| Tertiary / hover (violeta) | `#b393f5` |
| Error | `#f2878f` |
| Texto | `#e6ecff` |
| Borde activo Hyprland | degradado `4fd8e8 → b393f5 → ff40c8`, 45° |

Formatos: `config/noctalia/palettes/maospix.json` (paleta v2 de Noctalia) y `temas/maospix/colors.toml`
(formato Omarchy). Las otras paletas de `config/noctalia/palettes/` las generó `maospix-theme`.

## 6. Programas propios (`bin/`)

- **`maospix-menu`** (bash, usa `noctalia dmenu`): menú único `SUPER + ALT + Espacio`. Submenús:
  Aplicaciones, Temas, Fondos, Capturas, Portapapeles, Utilidades (emojis, calculadora, btop,
  cafeína, luz nocturna, no molestar), Configuración (ajustes, editar Hyprland/Noctalia con micro,
  atajos, recargar, bienvenida on/off), Actualizar (`sudo pacman -Syu` en kitty — **cambiar en otra
  distro**), Sistema (con confirmación). `maospix-menu <submenú>` abre uno directo.
- **`maospix-theme`** (Python 3.11+, usa `tomllib`): instala temas de Omarchy por URL git y los
  aplica: `colors.toml` (o `alacritty.toml`) → paleta de Noctalia + `hypr-tema.lua`; `backgrounds/` →
  fondos; `icons.theme` → iconos si están instalados; `noctalia.json` (extensión MaosPix) tiene
  prioridad. Temas en `~/.local/share/maospix-themes/` y `/usr/share/maospix/themes/`. Estado en
  `~/.local/state/maospix/tema`. Comandos: `list current install set remove backgrounds init`.
- **`maospix-bienvenida`**: notificación con los atajos principales al iniciar sesión; se desactiva con
  `~/.config/maospix/sin-bienvenida`.

Dependencias de los scripts: `noctalia`, `hyprctl`, `kitty`, `uwsm`, `micro`, `btop`, `hyprpicker`,
`gnome-calculator`, `git`, `python3`, `gsettings`.

## 7. Variables de entorno y apariencia (de CachyOS, sin cambios)

- `~/.config/uwsm/env`: `QT_QPA_PLATFORM="wayland;xcb"`, `QT_QPA_PLATFORMTHEME=qt6ct`,
  `ELECTRON_OZONE_PLATFORM_HINT=auto`, cursor `Bibata-Modern-Ice` 24, `BROWSER=firefox`, `TERM=xterm-kitty`.
- `/etc/profile.d/Hyprland.sh`: si solo hay NVIDIA → `GBM_BACKEND=nvidia-drm`, `EGL_PLATFORM=wayland`.
- GTK: `adw-gtk3`, preferir oscuro; colores de Noctalia en `gtk.css`. Qt: qt6ct, estilo Fusion,
  iconos `breeze`, colores `qt6ct/colors/noctalia.conf`, diálogos GTK3.
- kitty: `background_opacity 0.6`, `cursor_trail 1`, `window_padding_width 25`,
  `include themes/noctalia.conf` (lo genera Noctalia).
- fish: `source /usr/share/cachyos-fish-config/cachyos-config.fish` (copia de referencia en `usuario-extra/fish/`).
- Fuentes: noto-fonts, noto-fonts-emoji, noto-fonts-cjk, ttf-meslo-nerd, awesome-terminal-fonts.

## 8. Sistema

- Servicios: greetd, NetworkManager, systemd-resolved, bluetooth, avahi, ufw, sshd, ananicy-cpp,
  systemd-oomd, timesyncd, fstrim.timer, snapper-cleanup.timer, grub-btrfs-snapper.path,
  cachyos-rate-mirrors.timer. Usuario: pipewire, pipewire-pulse, wireplumber, xdg-user-dirs.
- Sesiones: `hyprland.desktop`, `hyprland-uwsm.desktop`, qtile (Wayland y X11).
- greetd (`/etc/greetd/config.toml`): `vt = 1`, `command = "/usr/bin/noctalia-greeter-session"`,
  usuario `greeter`. Fondo y colores con `noctalia greeter-sync`.
- Idioma: `LANG=es_PY.UTF-8`; consola `la-latin1`; X11/Wayland `latam pc105`,
  `terminate:ctrl_alt_bksp`. Carpetas personales en español.
- `/etc/os-release`: `Maospix-CACHY-HYPR (basado en CachyOS)`, `ID=maospix-cachy-hypr`,
  `ID_LIKE="cachyos arch"`, `LOGO=maospix`.
- initramfs (`mkinitcpio.conf`): `HOOKS=(base systemd microcode modconf block keyboard sd-vconsole plymouth filesystems)`,
  **sin `autodetect`** (portable: el disco arranca en otras PCs). Microcódigo Intel y AMD.
- GRUB (`/etc/default/grub`): `GRUB_THEME=/usr/share/grub/themes/maospix/theme.txt`, cmdline
  `nowatchdog nvme_load=YES splash loglevel=3`, os-prober activo, `GRUB_TOP_LEVEL` = kernel normal.
  ESP en `/boot/efi` con `EFI/BOOT/BOOTX64.EFI` de respaldo (`--removable`).
- Plymouth `maospix` (two-step, escudo neón sobre `#0f1524`, barra cian, textos en español).
- Gráficos: mesa, vulkan-intel, vulkan-radeon, intel-media-driver (sin NVIDIA propietario).

## 9. Lecciones técnicas registradas (importantes al replicar)

- **ISA**: CachyOS instala repos `-v3` en CPUs con AVX2; ese disco no arranca en CPUs x86-64-v2
  (instrucción ilegal). MaosPix usa solo repos genéricos.
- **GRUB + Btrfs**: GRUB lee mal kernels *dispersos* (con huecos) en Btrfs → "fin prematuro del
  fichero". Arreglo: reescribir `/boot/vmlinuz-*` con `cp --sparse=never`.
- Calamares de CachyOS salta `grubcfg` si no se eligió GRUB en `packagechooser_bootloader` → parche
  en `iso-referencia/calamares-aplicar.sh`.
- El instalador de CachyOS deja `LANG=en_US` aunque se elija español → `maospix-idioma-teclado`.
- Ventanas flotantes más altas que 768 px tapaban los botones → reglas `max_size` en `windowrules.lua`.
- Blur y animaciones pesan en gráficas modestas (UHD 610): pendiente un perfil ligero.
