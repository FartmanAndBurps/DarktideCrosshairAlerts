-- Minimal model of vanilla Buff and BuffExtensionBase (scripts/extension_systems/buff)
-- for stimm tests: duration() adds extra_duration, duration_progress() mirrors
-- _update_duration, and unique_buff_id replacement mirrors _handle_unique_buffs.
return function()
    local extension = {now = 0, list = {}, _buffs_by_index = {}, next_index = 0}
    local Buff = {}
    Buff.__index = Buff
    function Buff:template() return self._template end
    function Buff:duration()
        local duration = self._template.duration
        if self.extra then
            duration = (duration or 0) + self.extra
        end
        return duration
    end
    function Buff:duration_progress()
        local duration = self:duration()
        if not duration then
            return 1
        end
        return math.max(0, math.min(1, (duration - (extension.now - self.start)) / duration))
    end
    function Buff:finished()
        local duration = self:duration()
        return duration ~= nil and extension.now > self.start + duration
    end
    function Buff:add_duration(amount) self.extra = (self.extra or 0) + amount end
    function Buff:start_time() return self.start end
    function Buff:set_start_time(t) self.start = t end

    function extension:buffs() return self.list end
    function extension:has_buff_using_buff_template(name)
        for _, buff in ipairs(self.list) do
            if buff:template().name == name then return true end
        end
        return false
    end
    function extension:remove(buff)
        for i, instance in ipairs(self.list) do
            if instance == buff then
                table.remove(self.list, i)
                self._buffs_by_index[buff.local_id] = nil
                return
            end
        end
    end
    function extension:add(template, extra)
        for i = #self.list, 1, -1 do
            local id = self.list[i]._template.unique_buff_id
            if template.unique_buff_id and id == template.unique_buff_id then
                self:remove(self.list[i])
            end
        end
        self.next_index = self.next_index + 1
        local buff = setmetatable({_template = template, start = self.now, local_id = self.next_index}, Buff)
        if extra then
            buff:add_duration(extra) -- Stimm Lab's syringe_duration stat, applied in start_func.
        end
        self.list[#self.list + 1] = buff
        self._buffs_by_index[buff.local_id] = buff
        return buff
    end
    function extension:remove_finished()
        for i = #self.list, 1, -1 do
            if self.list[i]:finished() then
                self:remove(self.list[i])
            end
        end
    end
    -- Server-only ProximityBrokerStimmField job. Callers advance _current_t
    -- and apply/remove buffs as the authoritative proximity logic would.
    function extension:field_job(start, lifetime, linger)
        local job = {__class_name = "ProximityBrokerStimmField", _started = true,
            _start_time = start, _current_t = start, _life_time = lifetime,
            _linger_time = linger, _units_in_proximity = {}}
        function job:is_job_canceled() return self.canceled == true end
        function job:recipient(unit, ...)
            local buff_datas = {}
            for i = 1, select("#", ...) do
                local buff = select(i, ...)
                buff_datas[i] = {local_id = buff.local_id, template_name = buff:template().name}
            end
            self._units_in_proximity[unit] = #buff_datas > 0 and {buff_extension = extension, buff_datas = buff_datas} or nil
        end
        return job, {has_job = function() return true, job end}
    end
    extension.templates = {
        broker = {name = "syringe_broker_buff", duration = 15, unique_buff_id = "syringe_stimm", unique_buff_priority = 1},
        power = {name = "syringe_power_boost_buff", duration = 15, unique_buff_id = "syringe_stimm", unique_buff_priority = 1},
        -- BrokerBuffUtils clears duration and unique_buff_id on Stimm Supply variants.
        field = {name = "syringe_broker_buff_stimm_field", keywords = {"syringe", "syringe_broker"}},
        field_power = {name = "syringe_power_boost_buff_stimm_field"},
        field_speed = {name = "syringe_speed_boost_buff_stimm_field"},
        field_ability = {name = "syringe_ability_boost_buff_stimm_field"},
        field_heal = {name = "syringe_heal_corruption_buff_stimm_field", single_application = true},
        practiced = {name = "broker_ability_stimm_field_sub_3"},
        heal = {name = "syringe_heal_corruption_buff", duration = 8},
        talent = {name = "broker_syringe_toughness_over_time", duration = 5},
    }
    return extension
end
