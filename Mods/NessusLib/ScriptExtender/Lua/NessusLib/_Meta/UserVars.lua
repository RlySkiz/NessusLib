local Entity = require("NessusLib.Shared.Entity._Meta")

---@class UserVars: MetaClass
---@field private _prefix string
---@field Settings table
---@field RegisteredUserVariables table<string, boolean>
---@field New fun(self: UserVars, name:string):string
---@field Set fun(self: UserVars, entity:EntityHandle|string, varName:string, value:table|string|number|nil)
UserVars = {
    _prefix = MODNAME,
    Settings = {
        Server = true,
        Client = true,
        SyncToClient = true,
        SyncToServer = true,
        SyncOnWrite = true,
        WriteableOnClient = true,
        WriteableOnServer = true
    },
    RegisteredUserVariables = {}
}

---@param name string
---@param settings table<string, boolean>
function UserVars:New(name, settings)
    local settings = settings or {}
    local prefix = tostring(self._prefix)
    local varName
    if self._prefix and (self._prefix:endsWith(".") or self._prefix:endsWith("_")) then
        prefix = self._prefix
        prefix = prefix:sub(1, -2) -- Remove trailing period or underscore
        prefix = prefix .. "_"
        varName = prefix .. name
    elseif self._prefix == nil or self._prefix and self._prefix == "" then
        varName = name
    else
        prefix = prefix .. "_"
        varName = prefix .. name
    end
    Ext.Vars.RegisterUserVariable(varName, settings)
    if not table.contains(self.RegisteredUserVariables, varName) then
        table.insert(self.RegisteredUserVariables, varName)
    end
    return varName
end

---@param entity EntityHandle|string
---@param varName string
---@param value table|string|number|nil
function UserVars:Set(entity, varName, value)
    local entityObj = Entity:Get(entity)
    if entityObj ~= nil then
        if varName ~= nil then
            if type(value) == "userdata" then
                local serialized = Ext.Types.Serialize(value)
                if serialized ~= nil then
                    entityObj.Vars[varName] = serialized
                else
                    __Warn("Failed to serialize value for UserVar: " .. varName)
                end
            else
                entityObj.Vars[varName] = value
            end
        end
    end
end


return UserVars