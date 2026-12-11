# Encargo: fondos e imágenes de marca para MAOSPIX-ROCK

Hola. Necesito imágenes nuevas para **MAOSPIX-ROCK**, una distribución Linux (Arch Linux + Hyprland + Noctalia). Junto a este documento van dos archivos de referencia:

- `Escudo Neón con León Cian.png`: el **logo oficial**. Es un escudo hexagonal neón con una cabeza de león blanca de perfil, melena roja, magenta y cian, y una banda con el texto **MAOSPIX-ROCK**.
- `León neón cyberpunk MAOSPIX-ROCK.png`: un **fondo ya aprobado**. Marca el estilo que buscamos.

**El león y el escudo deben ser siempre los mismos del logo.** No los rediseñes ni dibujes otro león. Úsalos tal cual, o una silueta fiel del mismo león.

---

## 1. Identidad visual

| Elemento | Valor |
|---|---|
| Nombre | **MAOSPIX-ROCK** (siempre en mayúsculas y con guion; "MAOSPIX" en blanco o plata, "ROCK" en rojo) |
| Lema opcional | `Arch · Hyprland · Noctalia` (Arch en cian, Hyprland en blanco, Noctalia en rojo o magenta) |
| Estilo | neón cyberpunk y tecnológico; oscuro, con brillos y líneas de luz |
| Fondo base | negro o azul noche muy oscuro, de `#05070D` a `#0B1222` |
| Cian neón | `#00E5FF` |
| Magenta | `#FF2D95` |
| Rojo neón | `#FF1F4B` |
| Blanco o plata | `#F2F5FA` |

Evita el violeta o lila como color principal (era la marca anterior) y el logo anterior del gato.

**Importante:** "ROCK" es solo un nombre propio, con un significado para sus creadores. **No tiene nada que ver con la música rock.** No uses guitarras, escenarios, conciertos, amplificadores, rayos de rock and roll, cuernos ni nada musical.

---

## 2. Fondos de escritorio (lo principal)

**Cantidad:** 6 fondos distintos.

**Formato:**
- **3840×2160** (4K, 16:9). El mínimo aceptable es 1920×1080.
- JPG con calidad alta, o WebP, de **3 MB como máximo** cada uno (van dentro de una ISO).
- Sin marcas de agua ni firma de la herramienta.

**Zonas que deben quedar despejadas** (el escritorio pone cosas encima):
- **Franja superior** (alrededor del 4 % de la altura): ahí va la barra. Nada de texto ni detalle importante.
- **Abajo en el centro** (alrededor del 8 % de la altura): ahí va el dock de aplicaciones.
- **Esquina inferior derecha** (alrededor del 25 % del ancho y el 35 % del alto): ahí van el reloj y el tiempo. No pongas el logo ni texto en esa esquina.
- El logo va **al centro** o **arriba a la izquierda o al centro**, nunca abajo a la derecha.

**Variedad, una idea por fondo:**
1. `01-rock-escudo`: el escudo del logo grande al centro, sobre líneas diagonales de luz cian y roja (como el fondo aprobado, pero con otra composición).
2. `02-rock-ciudad`: ciudad cyberpunk nocturna con lluvia y reflejos neón; el león aparece como letrero luminoso en un edificio.
3. `03-rock-circuito`: placa de circuitos o red de datos vista de cerca, con pistas que brillan en cian y rojo y convergen hacia el escudo.
4. `04-rock-horizonte`: horizonte synthwave (sol con franjas, rejilla en perspectiva) en cian y rojo, con la silueta del león pequeña en el sol.
5. `05-rock-minimal`: casi negro, solo un hexágono neón fino y el texto MAOSPIX-ROCK pequeño. Para quien quiere un escritorio limpio.
6. `06-rock-melena`: primer plano abstracto de la melena del león hecha de trazos de luz roja, magenta y cian, sin texto.

**Nombres de archivo:** exactamente `01-rock-escudo.jpg` … `06-rock-melena.jpg`, en minúsculas, sin espacios ni tildes.

---

## 3. Logo en limpio

1. `maospix-rock-logo.png`: el escudo completo con el texto, **1024×1024**, **fondo transparente** (PNG con canal alfa), conservando el brillo neón.
2. `maospix-rock-icono.png`: solo el escudo con el león, **sin el texto**, 1024×1024, fondo transparente. Se usará como ícono pequeño (64 px o menos), así que debe verse bien en tamaño chico.

---

## 4. Pantallas del sistema

| Archivo | Tamaño | Qué es | Notas |
|---|---|---|---|
| `fondo-acceso.jpg` | 3840×2160 | fondo de la pantalla donde se escribe la contraseña | Oscuro y tranquilo. El **centro debe quedar libre**, porque ahí va el cuadro de usuario y contraseña. Logo pequeño arriba o abajo. |
| `fondo-grub.png` | 1920×1080 | menú de arranque (texto blanco encima) | Muy oscuro y sin texto. Que el **centro y la mitad izquierda** queden lisos para que se lea el menú. |
| `arranque-logo.png` | 512×512, transparente | logo que aparece mientras arranca el sistema, sobre negro | Puede ser el mismo `maospix-rock-icono.png`. |

---

## 5. Entrega

Pon todo en una carpeta llamada `maospix-rock-imagenes/`:

```
maospix-rock-imagenes/
├── 01-rock-escudo.jpg
├── 02-rock-ciudad.jpg
├── 03-rock-circuito.jpg
├── 04-rock-horizonte.jpg
├── 05-rock-minimal.jpg
├── 06-rock-melena.jpg
├── maospix-rock-logo.png
├── maospix-rock-icono.png
├── fondo-acceso.jpg
├── fondo-grub.png
└── arranque-logo.png
```

Antes de entregar, revisa cada imagen:
- [ ] Tamaño exacto (`3840x2160`, `1024x1024`…).
- [ ] El texto dice **MAOSPIX-ROCK** bien escrito, sin letras deformadas. Si una imagen generada tiene el texto mal, mejor que no lleve texto.
- [ ] El león es el del logo.
- [ ] La esquina inferior derecha y la franja superior de los fondos están despejadas.
- [ ] Los PNG del logo tienen fondo realmente transparente, sin cuadros grises dibujados.
- [ ] Ningún archivo pesa más de 3 MB.
