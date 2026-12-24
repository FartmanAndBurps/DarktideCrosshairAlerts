-- Test double for the player toughness extensions, reproducing the semantics
-- read from the decompiled source. Golden toughness (toughness_bonus_flat)
-- raises the maximum but not the normal maximum the vanilla bar is drawn
-- against. A rising maximum keeps the damage taken; a falling one removes the
-- same amount of damage. The host rounds the maximum up.
return function(normal)
    local ext = {normal = normal, golden = 0, damage = 0}
    function ext:max_toughness() return math.ceil(self.normal) + self.golden end
    function ext:remaining_toughness() return self:max_toughness() - self.damage end
    function ext:current_toughness_percent() return 1 - self.damage / self:max_toughness() end
    function ext:current_toughness_percent_visual()
        local bonus = self:max_toughness() - self.normal
        return 1 - math.min(self.damage, math.max(0, self.damage - bonus)) / self.normal
    end
    function ext:set(golden, new_normal)
        local before = self:max_toughness()
        self.golden, self.normal = golden, new_normal or self.normal
        self.damage = math.max(0, self.damage - math.max(0, before - self:max_toughness()))
    end
    function ext:hit(amount) self.damage = math.min(self:max_toughness(), self.damage + amount) end
    function ext:restore(fraction) self.damage = math.max(0, self.damage - self:max_toughness() * fraction) end
    return ext
end
