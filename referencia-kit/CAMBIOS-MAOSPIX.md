# Qué añadió MaosPix sobre CachyOS (y qué tomó de Omarchy)

Comparado contra `cachyos-hypr-noctalia` 1.2.6-2 (copia original en `base-cachyos/config-original/`).
Diferencias exactas: `diffs/hypr.diff` y `diffs/noctalia.diff`.

## Archivos de Hyprland cambiados (6 de 14)

| Archivo | Cambio MaosPix |
|---|---|
| `hyprland.lua` | Carga al final `~/.local/state/maospix/hypr-tema.lua` (bordes del tema activo) |
| `config/autostart.lua` | `maospix-theme init; maospix-bienvenida` al iniciar |
| `config/binds.lua` | Ver tabla de atajos |
| `config/inputs.lua` | Teclado leído de `/etc/vconsole.conf`, `latam` por defecto (CachyOS: fijo) |
| `config/windowrules.lua` | Flotantes ≤ 92 %×80 % de pantalla; diálogos abrir/guardar y portal GTK centrados al 70 %×75 %; Swash centrado 90 %×80 %; **Dolphin ya no flota** |
| `atajos.txt` | Nuevo: lista de atajos en español |

Sin cambios (idénticos a CachyOS): animations, colors, decorations, environment, misc, monitors,
variables, workspaces, xdph.conf.

## Atajos cambiados

| Atajo | CachyOS | MaosPix |
|---|---|---|
| `SUPER + 1…0` | Foco al monitor 1/2/3 | **Ir al espacio 1–10** (como Omarchy) |
| `SUPER + SHIFT + 1…0` | Mover ventana al monitor | **Mover ventana al espacio 1–10 y seguirla** |
| `SUPER + CTRL + ALT + 1/2/3` | — | Foco al monitor (lo que antes era SUPER+N) |
| `SUPER + SHIFT + CTRL + ALT + 1/2/3` | — | Mover ventana al monitor |
| `SUPER + ALT + Espacio` | Ventana flotante | **Menú único MaosPix** |
| `SUPER + SHIFT + Espacio` | — | Ventana flotante |
| `SUPER + F1` | — | Lista de atajos |
| `SUPER + CTRL + Espacio` | — | Siguiente fondo del tema (como Omarchy) |

## Noctalia cambiado

| Opción | CachyOS | MaosPix |
|---|---|---|
| Barra | Pegada al borde, fondo, esquinas cóncavas 12 px, widgets sueltos + un grupo | Flotante (8 px), transparente, **3 cuadros** rectos con borde de acento |
| Dock | Por defecto | Estilo Omarchy 4.5: recto, borde 2 px, sin zoom/sombra/blur; kitty + Brave anclados |
| Idioma | Del sistema | `lang = "es"` fijo |
| Asistente inicial | Activo | Desactivado (pisaba fondo y paleta) |
| Tema | Colores del fondo (`source = "wallpaper"`) | Paleta fija `maospix` |
| Fondos | — | `/usr/share/maospix/themes/maospix/backgrounds` |
| Reloj | `HH:MM día mm/dd/aa` | `HH:MM  día dd/mm/aa` |
| Lanzador | Icono | Logo MaosPix |

## Componentes nuevos (no existen en CachyOS)

1. **Menú único** `maospix-menu` (idea de Omarchy, hecho sobre `noctalia dmenu`).
2. **Temas de Omarchy** con `maospix-theme`: lee `colors.toml`/`alacritty.toml`, genera paleta de
   Noctalia (que se propaga a kitty, GTK, Qt, btop) y bordes de Hyprland; fondos e iconos.
3. **Bienvenida** con atajos (`maospix-bienvenida`).
4. **Identidad**: logo/escudo, 5 fondos neón, paleta navy-cian-violeta, tema GRUB, tema Plymouth,
   fastfetch con escudo y línea de agradecimiento a CachyOS, `os-release` propio.
5. **Tema Itauguá** (repo `../itaugua-py`, github.com/maospy/Itaugua-py): ñandutí, 8 fondos WebP.
6. **Paquete `maospix-cachy-hypr`** + hooks de pacman que mantienen `/etc/skel` y `/etc/os-release`.
7. **Español/latam en todo**: Noctalia, locale `es_PY`, teclado que sigue a `vconsole.conf`.
8. **Portabilidad**: repos genéricos, initramfs sin `autodetect`, ucode Intel+AMD, Vulkan Intel+AMD,
   `BOOTX64.EFI` de respaldo, Qtile como sesión de rescate.
9. **ISO** (archiso derivado de CachyOS-Live-ISO, Calamares offline): sesión en vivo directa en
   Hyprland+Noctalia; post-instalación propia (ver `iso-referencia/`).

## Ideas de Omarchy 4.5 aplicadas / pendientes

- Hecho: menú único, formato de temas `colors.toml`, `SUPER + N` = espacio N, siguiente fondo con
  `SUPER + CTRL + Espacio`, dock plano de bordes rectos.
- Pendiente: modo escritorio tradicional, agentes de código opcionales, perfil ligero (sin blur ni animaciones).
- No se copió nada de Waybar/Walker/Mako/Hyprlock de Omarchy: lo hace todo Noctalia.
