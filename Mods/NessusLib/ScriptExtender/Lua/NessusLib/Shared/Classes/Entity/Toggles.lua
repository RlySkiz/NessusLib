---@class Entity
---@field ToggleMovement fun(self: Entity)
---@field ToggleWalkThrough fun(self: Entity)
local Entity = require("NessusLib.Shared.Classes.Entity._Meta")

if Ext.IsServer() then
    -- Toggles Movement
    function Entity:ToggleMovement()
        if self.Uuid then
            if Osi.HasAppliedStatus(self.Uuid, "ActionResourceBlock(Movement)") == 1 then
                Osi.RemoveBoosts(self.Uuid, "ActionResourceBlock(Movement)", 0, "", "")
            else
                Osi.AddBoosts(self.Uuid, "ActionResourceBlock(Movement)", "", "")
            end
        else
            __Warn("Entity:ToggleMovement() - No UUID provided")
        end
    end

    -- Toggles WalkTrough
    function Entity:ToggleWalkThrough()
        if self.Uuid then
            if Osi.HasAppliedStatus(self.Uuid, "CanWalkThrough(true)") then
                Osi.AddBoosts(self.Uuid, "CanWalkThrough(false)", "", "")
            else
                Osi.AddBoosts(self.Uuid, "CanWalkThrough(true)", "", "")
            end
        else
            __Warn("Entity:ToggleWalkThrough() - No UUID provided")
        end
    end

elseif Ext.IsClient() then

end