---@class ConsoleCommand: MetaClass
---@field private _prefix string
---@field private _consoleCommands table<string, string>
---@field SetPrefix fun(self: ConsoleCommand, prefix:string|nil)
---@field New fun(self: ConsoleCommand, name:string, fn:function, info:string)
---@field GetAll fun():table<string, string>
ConsoleCommand = _Class:Create("ConsoleCommand", nil, {
    _prefix = MODNAME,
    _consoleCommands = {}
})

---@param prefix string
function ConsoleCommand:SetPrefix(prefix)
    local prefix = prefix or nil
    if prefix == nil then
        prefix = ""
    end
    if type(prefix) ~= "string" then
        __Warn("Prefix must be a string")
        return
    end
    ConsoleCommand._prefix = prefix
end

-- Would like to use this to get the function name, but it's not always available
local function getFunctionName()
    local info = debug.getinfo(3, "n")
    if info and info.name then
        return info.name
    end
    return "Unknown"
end

function ConsoleCommand:New(name, fn, info)
    if not name then
        __Warn("Must include name to register a new ConsoleCommand")
        return
    end
    if not fn then
        __Warn("Must include function to register a new ConsoleCommand")
        return
    end

    local prefix
    local cmdName
    if self._prefix and self._prefix:endsWith(".") then
        prefix = self._prefix
        prefix = prefix:sub(1, -2) -- Remove trailing period
        prefix = tostring(self._prefix) .. "."
        cmdName = prefix .. name
    elseif self._prefix == nil or self._prefix and self._prefix == "" then
        cmdName = name
    else
        prefix = self._prefix
        cmdName = prefix .. name
    end

    if self._consoleCommands[cmdName] then
        __Warn("Console command already exists: " .. cmdName)
        return
    end
    Ext.RegisterConsoleCommand(cmdName, fn)
    if info then
        self._consoleCommands[cmdName] = info
    else
        self._consoleCommands[cmdName] = "No description provided"
    end
    -- __P("Created new console function: " .. cmdName .. "\n- " .. (info or "No description provided"))
end

function ConsoleCommand.GetAll()
    __D(ConsoleCommand._consoleCommands)
    return ConsoleCommand._consoleCommands
end

ConsoleCommand:SetPrefix()
ConsoleCommand:New("Help", ConsoleCommand.GetAll, "Dumps every available console command")
ConsoleCommand:SetPrefix(MODNAME)

return ConsoleCommand