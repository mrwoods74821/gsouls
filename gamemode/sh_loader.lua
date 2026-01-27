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
LoadFile("core/sh_const.lua", "shared")
LoadFile("core/sh_npc_database.lua", "shared")
LoadFile("core/sh_util_entities.lua", "shared")
LoadFile("core/sh_util_ui.lua", "shared")
LoadFile("core/sv_resources.lua", "server")
LoadFile("core/sv_networking.lua", "server")
LoadFile("core/sv_possession.lua", "server")
LoadFile("core/sv_souls.lua", "server")
LoadFile("modules/stats/sv_stat_sync.lua", "server")
LoadFile("modules/persistence/sv_character_manager.lua", "server")
LoadFile("modules/interaction/sv_interaction.lua", "server")
LoadFile("modules/commands/sv_commands.lua", "server")
LoadFile("core/sv_player.lua", "server")
LoadFile("core/sv_chat.lua", "server")

-- Register Entities
LoadFile("sh_entity_loader.lua", "shared")

-- Guild System
LoadFile("modules/ui/sh_guild_system.lua", "shared")

-- 2. Modules
LoadFile("modules/combat/sv_lockon.lua", "server")
LoadFile("modules/combat/cl_lockon.lua", "client")
LoadFile("modules/stats/sh_stat_calculator.lua", "shared")
LoadFile("modules/classes/sh_classes.lua", "shared")
LoadFile("modules/gestures/sh_gestures.lua", "shared")

-- Death System
LoadFile("modules/death/sv_death_manager.lua", "server")
LoadFile("modules/death/cl_death_system.lua", "client")

-- HUD & Graphics
LoadFile("modules/hud/cl_postprocess.lua", "client")
LoadFile("modules/hud/cl_hud_manager.lua", "client")
LoadFile("modules/hud/cl_possession_ui.lua", "client")

LoadFile("modules/ui/cl_menu.lua", "client")
LoadFile("modules/ui/cl_soulscounter.lua", "client")
LoadFile("modules/ui/cl_xpcounter.lua", "client")
LoadFile("modules/ui/cl_bonfire.lua", "client")
LoadFile("modules/ui/cl_levelup.lua", "client")
LoadFile("modules/ui/cl_chatbox.lua", "client")
LoadFile("modules/ui/cl_guild_system.lua", "client")
LoadFile("modules/ui/cl_tabmenu.lua", "client")
LoadFile("modules/ui/cl_prompts.lua", "client")
LoadFile("modules/ui/cl_subtitles.lua", "client")

print("[GSouls] Loader Completed")
