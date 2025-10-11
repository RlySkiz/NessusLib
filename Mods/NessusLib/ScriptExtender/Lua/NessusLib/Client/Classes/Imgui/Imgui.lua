
---@class Imgui: MetaClass
local Imgui = _Class:Create("Imgui", nil, {
})




---@credit Aahz
function Imgui.ScaleFactor()
    -- testing monitor for development is 1440p
    return Ext.IMGUI.GetViewportSize()[2] / 1440
end

-- Destroy imgui children, while allowing a "SafeKeep" method to be called instead if it exists in UserData
-- SafeKeep method is expected to detach and attach child elsewhere so parent is clean
---@credit Aahz
function Imgui.ClearChildren(el)
    if el == nil or not pcall(function() return el.Handle end) then return end
    for _, v in pairs(el.Children) do
        if v.UserData ~= nil and v.UserData.SafeKeep ~= nil then
            v.UserData.SafeKeep()
        else
            v:Destroy()
        end
    end
end

return Imgui