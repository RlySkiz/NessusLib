---@class Entity: MetaClass
---@field Get fun(uuidOrHandle: EntityHandle|string): Entity
---@field EntityHandle EntityHandle
---@field Uuid string|nil
---@field IsInstance fun(instance: any): boolean
---@field CreateObjectPath fun(self: Entity, path: table): ObjectPath
---@field GetValue fun(self: Entity, path: table, stopAtRecursion: boolean|nil): any
---@field GetName fun(self: Entity): string
---@field TryCopyComponent fun(uuid_1: string, uuid_2: string, componentName: string): boolean
---@field GetUserVar fun(self: Entity, varName: UserVars): any
local Entity = _Class:Create("Entity", nil, {
})

--- Gets an entity and wraps it in a custom metatable
---@param uuidOrHandle string|EntityHandle - The entity UUID to get and wrap
---@return Entity - The wrapped entity with custom methods
function Entity.Get(uuidOrHandle)
    local entityHandle

    -- Check if input is a valid UUID or EntityHandle
    if type(uuidOrHandle) == "string" and IsValidUUID(uuidOrHandle) then
        entityHandle = Ext.Entity.Get(uuidOrHandle)
    elseif Ext.Types.GetValueType(uuidOrHandle) == "Entity" then
        entityHandle = uuidOrHandle
    else
        __Warn("Entity.Get() - No valid UUID or EntityHandle provided")
        return nil
    end

    local wrappedEntity = {
        EntityHandle = entityHandle,  -- Store the original entity in a field
    }

    setmetatable(wrappedEntity, Entity)
    local uuid = IsValidUUID(wrappedEntity:GetValue({"Uuid", "EntityUuid"}))
    if uuid then
        wrappedEntity.Uuid = uuid  -- Add UUID reference for Quick Access
    else
        wrappedEntity.Uuid = nil
    end
    return wrappedEntity
end

--- Checks if the given instance is of the Entity class
---@param obj any - The instance to check
---@return Entity|boolean - True if instance is an Entity, false otherwise
function Entity.IsInstance(obj)
    if obj and type(obj) == "table" and getmetatable(obj) == Entity then
        return obj
    else
        return false
    end
end

--- Creates an ObjectPath instance for the current entity
--- @param path table - A table of components to try and get a value from
--- @return ObjectPath
function Entity:CreateObjectPath(path)
    local path = path or {}
    return ObjectPath:New(self.EntityHandle, path)
end

function Entity:GetValue(path, stopAtRecursion)
    return self:CreateObjectPath(path):Resolve(stopAtRecursion)
end

---@param varName UserVars
function Entity:GetUserVar(varName)
    return Entity:GetValue({"Vars", varName})
end

function Entity:GetAllComponents()
    return self.EntityHandle:GetAllComponents()
end

---@return string
function Entity:GetName()
    local val = Helpers.GetEntityName(self.EntityHandle)
    __assert(val, "Entity:GetName() - No name found")
    __assert(type(val) == "string", "Entity:GetName() - Name is not a string")
    return val
end

--- Tries to copy an entities component to another entity
---@param uuid_1    string          - Source Entities UUID
---@param uuid_2    string          - Target Entities UUID
---@param componentName string      - Component to copy
function Entity.TryCopyComponent(uuid_1, uuid_2, componentName)
    local srcEntity = Ext.Entity.Get(uuid_1)
    local trgEntity = Ext.Entity.Get(uuid_2)

    ---@param entityArg any
    local function resolveEntityArg(entityArg)
        if entityArg and type(entityArg) == "string" then
            local e = Ext.Entity.Get(entityArg)
            if not e then
                return
            end
            return e
        end
        return entityArg
    end

    -- Find source component
    srcEntity = resolveEntityArg(srcEntity)
    if not srcEntity then
        return false
    end
    local srcComponent = srcEntity[componentName]
    if not srcComponent then
        return false
    end

    -- Find dest component or create if not existing
    trgEntity = resolveEntityArg(trgEntity)
    if not trgEntity then
        return false
    end
    local dstComponent = trgEntity[componentName]
    if not dstComponent then
        trgEntity:CreateComponent(componentName)
        dstComponent = trgEntity[componentName]
    end

    -- Copy stuff
    if componentName == "ServerItem" then
        for k, v in pairs(srcComponent) do
            if k ~= "Template" and k ~= "OriginalTemplate" then
                Helpers.TryToReserializeObject(dstComponent[k], v)
            end
        end
    else
        local serializeResult = Helpers.TryToReserializeObject(srcComponent, dstComponent)
        if serializeResult then
            __P("TryCopyComponent: " .. componentName)
            __P("Serialization fail")
            __P("Result: " .. serializeResult)
            return false
        end
    end

    if componentName ~= "ServerIconList" and componentName ~= "ServerDisplayNameList" and componentName ~= "ServerItem" then
        trgEntity:Replicate(componentName)
    end
    return true
end

return Entity