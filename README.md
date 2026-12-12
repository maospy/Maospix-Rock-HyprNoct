# MAOSPIX-ROCK-HYPRNOCT

Distro propia sobre **Arch Linux** puro, con el compositor **Hyprland** y el
shell **Noctalia** (barra, dock y paneles), todo preinstalado y con la
identidad visual MAOSPIX-ROCK (azul noche, cian y magenta). Es parte de la
familia maospix, creada por Marcos Olmedo (maospy) en Itauguá, Paraguay.

> Estado: en pruebas sobre hardware real (UEFI y BIOS/Legacy).
> La ISO pública se publicará pronto en SourceForge.

![Escritorio de MAOSPIX-ROCK-HYPRNOCT](docs/capturas/escritorio.jpg)

## Capturas

| | |
|---|---|
| ![Arranque de la ISO](docs/capturas/arranque.jpg) | ![Instalador: confirmar](docs/capturas/instalador.jpg) |
| ![Instalador: instalando](docs/capturas/instalando.jpg) | ![Acceso SDDM](docs/capturas/acceso.jpg) |
| ![Terminal con fastfetch](docs/capturas/terminal.jpg) | ![Menú de MaosPix](docs/capturas/menu.jpg) |
| ![Instalar apps: IA](docs/capturas/apps.jpg) | ![Temas](docs/capturas/temas.jpg) |
| ![Panel de control de Noctalia](docs/capturas/panel.jpg) | ![Fondo MAOSPIX-ROCK](assets/wallpapers/06-rock-melena.jpg) |

## Descargar

La ISO todavía no está publicada. Cuando esté, el enlace y su SHA256
aparecerán acá.

1. Grabala en un pendrive (Ventoy, `dd` o Balena Etcher).
2. Arrancá el live: el instalador se abre solo.
3. Elegí idioma, teclado, zona horaria, disco y usuario, y listo.

La instalación funciona **sin internet**: la ISO trae todos los paquetes.

## Qué trae

- **Hyprland + Noctalia** con barra, dock, panel de control y notificaciones.
- **Instalador propio** en la terminal (gum + archinstall, al estilo Omarchy),
  sin conexión a internet.
- Arranque con **Limine** o **GRUB**, pantalla de arranque Plymouth y acceso
  SDDM con tema MAOSPIX-ROCK.
- **Menú único** de MaosPix para temas, fondos, aplicaciones y ajustes.
- Temas propios (`maospix`, `paraguay`, `itaugua-py`) y los temas de la comunidad de Omarchy.
- Catálogo **Instalar apps** con programas de los repositorios oficiales y
  AUR (yay); Flatpak con Flathub ya configurado.
- Visor de imágenes Loupe, Chromium con uBlock Origin Lite, kitty, fastfetch.

## Estructura

- `instalador/`: el instalador (`maospix-instalar`) y la lista de paquetes.
- `iso/`: el perfil de archiso y `construir.sh`, que compila la ISO.
- `paquete/`: el paquete `maospix-arch-hypr-noct` con toda la configuración.
- `config/`: la configuración de Hyprland, Noctalia, fastfetch y demás.
- `sistema/`: archivos del sistema (`/etc`, catálogo de apps).
- `bin/`: los comandos `maospix-*`.
- `temas/`, `assets/`: temas, fondos, logos y arranque.
- `noctalia-plugins/`, `paquetes-propios/`: plugins y paquetes propios.
- `docs/`: notas técnicas.

## Compilar la ISO

En un Arch Linux con `archiso`:

```
MAOSPIX_DEPURACION=0 bash iso/construir.sh
```

La ISO queda en `~/maospix-iso-salida/`.

## Créditos

MAOSPIX-ROCK-HYPRNOCT no es una edición oficial ni está afiliada con Arch
Linux, Hyprland, Noctalia, CachyOS u Omarchy. Los proyectos usados y sus
licencias están en [`CREDITOS.md`](CREDITOS.md).
