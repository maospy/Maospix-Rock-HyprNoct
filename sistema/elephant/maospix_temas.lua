-- Selector de temas de MaosPix para Walker (como el de Omarchy): lista los temas instalados
-- (los de MaosPix y los de Omarchy que instale el usuario) con su vista previa a la derecha.
-- Se abre con SUPER + CTRL + SHIFT + Espacio:  walker --provider menus:maospix_temas
-- Lo instala el paquete maospix-arch-hypr-noct en /etc/xdg/elephant/menus/.
Name = "maospix_temas"
NamePretty = "Temas"
Icon = "preferences-desktop-theme"
Description = "Elegir el tema de MaosPix"
Action = "maospix-theme set %VALUE%"
SearchName = true
HideFromProviderlist = false

local function leer(ruta)
    local f = io.open(ruta, "r")
    if not f then return nil end
    local t = f:read("*l")
    f:close()
    return t
end

local function existe(ruta)
    local f = io.open(ruta, "r")
    if f then f:close() return true end
    return false
end

-- Vista previa: preview.png (formato Omarchy), o theme.png, o el primer fondo del tema
local function vista_previa(dir)
    for _, n in ipairs({ "preview.png", "preview.jpg", "theme.png" }) do
        if existe(dir .. "/" .. n) then return dir .. "/" .. n end
    end
    local h = io.popen("find '" .. dir .. "/backgrounds' -maxdepth 1 -type f " ..
        "\\( -iname '*.png' -o -iname '*.jpg' -o -iname '*.jpeg' -o -iname '*.webp' \\) 2>/dev/null | sort | head -n 1")
    if not h then return nil end
    local p = h:read("*l")
    h:close()
    return p
end

local function bonito(nombre)
    if nombre == "maospix" then return "MaosPix" end
    local t = nombre:gsub("[-_]", " ")
    return (t:gsub("(%a)([%w]*)", function(a, b) return a:upper() .. b end))
end

function GetEntries()
    local home = os.getenv("HOME") or ""
    local datos = os.getenv("XDG_DATA_HOME") or (home .. "/.local/share")
    local estado = os.getenv("XDG_STATE_HOME") or (home .. "/.local/state")
    local actual = leer(estado .. "/maospix/tema") or "maospix"

    local bases = {
        { datos .. "/maospix-themes", "Instalado por ti" },
        { "/usr/share/maospix/themes", "Incluido en MaosPix" },
    }
    local vistos, entradas = {}, {}
    for _, b in ipairs(bases) do
        local h = io.popen("ls -1 '" .. b[1] .. "' 2>/dev/null")
        if h then
            for nombre in h:lines() do
                local dir = b[1] .. "/" .. nombre
                -- solo nombres seguros (van a un comando) y carpetas que sean temas
                if not vistos[nombre] and nombre:match("^[%w._-]+$")
                    and (existe(dir .. "/colors.toml") or existe(dir .. "/alacritty.toml")) then
                    vistos[nombre] = true
                    local sub = b[2]
                    if nombre == actual then sub = "Tema actual" end
                    local e = { Text = bonito(nombre), Subtext = sub, Value = nombre }
                    local p = vista_previa(dir)
                    if p then
                        e.Preview = p
                        e.PreviewType = "file"
                    end
                    table.insert(entradas, e)
                end
            end
            h:close()
        end
    end
    table.sort(entradas, function(a, b) return a.Text:lower() < b.Text:lower() end)
    return entradas
end
