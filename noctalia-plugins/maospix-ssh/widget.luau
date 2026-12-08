-- MaosPix: interruptor de SSH en la barra.
-- Encendido: enchufe conectado, color de acento. Apagado: enchufe tachado.
-- Clic: lo activa o desactiva con maospix-ssh (pide la contraseña con la ventana de Noctalia).

local activo = nil      -- nil mientras no se sabe
local ocupado = false   -- evita dos clics seguidos mientras se pide la contraseña
local ip = ""

local function dibujar()
  if activo then
    barWidget.setGlyph("plug-connected")
    barWidget.setGlyphColor("primary")
    local destino = (ip ~= "" and ip) or "esta PC"
    barWidget.setTooltip("SSH activado\nPara entrar: ssh " .. (noctalia.getenv("USER") or "usuario") .. "@" .. destino .. "\nClic para desactivar")
  else
    barWidget.setGlyph("plug-connected-x")
    barWidget.setGlyphColor("on_surface")
    barWidget.setTooltip("SSH desactivado\nClic para activar el acceso remoto")
  end
end

local function revisar()
  noctalia.runAsync({ "systemctl", "is-active", "--quiet", "sshd" }, function(r)
    local nuevo = (r.exitCode == 0)
    if nuevo then
      noctalia.runAsync("ip -4 -o addr show scope global | awk '{sub(/\\/.*/, \"\", $4); print $4}' | paste -sd ' '", function(r2)
        ip = (r2.stdout or ""):gsub("%s+$", "")
        activo = true
        dibujar()
      end)
    else
      activo = false
      dibujar()
    end
  end)
end

function update()
  noctalia.setUpdateInterval(5000)
  revisar()
end

function onClick()
  if ocupado or activo == nil then return end
  ocupado = true
  local orden = activo and "desactivar" or "activar"
  noctalia.runAsync({ "pkexec", "/usr/bin/maospix-ssh", orden }, function(r)
    ocupado = false
    if r.exitCode == 0 then
      noctalia.notify(orden == "activar" and "SSH activado" or "SSH desactivado", (r.stdout or ""):gsub("%s+$", ""))
    elseif r.exitCode ~= 126 and r.exitCode ~= 127 then  -- 126/127: se canceló la contraseña
      noctalia.notifyError("No se pudo cambiar SSH", r.stderr or "")
    end
    revisar()
  end)
end

dibujar()
revisar()
