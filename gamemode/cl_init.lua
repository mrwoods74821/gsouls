include("shared.lua")

CreateClientConVar("gsouls_music_volume", "0.5", true, false)
CreateClientConVar("gsouls_sfx_volume", "0.5", true, false)
CreateClientConVar("gsouls_camshake", "1", true, false)
CreateClientConVar("gsouls_show_tutorials", "1", true, false)

function GM:Initialize()
    -- Client-side initialization
end

hook.Add("PlayerButtonDown", "GSouls_InteractButton", function(ply, button)
    if IsFirstTimePredicted() and button == KEY_F then
        net.Start("gsouls_interact")
        net.SendToServer()
    end
end)

hook.Add("SpawnMenuOpen", "GSouls_AdminOnlySpawnMenu", function()
    if not LocalPlayer():IsAdmin() then return false end
end)

hook.Add("ContextMenuOpen", "GSouls_AdminOnlyContextMenu", function()
    if not LocalPlayer():IsAdmin() then return false end
end)

net.Receive("gsouls_open_menu", function()
    local hasCharacter = net.ReadBool()
    local charData = nil
    
    if hasCharacter then
        charData = {
            classID = net.ReadString(),
            level = net.ReadInt(32),
            xp = net.ReadInt(32),
            souls = net.ReadInt(32),
            estus = net.ReadInt(32),
            attributes = {}
        }
        for _, attr in ipairs(GSouls.Attributes) do
            charData.attributes[attr] = net.ReadInt(32)
        end
    end
    
    if GSouls and GSouls.OpenMainMenu then
        GSouls:OpenMainMenu(hasCharacter, charData)
    end
end)