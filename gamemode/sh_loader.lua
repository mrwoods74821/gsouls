GSouls = GSouls or {}

-- File Loader Helper
local function LoadFile(path, realm)
    if realm == "shared" then
        if SERVER then AddCSLuaFile(path) end
        include(path)
    elseif realm == "server" then
        if SERVER then include(path) end
    elseif realm == "client" then
        if SERVER then
            AddCSLuaFile(path)
        else
            include(path)
        end
    end
end

-- 1. Core Systems
LoadFile("core/sh_util.lua", "shared")
LoadFile("core/sv_resources.lua", "server")
LoadFile("core/sv_souls.lua", "server")
LoadFile("core/sv_player.lua", "server")
LoadFile("core/sv_chat.lua", "server")

-- 2. Modules
LoadFile("modules/classes/sh_classes.lua", "shared")
LoadFile("modules/ui/cl_menu.lua", "client")
LoadFile("modules/ui/cl_soulscounter.lua", "client")
LoadFile("modules/ui/cl_chatbox.lua", "client")

print("[GSouls] Loader Completed")
