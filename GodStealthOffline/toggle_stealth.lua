_G.StealthOffline = _G.StealthOffline or { enabled = true }
_G.StealthOffline.enabled = not _G.StealthOffline.enabled

local enabled = _G.StealthOffline.enabled
local msg = "[StealthOffline] Stealth: " .. (enabled and "ON" or "OFF")
pcall(function()
    if managers and managers.hud and managers.hud.show_hint then
        managers.hud:show_hint({ text = msg, time = 2 })
    end
end)
pcall(function() if log then log(msg) end end)
