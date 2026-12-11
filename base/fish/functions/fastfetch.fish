# MaosPix: fastfetch elige el logo según la terminal.
#  - kitty o Ghostty (en este equipo): el león en imagen, nítido (config.jsonc).
#  - Otras terminales, la consola de texto o una conexión SSH: el león dibujado con letras.
function fastfetch --wraps fastfetch --description 'fastfetch con el logo de MaosPix'
    set -l imagen 0
    if not set -q SSH_CONNECTION
        if set -q KITTY_WINDOW_ID; or test "$TERM" = xterm-kitty; or test "$TERM_PROGRAM" = ghostty; or test "$TERM" = xterm-ghostty
            set imagen 1
        end
    end
    set -l letras /usr/share/maospix/logo/maospix-leon.txt
    if test $imagen = 1; or not test -f $letras
        command fastfetch $argv
    else
        # 35 magenta (melena), 97 blanco (cara), 96 cian (ojos), 91 rojo (contorno y ROCK)
        command fastfetch --logo-type file --logo $letras \
            --logo-color-1 35 --logo-color-2 97 --logo-color-3 96 --logo-color-4 91 \
            --logo-padding-top 1 --logo-padding-left 1 $argv
    end
end
