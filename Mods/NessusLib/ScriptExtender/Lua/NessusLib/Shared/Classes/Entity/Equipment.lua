---@class Entity
---@field GetEquipment fun(self: Entity): table
---@field HasEquipment fun(self: Entity): boolean
---@field UnequipAll fun(self: Entity): table
---@field Redress fun(self: Entity, oldArmourSet: boolean|nil, oldEquipment: table|nil, slots: table)
local Entity = require("NessusLib.Shared.Classes.Entity._Meta")

if Ext.IsServer() then

    -- Gets a table of equipped items
    ---@return table - Collection of every equipped items
    function Entity:GetEquipment()
        local currentEquipment = {}
        for _,slotName in ipairs(Definitions.EquipmentSlots) do
            local gearPiece = Osi.GetEquippedItem(self.Uuid, slotName)
            if gearPiece then
                currentEquipment[#currentEquipment+1] = gearPiece
            end
        end
        return currentEquipment
    end

    -- Check if an entity has any equipment equipped
    ---@return boolean - Returns either true or false
    function Entity:HasEquipment()
        if self:GetEquipment() then
            return true
        end
        return false
    end

    -- Unequips all equipment from an entity
    ---@return table - Collection of every previously equipped item
    function Entity:UnequipAll()
        --Osi.SetArmourSet(uuid, 0)
        local oldEquipment = {}
        for _, slotName in ipairs(Definitions.EquipmentSlots) do
            local gearPiece = Osi.GetEquippedItem(self.Uuid, slotName)
            if gearPiece then
                Osi.LockUnequip(gearPiece, 0)
                Osi.Unequip(self.Uuid, gearPiece)
                oldEquipment[#oldEquipment+1] = gearPiece
            end
        end
        return oldEquipment
    end

    -- Re-equips all equipment of an entity
    ---@param oldArmourSet boolean|nil - The entities prior armourset setting
    ---@param oldEquipment table|nil - The entities prior equipment
    ---@param slots table - Format: {uuid = entry.VisualResource, index = i}
    function Entity:Redress(oldArmourSet, oldEquipment, slots)
        if oldArmourSet and (type(oldArmourSet) == "number") then
            Osi.SetArmourSet(self.Uuid, oldArmourSet)
        end

        if oldEquipment then
            for _, item in ipairs(oldEquipment) do
                Osi.Equip(self.Uuid, item)
            end
        end

        oldArmourSet = nil
        oldEquipment = nil

        if slots then
            local actualEntity = self.EntityHandle
            if not actualEntity then
                print("is not an entity ", self.Uuid)
            end

            Entity:RedressNPC(slots)
        end
    end

elseif Ext.IsClient() then

end