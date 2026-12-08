_G.StealthOffline = _G.StealthOffline or { enabled = true }

local function is_solo()
    if not (_G.StealthOffline and _G.StealthOffline.enabled) then
        return false
    end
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
    if ok then return result end
    return true
end

local function safe_posthook(id, obj, method, fn)
    pcall(function()
        if obj and type(obj[method]) == "function" and Hooks and Hooks.PostHook then
            Hooks:PostHook(obj, method, id, fn)
        end
    end)
end

local function safe_prehook_return(id, obj, method, fn)
    pcall(function()
        if obj and type(obj[method]) == "function" then
            local orig = obj[method]
            obj[method] = function(self, ...)
                local ok, handled, a, b, c, d, e = pcall(fn, self, orig, ...)
                if ok and handled then
                    return a, b, c, d, e
                end
                return orig(self, ...)
            end
        end
    end)
end

if RequiredScript == "lib/managers/group_ai_states/groupaistatebase" then
    pcall(function()
        if type(GroupAIStateBase.on_criminal_suspicion_progress) == "function" then
            local orig = GroupAIStateBase.on_criminal_suspicion_progress
            function GroupAIStateBase:on_criminal_suspicion_progress(u_suspect, u_observer, status, ...)
                if is_solo() then return end
                return orig(self, u_suspect, u_observer, status, ...)
            end
        end

        if type(GroupAIStateBase.criminal_spotted) == "function" then
            local orig = GroupAIStateBase.criminal_spotted
            function GroupAIStateBase:criminal_spotted(u_criminal, ...)
                if is_solo() then return end
                return orig(self, u_criminal, ...)
            end
        end

        if type(GroupAIStateBase.on_enemy_weapons_hot) == "function" then
            local orig = GroupAIStateBase.on_enemy_weapons_hot
            function GroupAIStateBase:on_enemy_weapons_hot(...)
                if is_solo() then return end
                return orig(self, ...)
            end
        end

        if type(GroupAIStateBase.on_police_called) == "function" then
            local orig = GroupAIStateBase.on_police_called
            function GroupAIStateBase:on_police_called(...)
                if is_solo() then return end
                return orig(self, ...)
            end
        end

        if type(GroupAIStateBase.on_police_weapons_hot) == "function" then
            local orig = GroupAIStateBase.on_police_weapons_hot
            function GroupAIStateBase:on_police_weapons_hot(...)
                if is_solo() then return end
                return orig(self, ...)
            end
        end

        if type(GroupAIStateBase.set_whisper_mode) == "function" then
            local orig = GroupAIStateBase.set_whisper_mode
            function GroupAIStateBase:set_whisper_mode(enabled, ...)
                if is_solo() then
                    return orig(self, true, ...)
                end
                return orig(self, enabled, ...)
            end
        end

        if type(GroupAIStateBase.propagate_alert) == "function" then
            local orig = GroupAIStateBase.propagate_alert
            function GroupAIStateBase:propagate_alert(alert_data, ...)
                if is_solo() and type(alert_data) == "table" then
                    return
                end
                return orig(self, alert_data, ...)
            end
        end

        if type(GroupAIStateBase.sync_event) == "function" then
            local orig = GroupAIStateBase.sync_event
            function GroupAIStateBase:sync_event(event_id, blame_id, ...)
                if is_solo() then
                    local ok, name = pcall(function()
                        local sync = self._SYNC_EVENTS or self.EVENT_SYNC
                        return sync and sync[event_id]
                    end)
                    if ok and type(name) == "string" then
                        if name == "alarm_police" or name == "enemy_weapons_hot" or name == "police_called" then
                            return
                        end
                    end
                end
                return orig(self, event_id, blame_id, ...)
            end
        end
    end)
end

local function hook_cop_logic_attention(logic_name)
    pcall(function()
        local logic = _G[logic_name]
        if not logic or type(logic._get_priority_attention) ~= "function" then
            return
        end
        local orig = logic._get_priority_attention
        function logic._get_priority_attention(data, attention_objects, ...)
            local best_target, best_target_priority_slot, best_target_priority, best_target_reaction =
                orig(data, attention_objects, ...)

            if not is_solo() then
                return best_target, best_target_priority_slot, best_target_priority, best_target_reaction
            end

            local ok, should_ignore = pcall(function()
                if not best_target or type(best_target) ~= "table" then return false end
                local unit = best_target.unit
                if alive and not alive(unit) then return false end
                if not unit then return false end

                local pm = managers and managers.player
                local player_unit = pm and pm:player_unit()
                if unit == player_unit then
                    return true
                end

                local ubase = unit.base and unit:base()
                if ubase and type(ubase.is_local_player) == "function" and ubase:is_local_player() then
                    return true
                end

                if managers and managers.groupai and managers.groupai:state() then
                    local crim = managers.groupai:state():criminal_record(unit:key())
                    if crim then
                        return true
                    end
                end
                return false
            end)

            if ok and should_ignore then
                return nil, nil, nil, nil
            end

            return best_target, best_target_priority_slot, best_target_priority, best_target_reaction
        end
    end)
end

if RequiredScript == "lib/units/enemies/cop/logics/coplogicidle"
    or RequiredScript == "lib/units/enemies/cop/logics/coplogicarrest"
    or RequiredScript == "lib/units/enemies/cop/logics/coplogictravel"
    or RequiredScript == "lib/units/enemies/cop/logics/coplogicsniper" then

    if RequiredScript == "lib/units/enemies/cop/logics/coplogicidle" then
        hook_cop_logic_attention("CopLogicIdle")
    elseif RequiredScript == "lib/units/enemies/cop/logics/coplogicarrest" then
        hook_cop_logic_attention("CopLogicArrest")
    elseif RequiredScript == "lib/units/enemies/cop/logics/coplogictravel" then
        hook_cop_logic_attention("CopLogicTravel")
    elseif RequiredScript == "lib/units/enemies/cop/logics/coplogicsniper" then
        hook_cop_logic_attention("CopLogicSniper")
    end
end

if RequiredScript == "lib/units/weapons/sawweaponbase" then
    pcall(function()
        if type(SawWeaponBase.fire) == "function" then
            local orig = SawWeaponBase.fire
            function SawWeaponBase:fire(from_pos, direction, dmg_mul, shoot_player, spread_mul, autohit_mul, suppr_mul, target_unit, ...)
                return orig(self, from_pos, direction, dmg_mul, shoot_player, spread_mul, autohit_mul, suppr_mul, target_unit, ...)
            end
        end

        if type(SawWeaponBase._check_alert) == "function" then
            local orig = SawWeaponBase._check_alert
            function SawWeaponBase:_check_alert(...)
                if is_solo() then return end
                return orig(self, ...)
            end
        end
    end)
end

if RequiredScript == "lib/units/weapons/newraycastweaponbase" then
    pcall(function()
        if type(NewRaycastWeaponBase._check_alert) == "function" then
            local orig = NewRaycastWeaponBase._check_alert
            function NewRaycastWeaponBase:_check_alert(...)
                if is_solo() then return end
                return orig(self, ...)
            end
        end
    end)
end
