-- CachyOS Hyprland Configuration

require("config.animations")
require("config.autostart")
require("config.colors")
require("config.decorations")
require("config.variables")
require("config.environment")
require("config.inputs")
require("config.binds")
require("config.misc")
require("config.monitors")
require("config.windowrules")
require("config.workspaces")

-- MaosPix: bordes del tema activo (generado por maospix-theme). Va al final para tener prioridad.
pcall(dofile, os.getenv("HOME") .. "/.local/state/maospix/hypr-tema.lua")
