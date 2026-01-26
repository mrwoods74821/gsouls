GSouls = GSouls or {}
GSouls.Commands = GSouls.Commands or {}

-- Register a new command
function GSouls:RegisterCommand(name, data)
    name = name:lower()
    if not name:sub(1,1) == "/" then
        name = "/" .. name
    end
    
    GSouls.Commands[name] = data
    print("[GSouls] Registered command: " .. name)
end

-- Execute a command
function GSouls:ExecuteCommand(ply, text)
    local args = string.Explode(" ", text)
    local cmdName = args[1]:lower()
    table.remove(args, 1)
    
    local cmd = GSouls.Commands[cmdName]
    if cmd and cmd.callback then
        cmd.callback(ply, args)
        return true
    end
    
    return false
end

-- Load all command files
local files, _ = file.Find("modules/commands/commands/*.lua", "LUA")
for _, filename in ipairs(files) do
    include("commands/" .. filename)
end
