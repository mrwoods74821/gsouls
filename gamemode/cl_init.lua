include("shared.lua")

CreateClientConVar("gsouls_music_volume", "0.5", true, false)
CreateClientConVar("gsouls_sfx_volume", "0.5", true, false)
CreateClientConVar("gsouls_camshake", "1", true, false)
CreateClientConVar("gsouls_show_tutorials", "1", true, false)

function GM:Initialize()
    -- Client-side initialization
end

-- Force a black screen on initial join until the menu is ready
hook.Add("HUDPaint", "GSouls_InitialBlackScreen", function()
    if GSouls.MainMenuOpened then 
        hook.Remove("HUDPaint", "GSouls_InitialBlackScreen")
        return 
    end

    surface.SetDrawColor(0, 0, 0, 255)
    surface.DrawRect(0, 0, ScrW(), ScrH())
end)

hook.Add("PlayerButtonDown", "GSouls_InteractButton", function(ply, button)
    if IsFirstTimePredicted() and button == KEY_F then
        net.Start("gsouls_interact")
        net.SendToServer()
    elseif IsFirstTimePredicted() and button == KEY_F4 then
        if GSouls and GSouls.OpenGuildMenu then
            if IsValid(GSouls.GuildMenuFrame) then
                LocalPlayer():EmitSound("gsouls/gsouls-return.mp3", 0, 100, 1)
                local frame = GSouls.GuildMenuFrame
                frame:AlphaTo(0, 0.2, 0, function()
                    if IsValid(frame) then frame:Remove() end
                    GSouls.GuildMenuFrame = nil
                end)
            else
                -- Add a debounce delay
                local curTime = CurTime()
                if (GSouls.LastGuildMenuToggle or 0) + 0.5 > curTime then return end
                GSouls.LastGuildMenuToggle = curTime
                
                LocalPlayer():EmitSound("gsouls/gsouls-select.mp3", 0, 100, 1)
                GSouls:OpenGuildMenu()
            end
        end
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