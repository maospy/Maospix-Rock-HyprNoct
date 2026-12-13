# MAOSPIX-ROCK-HYPRNOCT

Distro propia sobre **Arch Linux** puro, con el compositor **Hyprland** y el
shell **Noctalia** (barra, dock y paneles), todo preinstalado y con la
identidad visual MAOSPIX-ROCK (azul noche, cian y magenta). Es parte de la
familia maospix, creada por Marcos Olmedo (maospy) en Itauguá, Paraguay.
Web oficial: **[maospix.org](https://maospix.org)**.

[![Descargar MAOSPIX-ROCK-HYPRNOCT](https://a.fsdn.com/con/app/sf-download-button)](https://sourceforge.net/projects/maospix-rock-hyprnoct/files/latest/download)
[![Descargas](https://img.shields.io/sourceforge/dt/maospix-rock-hyprnoct.svg)](https://sourceforge.net/projects/maospix-rock-hyprnoct/files/)
[![Licencia GPL-3.0](https://img.shields.io/badge/licencia-GPL--3.0-blue.svg)](LICENSE)

> Primera versión pública: 2026.12.12. Probada en hardware real (UEFI y
> BIOS/Legacy) y en VirtualBox.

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

**[Descargar la ISO desde SourceForge](https://sourceforge.net/projects/maospix-rock-hyprnoct/files/maospix-rock-hyprnoct-2026.12.12-2122-x86_64.iso/download)**
(3,4 GB, x86_64).

| Versión | Archivo | SHA256 |
|---|---|---|
| 2026.12.12 | `maospix-rock-hyprnoct-2026.12.12-2122-x86_64.iso` | `2f066d161f627db3a2d1d43656725fbbdd7e78ca1bff7f81ee7eef59ac08308e` |

Para comprobar que la descarga está bien (en Linux):

```
sha256sum maospix-rock-hyprnoct-2026.12.12-2122-x86_64.iso
```

Tiene que dar exactamente el SHA256 de la tabla. En Windows:
`certutil -hashfile maospix-rock-hyprnoct-2026.12.12-2122-x86_64.iso SHA256`.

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
- Navegador Brave Origin (bloquea anuncios, sin cripto ni IA), visor de imágenes Loupe, kitty, fastfetch.
- Dock con kitty, Brave Origin, Dolphin y Bazaar (tienda de Flathub).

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

## Compilar la ISO tú mismo (avanzado, opcional)

**Para usar MAOSPIX-ROCK-HYPRNOCT no hace falta nada de esto:** basta con
descargar la ISO ya hecha. Esta sección es para quien quiera fabricar la ISO
a partir del código, por ejemplo para revisarla o modificarla.

Hace falta una PC con **Arch Linux**, unos 20 GB libres e internet (se
descargan todos los paquetes).

1. Instalá las herramientas:
   ```
   sudo pacman -S --needed archiso base-devel pacman-contrib git
   ```
2. Descargá el código:
   ```
   git clone https://github.com/maospy/Maospix-Rock-HyprNoct.git
   cd Maospix-Rock-HyprNoct
   ```
3. Compilá la ISO como usuario normal (pide la contraseña de sudo una vez):
   ```
   MAOSPIX_DEPURACION=0 bash iso/construir.sh
   ```
   `MAOSPIX_DEPURACION=0` hace la versión pública. Sin eso, el script agrega
   a la ISO la llave SSH de tu PC para revisar pruebas por SSH.

La ISO terminada (con su archivo `.sha256`) queda en `~/maospix-iso-salida/`.

## Ayuda

- **Documentación** (instalación, primeros pasos y atajos): [maospix.org/hyprnoct/docs](https://maospix.org/hyprnoct/docs/)
- **Novedades** de cada versión: [maospix.org/hyprnoct/novedades](https://maospix.org/hyprnoct/novedades/)
- **Foro** (preguntas, ideas y ayuda): [GitHub Discussions](https://github.com/maospy/Maospix-Rock-HyprNoct/discussions)
- **Reportar un error**: [GitHub Issues](https://github.com/maospy/Maospix-Rock-HyprNoct/issues)
- **Correo**: maospix.linux@gmail.com

## Licencia

MAOSPIX-ROCK-HYPRNOCT es software libre bajo la licencia
**GNU GPL-3.0** (ver [`LICENSE`](LICENSE)): puedes usarlo, estudiarlo,
modificarlo y compartirlo, siempre que lo que distribuyas siga siendo libre y
bajo la misma licencia. Los temas Paraguay e Itauguá son MIT y los
componentes externos conservan sus propias licencias.

## Créditos

MAOSPIX-ROCK-HYPRNOCT no es una edición oficial ni está afiliada con Arch
Linux, Hyprland, Noctalia, CachyOS u Omarchy. Los proyectos usados y sus
licencias están en [`CREDITOS.md`](CREDITOS.md).
