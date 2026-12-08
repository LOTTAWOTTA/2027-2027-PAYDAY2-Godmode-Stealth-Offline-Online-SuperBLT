_G.GodModeOffline = _G.GodModeOffline or { enabled = true }

if RequiredScript == "lib/units/beings/player/playerdamage" then
    local function is_solo()
        local ok, result = pcall(function()
            local net = managers and managers.network
            local session = net and net:session()
            if not session then
                return true
            end
            if type(session.count_all_peers) == "function" then
                return session:count_all_peers() <= 1
            end
            if type(session.amount_of_peers) == "function" then
                return session:amount_of_peers() <= 0
            end
            if type(session.all_peers) == "function" then
                local peers = session:all_peers()
                local n = 0
                if type(peers) == "table" then
                    for _ in pairs(peers) do n = n + 1 end
                end
                return n <= 1
            end
            return true
        end)
        if ok then
            return result
        end
        return true
    end

    local function apply_god(self)
        pcall(function()
            if not (self and type(self.set_god_mode) == "function") then return end
            local enabled = _G.GodModeOffline and _G.GodModeOffline.enabled
            if enabled and is_solo() then
                self:set_god_mode(true)
            else
                self:set_god_mode(false)
            end
        end)
    end

    Hooks:PostHook(PlayerDamage, "init", "OfflineGodMode_init", function(self)
        apply_god(self)
    end)

    Hooks:PostHook(PlayerDamage, "revive", "OfflineGodMode_revive", function(self)
        apply_god(self)
    end)

    Hooks:PostHook(PlayerDamage, "update", "OfflineGodMode_update", function(self)
        apply_god(self)
    end)
end
