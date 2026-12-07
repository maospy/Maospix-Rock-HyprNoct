# Distro nueva MaosPix: notas (2026-12-01)

## Decidido
- Base CachyOS + Hyprland + Noctalia, con identidad MaosPix e ideas útiles de Omarchy.
- El nombre lo elige maospy. Todavía no está elegido.
- Público: cualquier equipo x86-64, modesto o moderno. No diseñar según el hardware de la PC de prueba.

## Estado (actualizado 2026-12-01)
- CachyOS reinstalado en la PC del Celeron G5905 con Hyprland 0.57.2 (configuración en Lua) + Noctalia (`cachyos-hypr-noctalia`).
- Repos genéricos comprobados: solo `[cachyos]`, `[core]`, `[extra]` y `[multilib]`.
- **Gestor de arranque: GRUB**, ESP en `/boot/efi`. Decidido: maospy prefiere GRUB a systemd-boot y se queda con GRUB (también para MaosPix). Los pasos de abajo que hablan de systemd-boot hay que hacerlos con GRUB.
- Este directorio es un repo git. `~/.config/hypr` y `~/.config/noctalia` son enlaces a `config/hypr` y `config/noctalia`.
- Atajos cambiados: `SUPER + N` va al espacio N (1–10), `SUPER + SHIFT + N` mueve la ventana allí. Los atajos de monitor pasaron a `SUPER + CTRL + ALT + N`.
- Disco portable (2026-12-01, `scripts/preparar-portable.sh`): Qtile, `amd-ucode` y `vulkan-radeon` instalados; initramfs sin `autodetect` (~66 MB, kernels normal y LTS); `EFI/BOOT/BOOTX64.EFI` creado con `grub-install --removable`. Copia de la configuración anterior: `/etc/mkinitcpio.conf.bak-20261201-2217`.
- GRUB muestra los snapshots de Btrfs (snapper): si una actualización rompe el sistema, se arranca desde un snapshot.
- Reinicio en la PC del Celeron comprobado (2026-12-01 22:20): arranca bien. Pendiente: probar el disco en la PC del trabajo.

## Siguiente paso (sesión del 2026-12-02, en la PC del trabajo)
Hecho el 2026-12-01: Hyprland + Noctalia instalados, disco portable, identidad MaosPix (paleta, logo, fondos, GRUB, Plymouth, greeter), menú único y temas de Omarchy (`maospix-theme`).

1. **Elegir el nombre** de esta edición (Hyprland sobre CachyOS). Las otras ediciones se llaman Maospix-ARCH-KDE, XFCE, NIRI y COSMIC (ver maospix-web).
2. **Crear la ISO** de MaosPix Hypr sobre CachyOS:
   - Ver cómo arma CachyOS su ISO (su propio perfil de archiso + Calamares) y partir de ahí, en vez de archiso desde cero.
   - Incluir: repos genéricos x86-64 (o la opción "portable" en el instalador), Hyprland + Noctalia, la configuración de este repo, `bin/` (maospix-menu, maospix-theme), `themes/maospix`, temas de GRUB y Plymouth, Qtile de respaldo, GRUB, Btrfs con snapshots.
   - Calamares en español; teclado latam.
   - Probar en máquina virtual.
3. Al llegar al trabajo: comprobar que el disco arrancó bien en esa PC (BIOS en UEFI, Secure Boot desactivado, SATA en AHCI).

### Avances del 2026-12-02 (PC del trabajo: i3-4160 Haswell, Intel HD 4400, 15 GB, monitor VGA 1366x768)
- El disco arrancó bien en esta PC sin tocar nada.
- fastfetch con el escudo MaosPix (`config/fastfetch/config.jsonc`, enlazado en `~/.config/fastfetch`): imagen en kitty, etiquetas en español. Fuera de kitty (TTY) muestra el logo de texto de CachyOS: falta un logo MaosPix en texto.
- Decidido: la ISO arranca **directo en nuestro Hyprland + Noctalia MaosPix** (con Brave, kitty, menú, temas), no en KDE como la de CachyOS. Lo que se ve en vivo es lo que se instala.
- Cómo hace CachyOS su ISO (repo CachyOS-Live-ISO): perfil archiso con sesión en vivo KDE; Calamares en modo *online* se actualiza desde internet al abrirse, hace pacstrap y deja elegir escritorio; elige repos según el CPU (de ahí los `-v3`).
- Plan de la ISO: (1) empaquetar la configuración MaosPix como paquete pacman propio en un repo (GitHub Pages); (2) perfil archiso derivado del de CachyOS con sesión en vivo MaosPix Hypr; (3) Calamares propio: marca MaosPix, español, sin elegir escritorio, opción "portable" (repos genéricos); (4) probar en máquina virtual.
- **Nombre decidido: Maospix-CACHY-HYPR.** Honrar a CachyOS (kernel `linux-cachyos`, repos y base): créditos visibles en `os-release`, fastfetch, instalador y README.
- Dock estilo Omarchy 4.5 (`[dock]` en `config/noctalia/config.toml`): esquinas rectas, borde de 2 px del color de acento, sin ampliación, sombra ni desenfoque.
- Bienvenida al iniciar sesión (`bin/maospix-bienvenida`, desde `autostart.lua`): notificación con los atajos principales. Se desactiva desde el menú (Configuración) o con `~/.config/maospix/sin-bienvenida`. `SUPER + F1` abre la lista completa de atajos.
- Barra flotante (8 px de los bordes) con esquinas rectas y borde de acento, a juego con el dock; distinta de la barra completa de Omarchy.
- **Paquete `maospix-cachy-hypr`** (`paquete/PKGBUILD`, se construye con `cd paquete && makepkg -f`):
  - Depende de `cachyos-hypr-noctalia` (no lo reemplaza): honra a CachyOS y sigue recibiendo sus mejoras.
  - Instala `maospix-menu`, `maospix-theme` y `maospix-bienvenida` en `/usr/bin`; logo, tema MaosPix y fondos en `/usr/share/maospix`; temas de GRUB y Plymouth; `CREDITOS.md`.
  - La configuración de usuario va en `/usr/share/maospix/skel` y el hook `maospix-skel` la copia sobre `/etc/skel` cada vez que se instala o actualiza este paquete o `cachyos-hypr-noctalia`.
  - El hook `maospix-os-release` pone `/etc/os-release` como "Maospix-CACHY-HYPR (basado en CachyOS)" (`ID=maospix-cachy-hypr`, `ID_LIKE="cachyos arch"`). Vigilar si alguna herramienta de CachyOS depende de `ID=cachyos`.
  - fastfetch muestra la línea "Base: CachyOS, con su kernel optimizado. ¡Gracias!".
  - La configuración usa rutas del sistema (`/usr/share/maospix/...`, programas en el PATH), ya no enlaces en la carpeta personal.
  - `maospix-theme init` (en autostart) aplica el tema MaosPix en el primer inicio de sesión; los temas del sistema están en `/usr/share/maospix/themes`.
- Barra rehecha: sin fondo, tres cuadros separados (grupos `izquierda`, `centro`, `derecha`) con esquinas rectas y borde de acento.
- Idioma y teclado: el instalador de CachyOS dejó `LANG=en_US.UTF-8` (solo formatos en es_PY) y teclado `us`, aunque se eligió español. Noctalia toma el idioma del sistema (no tiene opción propia en el config). Arreglo: `localectl set-locale LANG=es_PY.UTF-8`, `localectl set-x11-keymap latam pc105` y `localectl set-keymap la-latin1`. Teclado físico: latinoamericano.
- Hyprland lee el teclado de `/etc/vconsole.conf` (XKBLAYOUT, XKBVARIANT…) en `inputs.lua`; si no hay, usa `latam`. Así sigue al que se elija en el instalador de la ISO. Revisar en la ISO que Calamares deje bien idioma y teclado.
- **Idioma y teclado en la ISO (requisito: español y latam sin tocar nada):**
  - Noctalia: `lang = "es"` en `[shell]` de `config/noctalia/config.toml` (la opción existe aunque `config-get` no la muestre si no está puesta).
  - Sesión en vivo: `iso/airootfs/etc/locale.conf` (`LANG=es_PY.UTF-8`), `vconsole.conf` (`latam`, `la-latin1`), `locale.gen` y el hook `40-maospix-locale-gen` que genera los idiomas al armar la ISO. Así Calamares abre en español con `latam` preseleccionado.
  - Después de instalar: `iso/calamares/maospix-idioma-teclado.sh` (shellprocess tras locale/keyboard): si `LANG` quedó en inglés y `LC_TIME` en español, pasa `LANG` a español; si no hay teclado, `latam`; consola `la-latin1` si el teclado es `latam`. Respeta un `us` elegido a propósito.
- Calamares de la ISO: contraseñas fáciles permitidas (`iso/calamares/modules/users.conf`, basado en el de CachyOS: `passwordRequirements: nonempty: true`, `allowWeakPasswords: true`, `allowWeakPasswordsDefault: true`).
- En la PC del trabajo ya se aplicó `localectl` (es_PY, latam, la-latin1): la ñ funciona. El paquete chocó con los temas de GRUB/Plymouth copiados a mano por `instalar-arranque.sh` (idénticos): instalar con `--overwrite`.
- EuroOffice instalado en la PC (9.3.8, `euro-office-bin` compilado a mano). Va en la ISO.
- EuroOffice: es `euro-office-bin` del AUR (fork de ONLYOFFICE; el PKGBUILD baja el .deb oficial de github.com/Euro-Office/DesktopEditors con sha256, sin scripts de instalación). Se compila a mano con `makepkg`; para la ISO irá en el repo propio de MaosPix.

### ISO (armada el 2026-12-02, falta construirla y probarla en máquina virtual)
- **Construir:** `sudo pacman -S --needed archiso mkinitcpio-archiso squashfs-tools pacman-contrib` y luego, en kitty: `bash iso/construir.sh 2>&1 | tee ~/maospix-iso.log`. Usa `../iso-trabajo` (temporal, varios GB) y deja la ISO en `../iso-salida`.
- `iso/construir.sh`: compila `maospix-cachy-hypr`, arma un repo local `maospix-local` con él y `euro-office-bin` (de `../aur/euro-office-bin`), copia el perfil y corre `mkarchiso`.
- `iso/perfil/`: copia del perfil de CachyOS-Live-ISO (commit en `ORIGEN.txt`, GPL-3.0) adaptada:
  - `packages.x86_64` = paquetes de este sistema + lo que la ISO de CachyOS usa para instalar, arrancar en vivo y soporte de hardware/VM. Sin KDE.
  - Sesión en vivo: greetd entra directo a Hyprland como `liveuser` (hook `45-maospix-greetd-live`); dock con "Instalar Maospix-CACHY-HYPR", kitty, Brave y EuroOffice. Español y `latam` desde el arranque.
  - Menú de arranque (GRUB/syslinux) en español con fondo MaosPix.
- **Instalador: Calamares de CachyOS en modo offline** (`airootfs/etc/calamares/`): copia el sistema en vivo al disco (lo que se ve es lo que se instala, sin internet). Branding `maospix`; GRUB con tema MaosPix y `BOOTX64.EFI` de respaldo; Plymouth `maospix`; initramfs sin `autodetect` (portable); repos genéricos x86-64 (portable); Btrfs por defecto; zona America/Asuncion; usuario con fish; contraseñas fáciles.
- `maospix-post-instalacion limpieza|final` (shellprocess): idioma/teclado, quita el initramfs y servicios de la sesión en vivo, deja greetd con el greeter de Noctalia, quita el sudo sin contraseña, inicializa las llaves de pacman y borra el instalador.
- **Primera ISO construida** (2026-12-02, 4,0 GB, sha256 `af4cfbf7…dd04`), sin probar: en la PC del trabajo la virtualización está apagada en el BIOS ("VMX disabled by BIOS"). Plan: reconstruirla en casa con los cambios de abajo y probarla en máquina virtual (`qemu-desktop edk2-ovmf`, revisar que exista `/dev/kvm`) o con el Ventoy en una PC real.
- `construir.sh` corregido: el `chown` final pedía la contraseña de nuevo y, si nadie la ponía, cortaba el script antes del sha256.
- Arreglado para la próxima ISO (2026-12-02): en 1366x768 las ventanas flotantes (diálogo "Guardar" de Brave/Firefox, editor de capturas Swash) eran más altas que la pantalla y los botones quedaban tapados por la barra. Reglas en `config/hypr/config/windowrules.lua`: flotantes con tamaño máximo 92%x80% de la pantalla; diálogos de abrir/guardar y Swash centrados y a medida.
- Carpetas personales: la instalación de CachyOS las creó en inglés (Pictures…) por el LANG en inglés. Se pasaron a español con `LC_ALL=es_PY.UTF-8 xdg-user-dirs-update --force`. En la ISO salen en español porque el sistema en vivo y el instalado quedan con `LANG=es_PY.UTF-8` (verificar al probar).
- Al pasar las carpetas a español hay que corregir también los Lugares de Dolphin (`~/.local/share/user-places.xbel`, rutas `file:///home/USUARIO/Pictures`…). En la ISO no debería pasar: las carpetas nacen en español. Verificar al probar.
- Dolphin: la configuración de CachyOS lo abría flotante (regla en `windowrules.lua`); se quitó y ahora va en mosaico.
- Capturas: Noctalia las abre en Swash (editor); arriba a la derecha están Guardar (flecha abajo) y Copiar.
- Tema **Itauguá** publicado (2026-12-02): https://github.com/maospy/Itaugua-py (carpeta local `../itaugua-py`). 8 fondos ilustrados con IA (ChatGPT) en WebP, colores del ñandutí. Commits con el correo noreply de GitHub (el privado lo rechaza). Idea: incluirlo como tema del sistema en el paquete/ISO, igual que `maospix`.
- Pendiente: `maospix-cachy-hypr` y `euro-office-bin` quedan instalados pero sin repo para actualizarse; publicar el repo MaosPix (GitHub Pages) y agregarlo al `pacman.conf` instalado.

## Plan posterior
- Crear el repo con script de instalación sobre CachyOS limpio.
- ISO con archiso y Calamares en español, Btrfs con snapshots; probar en máquina virtual.
- Detectar el nivel de CPU (x86-64, v3, v4) y usar los repos que correspondan, con x86-64 genérico como base.
- De Omarchy 4.5: menú único, cambio de tema global, modo escritorio tradicional opcional, agentes de código opcionales.
- Usar nombre y logo propios; conservar licencias y créditos.

## Referencias
- https://github.com/maospy
- https://maospy.github.io/maospix-web/
- Repos útiles: maospy-hypr, omarchy-paraguay

## Incidente: el disco no arrancó en otra PC (2026-12-01)
- CachyOS se instaló en una placa ASUS H97M-PLUS (Haswell, con AVX2). El instalador eligió los repos `cachyos-v3`, `cachyos-core-v3` y `cachyos-extra-v3`.
- Al pasar el disco (Seagate ST500DM002) a la MSI H510M-A PRO con Celeron G5905 (sin AVX2, solo x86-64-v2), el arranque se queda tras el selector de systemd-boot: pantalla negra por `quiet splash`. Se produce una instrucción ilegal porque los binarios v3 no corren en ese CPU.
- La configuración de arranque estaba bien: UUID, fstab y entradas de systemd-boot correctos. El disco está sano (SMART PASSED, 0 sectores reasignados).
- Tampoco se puede usar `arch-chroot` desde un CPU sin AVX2, por la misma razón.
- Decisión: reinstalar desde Ventoy en la PC del Celeron.
- Lección para MaosPix: Arch, Fedora y Debian compilan para x86-64 genérico, por eso sus discos se mueven entre PCs sin problema. CachyOS optimiza según el CPU donde se instala.

## Instalación portable (que arranque en cualquier CPU x86-64)
1. **Repos genéricos.** Tras instalar, comprobar:
   ```
   grep '^\[' /etc/pacman.conf
   ```
   No debe aparecer ninguna sección `-v3`, `-v4` ni `-znver4`; solo `[cachyos]`, `[core]`, `[extra]` y `[multilib]`.
   Si aparecen, borrar esas secciones y bajar los paquetes a las versiones genéricas:
   ```
   sudo pacman -Syuu
   ```
2. **Initramfs que no dependa del hardware.** Elegir una de estas dos opciones:
   - Quitar `autodetect` de `HOOKS` en `/etc/mkinitcpio.conf` y regenerar con `sudo mkinitcpio -P`. El initramfs sale más grande, pero con todos los drivers.
   - Activar la imagen *fallback* en `/etc/mkinitcpio.d/linux-cachyos.preset` y añadir una entrada de systemd-boot que la use.
3. **Microcódigo de ambos fabricantes:**
   ```
   sudo pacman -S intel-ucode amd-ucode
   ```
4. **Drivers de vídeo libres para Intel y AMD:**
   ```
   sudo pacman -S mesa vulkan-intel vulkan-radeon
   ```
   El driver propietario de NVIDIA es lo que más problemas da al mover un disco entre PCs.
5. **Opcional:** quitar `quiet splash` de `options` en `/boot/loader/entries/*.conf` para ver los errores en pantalla si algo falla.

- Coste: se pierde la pequeña ganancia de rendimiento de los paquetes v3.
- Para la ISO de MaosPix: tener en cuenta el punto "Detectar el nivel de CPU" del plan posterior. Si se quiere un sistema instalado portable, ofrecer en el instalador una opción "genérico/portable" que fuerce los repos x86-64 aunque el CPU soporte v3 o v4.

## Llevar el disco a otra PC (por ejemplo, la del trabajo)
Al instalar desde la PC del Celeron, los repos ya salen genéricos. Antes de mover el disco hay que aplicar los pasos de "Instalación portable" y, además, lo siguiente.

1. **Archivo de arranque de respaldo.** systemd-boot se registra en la NVRAM de la placa donde se instaló; otra PC no conoce esa entrada y busca `EFI/BOOT/BOOTX64.EFI`. Comprobar que existe:
   ```
   ls /boot/EFI/BOOT/BOOTX64.EFI
   ```
   Si no está, crearlo con `sudo bootctl install`.
2. **BIOS de la PC de destino:**
   - Modo **UEFI** (no Legacy ni CSM).
   - **Secure Boot desactivado.**
   - SATA en **AHCI**, no RAID ni Intel RST/VMD. Algunos Dell y HP de oficina vienen en RST.
   - Arrancar con el **menú de arranque** (F8, F11, F12 o Esc, según la marca) y elegir el disco.
3. **Gráfica.** La PC del trabajo tiene gráfica **Intel**, así que no hay que hacer nada más: `mesa` y `vulkan-intel` ya la cubren.
   Si alguna vez es NVIDIA: entrar en la sesión Qtile de respaldo o en una TTY (Ctrl+Alt+F2) e instalar el driver de NVIDIA antes de usar Hyprland.
4. **Comprobación final antes de desconectar el disco:**
   ```
   grep '^\[' /etc/pacman.conf                 # sin -v3/-v4/-znver4
   grep '^HOOKS' /etc/mkinitcpio.conf          # sin autodetect
   lsinitcpio /boot/initramfs-linux-cachyos.img | grep -E 'nvme|ahci|xhci|i915|amdgpu' | head
   ls /boot/EFI/BOOT/BOOTX64.EFI
   ```

## Escritorio de trabajo: Hyprland + Noctalia (decidido 2026-12-01)
- **Principal: Hyprland + Noctalia.** Es el escritorio de MaosPix: usarlo a diario genera material para la distro y deja probar la identidad MaosPix en un sistema real, no solo en la máquina virtual.
- **Respaldo: Qtile.** Cuando la configuración de Hyprland o Noctalia se rompa durante el desarrollo, se elige la sesión Qtile en el gestor de inicio y se sigue trabajando sin TTY. Apenas ocupa espacio.

### Orden al reinstalar
1. Instalar CachyOS desde Ventoy y elegir **Hyprland** en el instalador. Si no ofrece Noctalia directamente, no pasa nada.
2. Comprobar los repos: `grep '^\[' /etc/pacman.conf` (paso 1 de "Instalación portable").
3. Instalar Noctalia: `sudo pacman -Syu cachyos-hypr-noctalia`.
4. Instalar Qtile como respaldo: `sudo pacman -S qtile`.
5. Aplicar el resto de pasos de "Instalación portable" y de "Llevar el disco a otra PC".
6. Poner la configuración de Hyprland y Noctalia en un repo git desde el primer día. Permite deshacer cambios y sirve de base para el script de instalación de MaosPix.

### Rendimiento en equipos modestos
- PC de prueba: Celeron G5905 (2 núcleos), gráfica UHD 610, 7,6 GB de RAM.
- Hyprland funciona, pero el blur y las animaciones pesan en esa gráfica, y Noctalia (Quickshell/QML) consume más que una barra simple.
- Reducir o desactivar el blur y las animaciones en `hyprland.conf`. Para MaosPix: incluir un **perfil ligero** que se pueda elegir.
- Si va fluido en esta PC, irá bien en casi cualquier equipo. Usarla como referencia mínima.

## Identidad MaosPix en Noctalia (2026-12-01)
- Paleta `config/noctalia/palettes/maospix.json` (formato v2 de Noctalia), con los colores del esquema MaosPix de Maospix-ARCH-KDE (`/usr/share/caelestia/schemes/maospix`): navy `#0f1524`, cian `#4fd8e8`, azul `#88a8d8`, violeta `#b393f5`. Solo variante oscura.
- `config.toml`: `[theme] source = "custom"`, `custom_palette = "maospix"`; logo en el lanzador de la barra; fondo por defecto Neon Horizonte.
- `assets/` del repo: logo y 5 fondos neutros. `~/.local/share/maospix` es un enlace a `assets/`.
- Los fondos con el texto "ARCH KDE" no se copiaron: hace falta una versión para la edición Hyprland.
- Disco LITEON de 120 GB (`sdb`): es la instalación anterior Maospix-ARCH-KDE (29 GB usados). Tiene el material de marca original (`/usr/share/{wallpapers,pixmaps,plymouth,sddm,grub/themes}/maospix*`), proyectos (`muzoryn`, `kernel-maospix`), la ISO de Arch KDE, la máquina virtual `vm/maospix-kde.qcow2` y los videos y la narración de la presentación.
- Reloj de la barra en formato `HH:MM  día dd/mm/aa`.
- Temas de arranque MaosPix (GRUB y Plymouth) copiados del disco viejo a `assets/boot/`; se instalan con `sudo bash scripts/instalar-arranque.sh`. Del disco de 120 GB solo se lee: no modificarlo.
- Pantalla de inicio de sesión (noctalia-greeter): fondo y colores sincronizados con `noctalia msg greeter-sync`.

## Ideas de Omarchy 4.5 aplicadas
1. **Menú único (hecho, 2026-12-01):** `bin/maospix-menu`, con `SUPER + ALT + Espacio`. Usa `noctalia dmenu`. Submenús: Aplicaciones, Fondos, Capturas, Portapapeles, Utilidades, Configuración, Actualizar el sistema, Sistema. Se puede abrir un submenú directo: `maospix-menu sistema`.
   - Ventana flotante movida de `SUPER + ALT + Espacio` a `SUPER + SHIFT + Espacio`.
   - Lista de atajos en español en `config/hypr/atajos.txt` (con la configuración Lua, `hyprctl binds` no dice qué hace cada atajo). Mantenerla al cambiar `binds.lua`.
   - `~/.local/share/maospix-bin` es un enlace a `bin/` del repo.
2. **Temas de Omarchy en MaosPix (hecho, 2026-12-01):** `bin/maospix-theme` instala y aplica temas en formato Omarchy 4.x (`colors.toml` + `backgrounds/` + `icons.theme`).
   - `maospix-theme install <url-git>` / `set <nombre>` / `list` / `remove <nombre>`. También en el menú: Temas.
   - Se instalan en `~/.local/share/maospix-themes/<nombre>` (el nombre se saca de la URL quitando `omarchy-` y `-theme`, como Omarchy).
   - `colors.toml` → paleta de Noctalia (`~/.config/noctalia/palettes/<nombre>.json`, que Noctalia aplica también a kitty, GTK, Qt y btop) y bordes de Hyprland (`~/.local/state/maospix/hypr-tema.lua`, cargado al final de `hyprland.lua`, respeta el degradado `hyprland_active_border`).
   - `backgrounds/` → carpeta de fondos de Noctalia; se pone el primero por orden alfabético (por eso los fondos van numerados `01-…`).
   - `icons.theme` → solo si ese tema de iconos está instalado.
   - Extensión MaosPix: si el tema trae `noctalia.json`, se usa esa paleta hecha a mano en vez de la traducción.
   - El propio MaosPix es un tema en ese formato: `themes/maospix/` (colors.toml, fondos y la paleta a mano).
   - Probado con https://github.com/maospy/omarchy-paraguay (los iconos `Yaru-magenta` no están en los repos: se mantienen los actuales).
   - Acepta los temas de la comunidad en los dos formatos de `colors.toml` (nombres `red`, `bright_blue`… o `color0`…`color15`) y los antiguos que solo traen `alacritty.toml` (acento = `color4`, como hace Omarchy). Modo claro: `mode = "light"`, archivo `light.mode` o fondo claro.
   - Fondos: `SUPER + CTRL + Espacio` pasa al siguiente (como Omarchy), `SUPER + SHIFT + W` abre el selector de Noctalia, y en el menú está Fondos.
   - `install` encuentra la URL aunque se pegue con el comando del README (`omarchy-theme-install <url>`, `omarchy theme install <url>`).
   - Probado también con https://github.com/vispobish01-netizen/omarchy-ghostwire-theme (14 fondos). Su `hyprland.conf` (desenfoque, sombras, animaciones) no se aplica: es sintaxis antigua y pesa en equipos modestos.
   - No se traducen los archivos específicos de apps que algunos temas traen (`neovim.lua`, `vscode.json`, `btop.theme`, etc.): se usa `colors.toml`.
3. Pendiente: modo escritorio tradicional opcional.
4. Pendiente: agentes de código opcionales en el instalador.

### Prueba en Proxmox de la ISO v2 (2026-12-02, noche)
- Vivo e instalación OK. Fallos encontrados y corregidos para la v3:
  - grubcfg de cachyos-calamares se salteaba (espera `packagechooser_bootloader=grub`) → "Arch Linux", sin tema, LTS por defecto. Parche en `calamares-aplicar.sh` (hook 46).
  - GRUB no leía `vmlinuz-linux-cachyos-lts` ("fin prematuro del fichero") aunque su sha256 era correcto. Causa real (reproducida con `grub-fstest` el 2026-12-03): unpackfs copia con `rsync -S` y el kernel LTS queda disperso (hueco de 4 KiB); el lector btrfs de GRUB lee mal archivos con huecos, con o sin zstd (la compresión NO era la causa). Arreglo: `cp --sparse=never` de `/boot/vmlinuz-*` y `/usr/lib/modules/*/vmlinuz` en `maospix-post-instalacion limpieza`.
  - `quiet` agregado a los parámetros del kernel (grubcfg) para que Plymouth se vea limpio.
  - Fondo `splash.png` en el menú GRUB de la ISO (antes no se cargaba).
  - CachyOS Hello se abría solo (vivo e instalado): quitado `cachyos-hello`.
  - Asistente "Bienvenido a Noctalia": `[shell] setup_wizard_enabled = false`.
- Pendiente: probar la v3 (arranque LTS, GRUB MaosPix, Plymouth, greeter, carpetas en español). El splash de GRUB de la ISO no se ve (menor).

### Alcance actualizado de la ISO v3

- La v3 deja EuroOffice para otra edición. El perfil ya no requiere su paquete de AUR y el dock distribuido prescinde de ese lanzador.
- El dock del escritorio de desarrollo sigue usando su configuración habitual. La adaptación se aplica en la copia instalada por el paquete MaosPix.
- Procedimiento de construcción en una VM limpia de CachyOS en [docs/BUILD-ISO.md](docs/BUILD-ISO.md).
