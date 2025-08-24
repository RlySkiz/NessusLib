---@class Event: MetaClass
---@field private _logging boolean
---@field private New fun(name: string)
Event = {
    _logging = false,
}

function Event.ToggleLogging()
    Event._logging = not Event._logging
end

--- Creates a new event channel and adds a default logging handler.
--- @param name string The name of the new event channel.
--- @return Channel
function Event:GetOrCreate(name)
    if self[name] then
        __Warn("Event channel '" .. name .. "' already exists.")
        return self[name]
    end

    local channel = Ext.Net.CreateChannel(ModuleUUID, name)
    self[name] = channel

    -- Set default handler for logging
    channel:SetHandler(function(...)
        local args = { ... }
        local event = args[1]
        if Event._logging then
            __P(name .. " received:", event)
        end
    end)
    return channel
end

ModEvent = Event:GetOrCreate("ModEvent")
NetworkEvent = Event:GetOrCreate("NetworkEvent")
-- ClientEvent = Event:GetOrCreate("ClientEvent")

-- Example usage:
-- ModEvent:Broadcast("MyEvent", "Hello, World!") -- "MyEvent" is the event name, "Hello, World!" is the payload
-- ModEvent:SetHandler("MyEvent", function(...)
--     local args = { ... }
--     __P("Received event:", event, args[2])
-- end)

return Event