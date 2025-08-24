---@class Entity
---@field IsPlayable fun(self: Entity): boolean
---@field IsNPC fun(self: Entity): boolean
local Entity = require("NessusLib.Shared.Classes.Entity._Meta")

if Ext.IsServer() then

    --- Checks if entity is playable (PC or companion)
    ---@return boolean - Returns either true or false
    function Entity:IsPlayable()
        if self.Uuid then
            return Osi.IsTagged(self.Uuid, "PLAYABLE_25bf5042-5bf6-4360-8df8-ab107ccb0d37") == 1
        else
           __Warn("Entity:IsPlayable() - No UUID provided")
        end
    end

    --- Checks if entity is an NPC, they don't have a CharacterCreationStats 
    ---@return boolean - Returns either true or false
    function Entity:IsNPC()
        local E = Helpers.GetPropertyOrDefault(self.EntityHandle,"CharacterCreationStats", nil)
        if E then
            return false
        else
            __Warn("Entity:IsNPC() - No entity provided")
            return true
        end
    end

elseif Ext.IsClient() then

end