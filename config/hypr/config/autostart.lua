-- Auto-start config
-- if you dont use UWSM add your auto start programs here, otherwise use XDG autostart https://wiki.archlinux.org/title/XDG_Autostart

hl.on("hyprland.start", function ()
    hl.exec_cmd("dbus-update-activation-environment --systemd --all")
    hl.exec_cmd("maospix-widgets colocar") -- MaosPix: reloj y tiempo abajo a la derecha, según la pantalla
    hl.exec_cmd("noctalia")
    -- Lanzador Walker: Elephant le da los datos (apps, calculadora, archivos…); Walker queda
    -- cargado en segundo plano para abrirse al instante con SUPER + Espacio
    hl.exec_cmd("uwsm app -- elephant")
    hl.exec_cmd("uwsm app -- walker --gapplication-service")
    hl.exec_cmd("xhost +SI:localuser:root")
    hl.exec_cmd("maospix-theme init; maospix-bienvenida") -- MaosPix: atajos al iniciar
end)
