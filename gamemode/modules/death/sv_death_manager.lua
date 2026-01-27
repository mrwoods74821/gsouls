-- Death system server-side logic

-- Override to prevent Gmod ragdoll and track death time
function GM:DoPlayerDeath(ply, attacker, dmginfo)
    if ply._GSoulsInMenu or ply._GSoulsDeathTime or ply._GSoulsSpawning then return end
    
    ply:AddDeaths(1)
    ply._GSoulsDeathTime = CurTime()
    
    -- Track deaths in a row
    local deathsInRow = tonumber(ply:GetPData("GSoulsDeathsInRow", 0)) + 1
    ply:SetPData("GSoulsDeathsInRow", deathsInRow)
    ply:SetNWInt("GSoulsDeathsInRow", deathsInRow)
    
    if deathsInRow >= 5 then
        GSouls:HandleLevelLoss(ply)
    end

    -- Loss 100 XP on death
    GSouls:GrantXP(ply, -100, "Death")
    
    -- Standard Souls logic: previous lost souls disappear on ANY death, even if carrying 0 souls
    if IsValid(ply.GSoulsLostEntity) then
        ply.GSoulsLostEntity:Remove()
        ply.GSoulsLostEntity = nil
    end

    -- Handle New Soul Loss
    local souls = tonumber(ply:GetPData("GSoulsSouls", 0))
    if souls > 0 then
        -- Drop Souls Entity
        local lostSouls = ents.Create("gsouls_lost_souls")
        if IsValid(lostSouls) then
            lostSouls:SetPos(ply:GetPos() + Vector(0, 0, 20))
            lostSouls:SetSouls(souls)
            lostSouls:SetSoulOwner(ply)
            lostSouls:Spawn()
            
            ply.GSoulsLostEntity = lostSouls
        end

        -- Update Total Souls Lost Statistic
        local currentLostTotal = tonumber(ply:GetPData("GSoulsSoulsLost", 0))
        local newLostTotal = currentLostTotal + souls
        ply:SetPData("GSoulsSoulsLost", newLostTotal)
        ply:SetNWInt("GSoulsSoulsLost", newLostTotal)

        -- Reset Current Souls
        ply:SetPData("GSoulsSouls", 0)
        ply:SetNWInt("GSoulsSouls", 0)
        
        net.Start("gsouls_loss_souls")
            net.WriteInt(0, 32)
        net.Send(ply)
    end
    
    if IsValid(attacker) then
        local realAttacker = attacker
        if attacker.GSoulsOwner and IsValid(attacker.GSoulsOwner) then
            realAttacker = attacker.GSoulsOwner
        end

        if realAttacker:IsPlayer() then
            if realAttacker == ply then 
                realAttacker:AddFrags(-1) 
            else 
                -- Use helper to grant souls to attacker (victim's souls or minimum 1000)
                local reward = math.max(1000, souls)
                GSouls:GrantSouls(realAttacker, reward, "GSoulsKillsPlayer", ply:Nick())

                -- Grant XP for killing a player
                local victimLevel = ply:GetNWInt("GSoulsLevel", 1)
                local xpReward = GSouls.XPRewards.Player + (victimLevel * 100)
                GSouls:GrantXP(realAttacker, xpReward, "Killing player " .. ply:Nick())

                realAttacker:AddFrags(1)
            end
        end
    end

    -- Handle Deaths Stats for victim
    if IsValid(attacker) then
        local entType = GSouls:GetEntityType(attacker)
        local statKey = "GSoulsDeathsNPC"
        
        if entType == GSOULS_TYPE_LORD then
            statKey = "GSoulsDeathsLord"
        elseif entType == GSOULS_TYPE_BOSS then
            statKey = "GSoulsDeathsBoss"
        elseif entType == GSOULS_TYPE_MINIBOSS then
            statKey = "GSoulsDeathsMiniBoss"
        elseif entType == GSOULS_TYPE_GREATER then
            statKey = "GSoulsDeathsGreater"
        elseif entType == GSOULS_TYPE_LESSER then
            statKey = "GSoulsDeathsLesser"
        elseif entType == GSOULS_TYPE_PLAYER then
            local realAttacker = attacker
            if attacker.GSoulsOwner and IsValid(attacker.GSoulsOwner) then
                realAttacker = attacker.GSoulsOwner
            end
            if realAttacker != ply then
                statKey = "GSoulsDeathsPlayer"
            else
                statKey = nil -- Suicide, don't track as type death
            end
        end

        if statKey then
            local currentDeaths = tonumber(ply:GetPData(statKey, 0))
            ply:SetPData(statKey, currentDeaths + 1)
            ply:SetNWInt(statKey, currentDeaths + 1)
            
            -- Also update generic NPC death counter if it's not a player
            if entType != GSOULS_TYPE_PLAYER then
                local currentNPC = tonumber(ply:GetPData("GSoulsDeathsNPC", 0))
                ply:SetPData("GSoulsDeathsNPC", currentNPC + 1)
                ply:SetNWInt("GSoulsDeathsNPC", currentNPC + 1)
            end
        end
    end

    if IsValid(ply.GSoulsNPC) and not ply.GSoulsNPC:IsDead() and not ply._GSoulsDying then
        net.Start("gsouls_player_died")
        net.Send(ply)
        
        -- Set spectator mode to NPC
        ply:Spectate(OBS_MODE_CHASE)
        ply:SpectateEntity(ply.GSoulsNPC)
        
        local dmg = DamageInfo()
        dmg:SetDamage(ply.GSoulsNPC:Health() + 100)
        dmg:SetAttacker(attacker or ply)
        dmg:SetInflictor(dmginfo:GetInflictor() or ply)
        dmg:SetDamageType(dmginfo:GetDamageType() or DMG_GENERIC)
        ply.GSoulsNPC:TakeDamageInfo(dmg)
    end
    
    ply._GSoulsDying = nil
end

-- Prevent immediate respawn
function GM:PlayerDeathThink(ply)
    if ply._GSoulsInMenu then
        return false
    end

    -- If we are in the middle of a death animation/screen
    -- Souls death screen is 6s, plus 1s extra black screen delay = 7s total
    if ply._GSoulsDeathTime and CurTime() < ply._GSoulsDeathTime + 7 then
        return false
    end

    -- Force respawn after the delay
    if ply._GSoulsDeathTime and CurTime() >= ply._GSoulsDeathTime + 7 then
        ply:Spawn()
        return true
    end
    
    -- If we are loading a character, don't respawn yet
    if ply:GetNWString("GSoulsClass", "") == "" and not ply._GSoulsInMenu then
        return false
    end

    -- Return true to allow the engine to respawn the player
    return true
end
