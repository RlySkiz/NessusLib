---@class Combo: MetaClass
---@field private Get fun(combo ExtuiCombo): ExtuiCombo
---@field AddCombo fun(self: Imgui): Combo
---@field GetSelected fun(self: Combo): any
local Combo = _Class:Create("Combo", nil, {
})

local function Combo.Get(combo)
    return setmetatable(combo, Combo)
end

function Imgui:AddCombo()
    return Combo.Get(self:AddCombo())
end

---Gets the selected option
---@param combo ExtuiCombo
---@return string
function Combo:GetSelected()
    return self.Options[combo.SelectedIndex+1]
end

return Combo