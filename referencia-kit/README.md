# Maospix-CACHY-HYPR: kit para replicarlo en otra distro

Carpeta creada el 2026-12-06 a partir del sistema funcionando (PC del Celeron, CachyOS) y del repo
`../maospix-cachyos` (rama `main`). Es una **copia de referencia**: no está enlazada a nada y
borrarla no afecta al escritorio. El original sigue siendo `../maospix-cachyos`.

## Qué leer primero

1. **[DETALLES-TECNICOS.md](DETALLES-TECNICOS.md)**: cómo está hecho el sistema (pila, versiones,
   archivos, servicios, arranque, idioma, temas).
2. **[CAMBIOS-MAOSPIX.md](CAMBIOS-MAOSPIX.md)**: todo lo que MaosPix añadió o cambió sobre la base
   de CachyOS (`cachyos-hypr-noctalia`) y qué ideas vienen de Omarchy.
3. **[REPLICAR-EN-OTRA-DISTRO.md](REPLICAR-EN-OTRA-DISTRO.md)**: pasos para Arch puro, EndeavourOS,
   Fedora, openSUSE, Debian/Ubuntu, y qué piezas son propias de CachyOS.
4. **[instalar-usuario.sh](instalar-usuario.sh)**: copia la configuración en la carpeta personal de
   otra máquina, guardando antes una copia de lo que haya. No se ejecutó aquí.

## Contenido

| Carpeta | Qué hay |
|---|---|
| `config/hypr/` | Configuración de Hyprland (Lua, Hyprland ≥ 0.57) + `atajos.txt` |
| `config/noctalia/` | `config.toml` (barra en 3 cuadros, dock Omarchy, español) + paletas |
| `config/fastfetch/` | fastfetch con el escudo MaosPix |
| `bin/` | `maospix-menu`, `maospix-theme`, `maospix-bienvenida` |
| `temas/` | Tema MaosPix en formato Omarchy, colores de Itauguá, URLs de temas de la comunidad |
| `assets/` | Logo, 5 fondos, temas de GRUB y Plymouth |
| `usuario-extra/` | uwsm/env, kitty, GTK, qt6ct, fish, mimeapps (vienen de CachyOS, se usan tal cual) |
| `sistema/etc/` | os-release MaosPix, `/etc/default/grub`, `mkinitcpio.conf`, locale, vconsole, greetd |
| `sistema/hooks-pacman/` | Hooks de pacman `maospix-skel` y `maospix-os-release` con sus scripts |
| `base-cachyos/config-original/` | La configuración **original** de `cachyos-hypr-noctalia` 1.2.6-2 (sin tocar) |
| `diffs/` | `hypr.diff` y `noctalia.diff`: diferencia exacta entre CachyOS y MaosPix |
| `paquetes/` | PKGBUILD del paquete, paquetes explícitos, versiones, dependencias |
| `como-se-creo/` | Scripts que crearon ISO, VM y kits + `COMO-SE-CREARON.md` (sin las imágenes) |
| `iso-referencia/` | Scripts de post-instalación de la ISO, lista de paquetes y `BUILD-ISO.md` |
| `NOTAS.md`, `CREDITOS.md` | Copia de las notas y créditos del repo (2026-12-06) |

## Lo que NO se copió (a propósito)

- `~/.local/state/noctalia/settings.toml`: tiene ubicación del clima, monitores concretos y rutas
  personales. Lo relevante (dock con Dolphin y QEMU anclados, tema activo `ghostwire`) se describe
  en DETALLES-TECNICOS.md.
- Los repos de temas de Omarchy de terceros: solo sus URLs (`temas/temas-omarchy-instalados.txt`).
- Perfiles de Brave/Firefox, claves, historial, perfiles de red.
- Nada grande: ni ISOs, ni el disco qcow2 de la VM, ni los kits `.tar`, ni el perfil completo de archiso.
  Solo cómo se crearon (`como-se-creo/`). Siguen en `../iso-salida`, `../maospix-vm-build.*`, `../maospix-kit-*`.
