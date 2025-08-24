---@class Entity
---@field GetPosition fun(self: Entity): quat
---@field GetRotation fun(self: Entity): vec3
---@field GetScale fun(self: Entity): vec3
local Entity = require("NessusLib.Shared.Classes.Entity._Meta")

---@return vec3
function Entity:GetPosition()
    local val = self:GetValue({"Transform", "Transform", "Translate"})
    __assert(val, "Entity:GetPosition() - No position found")
    __assert(type(val) == "table", "Entity:GetPosition() - Position is not a table")
    __assert(val[1] and val[2] and val[3], "Entity:GetPosition() - Position is not a vec3")
    __assert(type(val[1]) == "number" and type(val[2]) == "number" and type(val[3]) == "number", "Entity:GetPosition() - Position is not a vec3")
    return val
end

---@return quat
function Entity:GetRotation()
    local val = self:GetValue({"Transform", "Transform", "RotationQuat"})
    __assert(val, "Entity:GetRotation() - No rotation found")
    __assert(type(val) == "table", "Entity:GetRotation() - Rotation is not a table")
    __assert(val[1] and val[2] and val[3] and val[4], "Entity:GetRotation() - Rotation is not a quat")
    __assert(type(val[1]) == "number" and type(val[2]) == "number" and type(val[3]) == "number" and type(val[4]) == "number", "Entity:GetRotation() - Rotation is not a quat")
    return val
end

---@return vec3
function Entity:GetScale()
    local val = self:GetValue({"Transform", "Transform", "Scale"})
    __assert(val, "Entity:GetScale() - No scale found")
    __assert(type(val) == "table", "Entity:GetScale() - Scale is not a table")
    __assert(val[1] and val[2] and val[3], "Entity:GetScale() - Scale is not a vec3")
    __assert(type(val[1]) == "number" and type(val[2]) == "number" and type(val[3]) == "number", "Entity:GetScale() - Scale is not a vec3")
    return val
end