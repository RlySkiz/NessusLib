---@class Popup: MetaClass
---@field private Get fun(combo ExtuiCombo): ExtuiPopup
---@field private AddPopup fun(self: Imgui): Popup
---@field private GetSelected fun(self: Combo): any
local Popup = _Class:Create("Popup", nil, {
})

local function Popup.Get(popup)
    return setmetatable(popup, Popup)
end

function Imgui:AddPopup()
    return Popup.Get(self:AddPopup())
end

---Sets common style vars for popup
---@param popup ExtuiPopup|ExtuiTooltip
---@return ExtuiPopup|ExtuiTooltip
---@credit Aahz
function Popup:SetStyle()
    self:SetColor("PopupBg", {0.18, 0.15, 0.15, 1.00})
    self:SetStyle("PopupBorderSize", 2)
    self:SetColor("BorderShadow", {0,0,0,0.4})
    self:SetColor("Border", Imgui.Colors.Tan)
    self:SetStyle("WindowPadding", 15, 15)
    return self
end

return Popup