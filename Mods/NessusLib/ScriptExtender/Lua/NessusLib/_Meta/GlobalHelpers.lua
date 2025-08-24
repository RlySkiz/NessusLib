---Checks if a given string is a valid UUID (any UUID format, not just v4)
---@param uuid string
---@return boolean
function IsValidUUID(uuid)
    local pattern = "^%x%x%x%x%x%x%x%x%-%x%x%x%x%-%x%x%x%x%-%x%x%x%x%-%x%x%x%x%x%x%x%x%x%x%x%x$" --:deadge: lua
    local match = string.match(uuid, pattern)
    return type(match) == "string"
end

function IsScalarType(ty)
    return ty == "nil" or ty == "string" or ty == "number" or ty == "boolean" or ty == "Enum" or ty == "Bitfield" or ty == "function"
end


function IsScalar(v)
    local ty = Ext.Types.GetValueType(v)
    print(ty)
    return IsScalarType(ty)
end


function IsVector(v)
    if #v == 3 then
        return type(v[1]) == "number" and type(v[2]) == "number" and type(v[3]) == "number"
    elseif #v == 4 then
        return type(v[1]) == "number" and type(v[2]) == "number" and type(v[3]) == "number" and type(v[4]) == "number"
    else
        return false
    end
end

--- @param ty TypeInformation
function IsTypeScalar(ty)
    return ty.Kind == "Boolean" or ty.Kind == "Enumeration" or ty.Kind == "Float" or ty.Kind == "Integer" or ty.Kind == "String"
end


function IsPlausiblyScalar(v)
    local ty = Ext.Types.GetValueType(v)
    return IsScalarType(ty) or (ty == "table" and IsVector(v))
end


function IsEntity(v)
    return Ext.Types.GetValueType(v) == "Entity"
end

function IsArrayOfScalarTypes(val)
    local typeName = Ext.Types.GetObjectType(val)
    local typeInfo = Ext.Types.GetTypeInfo(typeName)
    return typeInfo and (typeInfo.Kind == "Array" or typeInfo.Kind == "Set") and IsTypeScalar(typeInfo.ElementType)
end


-- Rare edge case of light userdata with possibly no SE-defined iterator, wrap with pcall
function IsUserdataEdgecase(v)
    return Ext.Types.GetValueType(v) == "userdata" and not pcall(function() for _,_ in pairs(v) do end end)
end

function IsNodeTypeProperty(v)
    return not IsPlausiblyScalar(v) and not IsEntity(v) and not IsArrayOfScalarTypes(v) and not IsUserdataEdgecase(v)
end

function CanExpandValue(v)
    if IsUserdataEdgecase(v) then
        -- no iterator
        return false
    end
    for _,val in pairs(v) do
        if IsNodeTypeProperty(val) then
            return true
        end
    end

    return false
end

function GetPropertyMeta(typeInfo, prop)
    if typeInfo ~= nil and (typeInfo.Kind == "Array" or typeInfo.Kind == "Set" or typeInfo.Kind == "Map") then
        return typeInfo.ElementType
    end

    while typeInfo ~= nil and typeInfo.Members[prop] == nil do
        typeInfo = typeInfo.ParentType
    end

    return typeInfo and typeInfo.Members[prop] or nil
end

return _G