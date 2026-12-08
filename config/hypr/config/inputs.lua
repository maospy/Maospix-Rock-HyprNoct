-- Input configuration

-- MaosPix: el teclado sigue al del sistema (el que se elige en el instalador o con
-- 'localectl set-x11-keymap'), leído de /etc/vconsole.conf. Si no hay, latinoamericano.
local function xkb(clave)
    local f = io.open("/etc/vconsole.conf")
    if not f then return nil end
    for linea in f:lines() do
        local valor = linea:match("^" .. clave .. "=\"?([^\"]*)\"?")
        if valor and valor ~= "" then f:close(); return valor end
    end
    f:close()
end

hl.config({
    input = {
        -- sensitivity = -0.25,
        accel_profile = "flat",
        kb_layout = xkb("XKBLAYOUT") or "latam",
        kb_variant = xkb("XKBVARIANT") or "",
        kb_model = xkb("XKBMODEL") or "",
        kb_options = xkb("XKBOPTIONS") or "",
        numlock_by_default = true, -- MaosPix: teclado numérico encendido al entrar
    },
    -- Uncomment the section below to enable software cursors; this can help with cursor display or behavior issues
    -- cursor = {
    --     no_hardware_cursors = 1,
    -- },
})

hl.gesture({ fingers = 4, direction = "horizontal", action = "workspace" })
hl.gesture({ fingers = 3, direction = "down",       action = "close" })
hl.gesture({ fingers = 3, direction = "up",         action = "fullscreen" })
hl.gesture({ fingers = 3, direction = "left",       action = "float" })
