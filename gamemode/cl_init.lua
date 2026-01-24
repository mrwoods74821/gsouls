include("shared.lua")

-- The loader (via shared.lua) handles the module UI includes.

function GM:Initialize()
    -- Client-side initialization
end

-- 1. Disable Source Engine HUD
local hide = {
    ["CHudHealth"] = true,
    ["CHudBattery"] = true,
    ["CHudAmmo"] = true,
    ["CHudSecondaryAmmo"] = true,
    ["CHudCrosshair"] = true, -- Souls doesn't usually have a crosshair
    ["CHudHistoryResource"] = true,
    ["CHudPoisonDamageIndicator"] = true,
    ["CHudSquadStatus"] = true,
    ["CHudGeiger"] = true,
}

hook.Add("HUDShouldDraw", "GSouls_HideDefaultHUD", function(name)
    if hide[name] then return false end
end)

-- 2. Disable Suit Zoom
hook.Add("PlayerBindPress", "GSouls_DisableZoom", function(ply, bind, pressed)
    if string.find(bind, "+zoom") then return true end
end)

-- 3. Spawn Menu & Context Menu (Admins Only)
hook.Add("SpawnMenuOpen", "GSouls_AdminOnlySpawnMenu", function()
    if not LocalPlayer():IsAdmin() then return false end
end)

hook.Add("ContextMenuOpen", "GSouls_AdminOnlyContextMenu", function()
    if not LocalPlayer():IsAdmin() then return false end
end)

net.Receive("gsouls_open_menu", function()
    local hasCharacter = net.ReadBool()
    if GSouls and GSouls.OpenMainMenu then
        GSouls:OpenMainMenu(hasCharacter)
    end
end)
