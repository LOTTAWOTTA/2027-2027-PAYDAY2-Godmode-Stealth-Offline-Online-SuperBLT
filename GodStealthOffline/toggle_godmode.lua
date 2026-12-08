_G.GodModeOffline = _G.GodModeOffline or { enabled = true }
_G.GodModeOffline.enabled = not _G.GodModeOffline.enabled

local function is_solo()
    local ok, result = pcall(function()
        local net = managers and managers.network
        local session = net and net:session()
        if not session then return true end
        if type(session.count_all_peers) == "function" then return session:count_all_peers() <= 1 end
        if type(session.amount_of_peers) == "function" then return session:amount_of_peers() <= 0 end
        if type(session.all_peers) == "function" then
            local peers = session:all_peers()
            local n = 0
            if type(peers) == "table" then for _ in pairs(peers) do n = n + 1 end end
            return n <= 1
        end
        return true
    end)
    if ok then return result end
    return true
end

local enabled = _G.GodModeOffline.enabled
local applied = false
pcall(function()
    if managers and managers.player and managers.player:player_unit() then
        local unit = managers.player:player_unit()
        local dmg = unit and unit.character_damage and unit:character_damage()
        if dmg and type(dmg.set_god_mode) == "function" then
            dmg:set_god_mode(enabled and is_solo())
            applied = true
        end
    end
end)

local msg = "[GodModeOffline] God mode: " .. (enabled and "ON" or "OFF") .. (applied and "" or " (will apply on spawn/revive)")
pcall(function()
    if managers and managers.hud and managers.hud.show_hint then
        managers.hud:show_hint({ text = msg, time = 2 })
    end
end)
pcall(function() if log then log(msg) end end)
