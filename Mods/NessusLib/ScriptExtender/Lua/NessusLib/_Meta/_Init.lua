---Ext.Require files at the path
---@param path string
---@param files string[]
function RequireFiles(path, files)
    for _, file in pairs(files) do
        Ext.Require(string.format("%s%s.lua", path, file))
    end
end

RequireFiles("NessusLib/_Meta/", {
    "Extensions/_Init",
    "GlobalHelpers",

    "Definitions",
    "MetaClass",
    "Debug",
    "ConsoleCommand",
    "Event",
    "UserVars",
})