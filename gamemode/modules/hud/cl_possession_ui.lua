-- UI logic specifically for NPC possession

-- Disable Suit Zoom
hook.Add("PlayerBindPress", "GSouls_DisableZoom", function(ply, bind, pressed)
    if string.find(bind, "+zoom") then return true end
end)

-- Force Possession Settings
hook.Add("Think", "GSouls_ForcePossessionSettings", function()
    local ply = LocalPlayer()
    if not IsValid(ply) then return end
    if not isfunction(ply.DrG_Possessing) then return end
    
    local possessing = ply:DrG_Possessing()
    if IsValid(possessing) then
        -- Force centered camera
        if possessing.PossessionViews and possessing.PossessionViews[1] then
            possessing.PossessionViews[1].offset = Vector(0, 0, 20)
        end
        -- Force remove crosshair
        possessing.PossessionCrosshair = false
        possessing.PossessionPrompt = false
        
        -- Disable weapon crosshair if using DrGBase possession weapon
        local weapon = ply:GetActiveWeapon()
        if IsValid(weapon) and weapon:GetClass() == "drgbase_possession" then
            weapon.DrawCrosshair = false
        end
    end
end)
