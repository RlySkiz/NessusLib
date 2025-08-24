---@class Entity
local Entity = require("NessusLib.Shared.Classes.Entity._Meta")

local tests = {}

---@param self Entity
function tests.Entity_GetName(self)
    local val = self:GetName()
    __assert(val, "Entity:GetName() - No name found")
    __assert(type(val) == "string", "Entity:GetName() - Name is not a string")
end

---@param self Entity
function tests.Entity_GetPosition(self)
    local val = self:GetPosition()
    __assert(val, "Entity:GetPosition() - No position found")
    __assert(type(val) == "table", "Entity:GetPosition() - Position is not a table")
    __assert(val[1] and val[2] and val[3], "Entity:GetPosition() - Position is not a vec3")
    __assert(type(val[1]) == "number" and type(val[2]) == "number" and type(val[3]) == "number", "Entity:GetPosition() - Position is not a vec3")
end

---@param self Entity
function tests.Entity_GetRotation(self)
    local val = self:GetRotation()
    __assert(val, "Entity:GetRotation() - No rotation found")
    __assert(type(val) == "table", "Entity:GetRotation() - Rotation is not a table")
    __assert(val[1] and val[2] and val[3] and val[4], "Entity:GetRotation() - Rotation is not a quat")
    __assert(type(val[1]) == "number" and type(val[2]) == "number" and type(val[3]) == "number" and type(val[4]) == "number", "Entity:GetRotation() - Rotation is not a quat")
end

---@param self Entity
function tests.Entity_GetScale(self)
    local val = self:GetScale()
    __assert(val, "Entity:GetScale() - No scale found")
    __assert(type(val) == "table", "Entity:GetScale() - Scale is not a table")
    __assert(val[1] and val[2] and val[3], "Entity:GetScale() - Scale is not a vec3")
    __assert(type(val[1]) == "number" and type(val[2]) == "number" and type(val[3]) == "number", "Entity:GetScale() - Scale is not a vec3")
end

if Ext.IsServer() then
    ---@usage !NessusLib.test
    ConsoleCommand:New("test", function()
        local entity = Entity.Get(Osi.GetHostCharacter())
        if not entity then
            __Warn("Entity not found")
            return
        else

        for name,test in pairs(tests) do
            -- maybe print the name
            test(ent)
            end
        end
    end, "Run tests on an entity")
end