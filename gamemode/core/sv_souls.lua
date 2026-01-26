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
            
            if entType == GSOULS_TYPE_BOSS then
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
