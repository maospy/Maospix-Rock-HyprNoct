# Cómo se crearon la ISO, la VM y los kits (sin copiarlos)

Las imágenes y contenedores **no están en esta carpeta** (pesan GB). Aquí solo están los scripts
que los generaron y la descripción. Los originales siguen en `/home/maospy/maopix-hypr-cachy/`.

## Inventario (2026-12-06)

| Archivo | Tamaño | Qué es |
|---|---|---|
| `iso-salida/maospix-cachy-hypr-2026.12.02-x86_64-v1-trabajo.iso` | 4,0 GiB | ISO v1, construida en la PC del trabajo. SHA-256 registrado en `maospix-iso.sha256`: `af4cfbf7…0dd04` |
| `iso-salida/maospix-cachy-hypr-2026.12.02-x86_64-v2-proxmox.iso` | 4,0 GiB | ISO v2, probada en Proxmox (vivo e instalación OK, fallos de GRUB/LTS documentados en NOTAS.md) |
| `maospix-kit-v3.*/maospix-kit-v3-virtualbox.tar` | 515 MB | Repo completo con `.git` + EuroOffice, para compilar en VM (sha256 `8cbe654f…b5fe6`) |
| `maospix-kit-v3-ligero.*/maospix-kit-v3-sin-eurooffice.tar.gz` | 33 MB | Repo sin EuroOffice (sha256 `c285f778…055ca`) |
| `maospix-vm-build.*/cachyos-build.qcow2` | 7,7 GiB | Disco de la VM QEMU de compilación (CachyOS limpio) |
| `maospix-vm-build.*/cachyos-desktop-linux-261123.iso` | 3,0 GiB | Instalador oficial de CachyOS usado para crear la VM |
| `maospix-vm-build.*/maospix-fuentes-compilacion.iso` | 33 MB | CD de solo lectura con el kit ligero + `compilar-en-vm.sh` |
| `iso-trabajo/work` | vacío | Workdir antiguo de mkarchiso (propiedad de root). **No reutilizar** |

La ISO v3 no consta como terminada: no hay `iso-salida/v3-*`.

## 1. Paquete `maospix-cachy-hypr`

`cd maospix-cachyos/paquete && makepkg -f` (ver `../paquetes/PKGBUILD`). Toma los archivos con
`git ls-files config` → `/usr/share/maospix/skel`, más bin, assets, temas de arranque y hooks.

## 2. ISO (`construir.sh`)

Perfil archiso copiado de **CachyOS-Live-ISO** (commit `6366e766` del 2026-11-28, GPL-3.0), sin KDE,
con sesión en vivo Hyprland + Noctalia y Calamares de CachyOS en modo *offline*.

Pasos del script, como usuario normal y dentro de un entorno desechable:
1. `makepkg` del paquete MaosPix → repo local `maospix-local` (`repo-add`).
2. Registro de commit, `git status`, versiones de archiso y sha256 de paquetes en `compilacion.txt`.
3. Copia del perfil a un `mktemp -d` nuevo; sustituye `@REPO_LOCAL@` en `pacman.conf` y la versión en `grub.cfg`.
4. `sudo unshare --mount --propagation private -- mkarchiso -v -w <work nuevo> -o <salida> <perfil>`
   (único sudo; espacio de montaje privado para que nada se propague al anfitrión).
5. Renombra a `maospix-cachy-hypr-FECHA-x86_64-v3-XXXX.iso`, genera `.sha256` y extrae el
   manifiesto `arch/pkglist.x86_64.txt` con xorriso.

`construir-progreso.sh` hace lo mismo mostrando una barra de porcentaje.
Requisitos: `archiso mkinitcpio-archiso squashfs-tools pacman-contrib xorriso git base-devel`.
Procedimiento completo: `../iso-referencia/BUILD-ISO.md`.

## 3. VM de compilación (`iniciar-vm.sh`, `compilar-en-vm.sh`)

- QEMU `q35`, 4 GB RAM, 2 CPU, KVM si existe `/dev/kvm` (si no, TCG `-cpu max`), red de usuario con
  solo el puerto `127.0.0.1:18080 → 8000` de la VM, disco qcow2 propio, fuentes en CD **de solo
  lectura**. Sin carpetas compartidas ni discos físicos.
- `bash iniciar-vm.sh instalar`: arranca el instalador oficial de CachyOS para instalar en el qcow2.
- `bash iniciar-vm.sh compilar`: arranca la VM ya instalada.
- Dentro de la VM, `compilar-en-vm.sh` verifica el sha256 del kit, lo extrae en `~/maospix-v3.XXXX`,
  ejecuta `construir.sh` y sirve la salida por HTTP (puerto 8000) para recuperarla desde el anfitrión
  en `http://127.0.0.1:18080`.

Para recrear la VM: crear un qcow2 vacío (`qemu-img create -f qcow2 cachyos-build.qcow2 50G`),
descargar y verificar la ISO oficial de CachyOS, generar el CD de fuentes con el kit
(`xorriso -as mkisofs -o maospix-fuentes-compilacion.iso <carpeta con kit + .sha256 + compilar-en-vm.sh>`)
y seguir los dos modos de arriba.

## 4. Kits

Tar del repo `maospix-cachyos` (con `.git` y cambios locales) + `LEEME.txt` (copiado aquí como
`kit-v3-LEEME.txt`); el completo incluía el paquete EuroOffice, el ligero no.

## 5. Disco portable y temas de arranque en el anfitrión

`preparar-portable.sh` (initramfs sin `autodetect`, ucode y Vulkan de Intel y AMD, `BOOTX64.EFI`
removable) e `instalar-arranque.sh` (temas GRUB/Plymouth). Son scripts con sudo que tocan `/boot` y
`/etc`: **solo referencia**, no ejecutarlos sin revisarlos.
