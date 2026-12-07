# Preparar la ISO Maospix-CACHY-HYPR v3

Usar una instalación limpia de CachyOS en una VM desechable con disco propio. El sistema de compilación puede instalarse sin escritorio. La ISO resultante conserva Hyprland y Noctalia y deja EuroOffice para otra edición. Copiar el repositorio con sus metadatos Git. Mantener el escritorio de uso diario y sus discos fuera del entorno de construcción. VirtualBox en Windows se usará para las pruebas de arranque e instalación que realizará el usuario.

Se necesitan ArchISO, mkinitcpio-archiso, GRUB, Syslinux, xorriso, util-linux y las herramientas de empaquetado de pacman. El perfil construye el escritorio Hyprland + Noctalia y Calamares offline con los repositorios genéricos existentes.

Desde el repositorio copiado, como usuario normal, la entrada de construcción es:

```bash
bash iso/construir.sh
```

La variante `iso/construir-progreso.sh` acepta el mismo entorno y guarda un registro exclusivo junto al repositorio. La elevación del constructor se limita a ejecutar ArchISO con propagación de montajes privada. Cada ejecución conserva un directorio `iso-build.*` nuevo y deposita el resultado en `iso-salida/v3-*`. El mensaje `Listo` aparece después de generar la ISO, el SHA-256 y el manifiesto extraído de la imagen. `compilacion.txt` registra el commit, el estado Git, las versiones de ArchISO y los hashes de los paquetes del repositorio local. `mkarchiso.log` conserva el registro de ArchISO.

Para repetir un intento, iniciar otra ejecución con su propio directorio. Recuperar el registro del intento anterior dentro del entorno desechable. Conservar las imágenes v1 y v2. Los repositorios son rolling release, por lo que registrar el manifiesto identifica la selección efectiva de paquetes. Una reconstrucción idéntica sigue dependiendo de fijar y conservar todos los insumos.

## Pruebas de la v3 en VirtualBox

Arrancar la ISO con UEFI y Legacy en configuraciones separadas. Registrar el modo de firmware, la entrada del menú y si inicia Hyprland con la barra MaosPix. En una VM con disco virtual vacío, instalar en Btrfs, retirar la ISO y comprobar el primer reinicio con el kernel normal y con el LTS. Registrar si aparece el tema GRUB, si funcionan Plymouth y el greeter de Noctalia y si el idioma y el teclado coinciden con los elegidos. Si falla, anotar la etapa y adjuntar una captura del primer mensaje visible.
