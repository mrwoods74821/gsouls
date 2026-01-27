-- Soul Gain Logic

-- Helper to grant souls and update stats
function GSouls:GrantSouls(ply, amount, statKey, victimName)
    if not IsValid(ply) or not ply:IsPlayer() then return end
    
    -- Increment Stat if provided
    if statKey then
        local current = tonumber(ply:GetPData(statKey, 0))
        ply:SetPData(statKey, current + 1)
        ply:SetNWInt(statKey, current + 1)

        -- Generic NPC kill counter (for non-player kills)
        if statKey != "GSoulsKillsPlayer" then
            local currentNPC = tonumber(ply:GetPData("GSoulsKillsNPC", 0))
            ply:SetPData("GSoulsKillsNPC", currentNPC + 1)
            ply:SetNWInt("GSoulsKillsNPC", currentNPC + 1)
        end
    end

    -- Update Souls
    local currentSouls = tonumber(ply:GetPData("GSoulsSouls", 0))
    local newSouls = currentSouls + amount
    
    ply:SetPData("GSoulsSouls", newSouls)
    ply:SetNWInt("GSoulsSouls", newSouls)
    
    net.Start("gsouls_gain_souls")
        net.WriteInt(amount, 32)
        net.WriteInt(newSouls, 32)
    net.Send(ply)
    
    print("[GSouls] Player " .. ply:Nick() .. " gained " .. amount .. " souls" .. (victimName and (" from " .. victimName) or "") .. ". Total: " .. newSouls)
end

-- Helper to grant XP
function GSouls:GrantXP(ply, amount, reason)
    if not IsValid(ply) or not ply:IsPlayer() then return end
    
    local currentXP = tonumber(ply:GetPData("GSoulsXP", 0))
    local newXP = math.max(0, currentXP + amount)
    local diff = newXP - currentXP
    
    -- Save and Network
    ply:SetPData("GSoulsXP", newXP)
    ply:SetNWInt("GSoulsXP", newXP)
    
    if diff > 0 then
        net.Start("gsouls_gain_xp")
            net.WriteInt(diff, 32)
            net.WriteInt(newXP, 32)
        net.Send(ply)
    elseif diff < 0 then
        -- We might want a separate net message for loss or reuse gain with negative
        -- For now, the UI might need to handle negative diff or just show the new total
        net.Start("gsouls_gain_xp")
            net.WriteInt(diff, 32)
            net.WriteInt(newXP, 32)
        net.Send(ply)
    end
    
    print("[GSouls] Player " .. ply:Nick() .. " " .. (diff >= 0 and "gained " or "lost ") .. math.abs(diff) .. " XP (" .. (reason or "unknown") .. "). Total XP: " .. newXP)
end

function GM:OnNPCKilled(npc, attacker, inflictor)
    -- Handle NPC Death Effects (Dissolve into dust/ashes)
    if IsValid(npc) and npc.IsDrGNextbot then
        -- Only apply to non-player NPCs (players have their own logic in their class files)
        local entType = GSouls:GetEntityType(npc)
        if entType != GSOULS_TYPE_PLAYER then
            -- Trigger the dissolve effect
            -- We use the same particle as the player base: "ds3_boss_dissolve"
            -- Since we can't easily modify the NPC's internal OnDeath from here without risk,
            -- we trigger it immediately upon being killed.
            
            -- Stop any existing particles
            if isfunction(npc.StopParticles) then npc:StopParticles() end
            
            -- Create the dissolve effect multiple times for density
            for i = 1, 3 do
                local delay = (i - 1) * 0.5
                timer.Simple(delay, function()
                    if IsValid(npc) then
                        ParticleEffectAttach("ds3_boss_dissolve", PATTACH_POINT_FOLLOW, npc, 1)
                    end
                end)
            end

            -- Performance: Fade out and remove the NPC
            -- We match the player's 3-second cleanup
            npc:SetRenderMode(RENDERMODE_TRANSCOLOR)
            local startColor = npc:GetColor()
            local steps = 20
            for i = 1, steps do
                timer.Simple(1 + (i * 0.1), function()
                    if IsValid(npc) then
                        local alpha = math.max(255 - (i * (255 / steps)), 0)
                        npc:SetColor(Color(startColor.r, startColor.g, startColor.b, alpha))
                    end
                end)
            end

            -- Final removal
            SafeRemoveEntityDelayed(npc, 3.5)
        else
            -- For player-owned NPCs, ensure they also dissolve if they don't already
            -- (Some player base classes might have it commented out or missing)
            -- We check if the player is valid and the NPC is their GSoulsNPC
            local owner = npc.GSoulsOwner
            if IsValid(owner) and owner:IsPlayer() and owner.GSoulsNPC == npc then
                -- Trigger the same dissolve density for players
                for i = 1, 2 do
                    local delay = 0.5 + (i * 0.5)
                    timer.Simple(delay, function()
                        if IsValid(npc) then
                            ParticleEffectAttach("ds3_boss_dissolve", PATTACH_POINT_FOLLOW, npc, 1)
                        end
                    end)
                end
            end
        end
    end

    if IsValid(attacker) then
        local ply = nil
        if attacker:IsPlayer() then
            ply = attacker
        elseif attacker.GSoulsOwner and IsValid(attacker.GSoulsOwner) then
            ply = attacker.GSoulsOwner
        end

        if ply then
            local entType = GSouls:GetEntityType(npc)
            
            -- Players and player-owned NPCs are handled in GM:DoPlayerDeath 
            -- to avoid double rewards and ensure accurate soul theft
            if entType == GSOULS_TYPE_PLAYER then return end

            -- Determine rewards and stats based on entity type
            local amount = 100
            local xpAmount = 50
            local statKey = "GSoulsKillsNPC"
            
            if entType == GSOULS_TYPE_LORD then
                amount = 50000
                xpAmount = math.random(GSouls.XPRewards.Lord.min, GSouls.XPRewards.Lord.max)
                statKey = "GSoulsKillsLord"
            elseif entType == GSOULS_TYPE_BOSS then
                amount = 10000
                xpAmount = math.random(GSouls.XPRewards.Boss.min, GSouls.XPRewards.Boss.max)
                statKey = "GSoulsKillsBoss"
            elseif entType == GSOULS_TYPE_MINIBOSS then
                amount = 2500
                xpAmount = math.random(GSouls.XPRewards.MiniBoss.min, GSouls.XPRewards.MiniBoss.max)
                statKey = "GSoulsKillsMiniBoss"
            elseif entType == GSOULS_TYPE_GREATER then
                -- Randomized "solid" numbers between 1000-3000 (multiples of 100)
                amount = math.random(10, 30) * 100
                xpAmount = math.random(GSouls.XPRewards.Greater.min, GSouls.XPRewards.Greater.max)
                statKey = "GSoulsKillsGreater"
            elseif entType == GSOULS_TYPE_LESSER then
                -- Randomized "solid" numbers between 50-500 (multiples of 10, avoiding specific "messy" ones)
                amount = math.random(5, 50) * 10
                while amount == 150 or amount == 250 or amount == 350 or amount == 450 do
                    amount = math.random(5, 50) * 10
                end
                xpAmount = math.random(GSouls.XPRewards.Lesser.min, GSouls.XPRewards.Lesser.max)
                statKey = "GSoulsKillsLesser"
            end
            
            GSouls:GrantSouls(ply, amount, statKey, npc:GetClass())
            GSouls:GrantXP(ply, xpAmount, "Killing " .. npc:GetClass())
        end
    end
end
