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
    
    local possessing = ply:GetNW2Entity("DrGBasePossessing")
    if IsValid(possessing) and possessing.IsDrGNextbot then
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

        -- DYNAMICALLY CLEANUP BINDS
        -- Ensure CTRL (IN_DUCK) is never used for DrGBase actions
        -- and SPACEBAR (IN_JUMP) is the primary dodge/jump key
        if possessing.PossessionBinds then
            -- Block IN_DUCK (CTRL)
            if possessing.PossessionBinds[IN_DUCK] then
                -- If NPC only had dodge on CTRL, move it to SPACEBAR
                if not possessing.PossessionBinds[IN_JUMP] then
                    possessing.PossessionBinds[IN_JUMP] = possessing.PossessionBinds[IN_DUCK]
                end
                possessing.PossessionBinds[IN_DUCK] = nil
            end
            
            -- Block IN_ZOOM (ALT)
            if possessing.PossessionBinds[IN_ZOOM] then
                possessing.PossessionBinds[IN_ZOOM] = nil
            end
        end
    end
end)

-- Robust input blocking for CTRL
hook.Add("CreateMove", "GSouls_BlockPossessionButtons", function(cmd)
    local ply = LocalPlayer()
    if not IsValid(ply) or not isfunction(ply.DrG_IsPossessing) then return end
    
    if ply:DrG_IsPossessing() then
        local buttons = cmd:GetButtons()
        -- Always strip IN_DUCK (CTRL) and IN_ZOOM (ALT) from the possessed NPC's perspective
        -- This ensures DrGBase never sees these buttons pressed
        local mask = bit.bor(IN_DUCK, IN_ZOOM)
        if bit.band(buttons, mask) != 0 then
            cmd:SetButtons(bit.band(buttons, bit.bnot(mask)))
        end
    end
end)
