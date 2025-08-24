---@class Entity
---@field HasCharacterCreationStats fun(self: Entity): boolean
---@field HasCharacterCreationAppearance fun(self: Entity): boolean
local Entity = require("NessusLib.Shared.Classes.Entity._Meta")

function Entity:HasCharacterCreationStats()
	-- if Entity:GetValue({"CharacterCreationStats"}) then return true else return false end
	if Helpers.GetPropertyOrDefault(self.EntityHandle,"CharacterCreationStats", nil) then return true else return false end
end

function Entity:HasCharacterCreationAppearance()
	-- if Entity:GetValue({"CharacterCreationAppearance"}) then return true else return false end
	if Helpers.GetPropertyOrDefault(self.EntityHandle,"CharacterCreationAppearance", nil) then return true else return false end
end