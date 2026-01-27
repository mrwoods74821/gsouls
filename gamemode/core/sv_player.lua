-- Player-specific server logic

function GM:PlayerLoadout(ply)
    -- Do not give any default sandbox weapons
    return true
end

function GM:PlayerSpawn(ply)
    -- If we are in the menu, don't do anything else (should be handled by spectator mode)
    if ply._GSoulsInMenu then 
        ply:SetNoDraw(true)
        ply:SetNotSolid(true)
        ply:Spectate(OBS_MODE_ROAMING)
        return 
    end

    -- Protect player during spawn process
    ply._GSoulsSpawning = true
    ply._GSoulsDeathTime = nil
    ply._GSoulsDying = nil

    self.BaseClass.PlayerSpawn(self, ply)
    
    -- Notify client of respawn to start fade-in
    net.Start("gsouls_player_respawned")
    net.Send(ply)

    -- Handle Level Lost UI notification
    if ply._GSoulsLevelLostPending then
        ply._GSoulsLevelLostPending = nil
        
        -- 5 second delay for dramatic effect after spawning
        timer.Simple(5, function()
            if not IsValid(ply) then return end
            
            net.Start("gsouls_level_lost")
            net.Send(ply)
            
            -- Play level lost sound audible to others nearby
            local soundPath = "ginkleheim/eldenring/main/levellost.wav.mp3"
            if IsValid(ply.GSoulsNPC) then
                ply.GSoulsNPC:EmitSound(soundPath, 85, 100, 1)
            else
                ply:EmitSound(soundPath, 85, 100, 1)
            end
        end)
    end

    -- Play respawn sound audible to all (only if not spawning via NPC possession which has its own sound)
    if not classData or not classData.NPCClass then
        ply:EmitSound("ginkleheim/eldenring/main/spawn.wav.mp3", 75, 100, 1)
    end
    
    -- Ensure we are visible and solid when actually spawning
    ply:SetNoDraw(false)
    ply:SetNotSolid(false)
    ply:UnLock()
    ply:SetObserverMode(OBS_MODE_NONE)

    -- Prevent collision with the NPC we are about to spawn
    ply:SetCollisionGroup(COLLISION_GROUP_DEBRIS)

    -- Strip everything just in case
    ply:StripWeapons()
    ply:StripAmmo()

    -- Disable default zoom
    ply:SetCanZoom(false)
    
    local classID = ply:GetNWString("GSoulsClass", "")
    if classID == "" then
        classID = ply:GetPData("GSoulsClass", "")
        if classID != "" then
            ply:SetNWString("GSoulsClass", classID)
        end
    end
    local classData = GSouls:GetClass(classID)
    
    if classData then
        -- Calculate current stats
        local stats = GSouls:GetPlayerStats(ply)
        ply:SetMaxHealth(stats.HP)
        ply:SetHealth(stats.HP)
        
        -- Handle NPC Possession
        if classData.NPCClass then
            GSouls:PossessClassNPC(ply, classData.NPCClass, stats)
        else
            ply:SetModel(classData.Model or "models/player/kleiner.mdl")
            ply._GSoulsSpawning = false
        end
    end
end

-- Combat Status Tracking
function GSouls:SetPlayerInCombat(ply)
    if not IsValid(ply) or not ply:IsPlayer() then return end
    
    ply:SetNWBool("GSoulsInCombat", true)
    
    local timerID = "GSoulsCombat_" .. ply:SteamID64()
    -- Reset timer if already exists
    timer.Create(timerID, 10, 1, function()
        if IsValid(ply) then
            ply:SetNWBool("GSoulsInCombat", false)
        end
    end)
end

-- Hook to detect when NPCs target players
local nextTargetCheck = 0
hook.Add("Think", "GSouls_CombatTargetCheck", function()
    if CurTime() < nextTargetCheck then return end
    nextTargetCheck = CurTime() + 0.5 -- Check every 0.5 seconds for responsiveness
    
    local players = player.GetAll()
    local allEnts = ents.GetAll()
    
    for _, ply in ipairs(players) do
        if not ply:Alive() or ply:GetNWBool("GSoulsInMenu", false) then continue end
        
        local targetEnt = ply
        if IsValid(ply.GSoulsNPC) then targetEnt = ply.GSoulsNPC end
        
        for _, npc in ipairs(allEnts) do
            if IsValid(npc) and (npc:IsNPC() or npc:IsNextBot()) and isfunction(npc.GetEnemy) and npc:GetEnemy() == targetEnt then
                -- Check if NPC is hostile
                local isHostile = true
                
                -- DrGBase specific check
                if npc.IsDrGNextbot and isfunction(npc.GetRelationship) then
                    isHostile = (npc:GetRelationship(targetEnt) == D_HT)
                elseif isfunction(npc.Disposition) then
                    isHostile = (npc:Disposition(targetEnt) == D_HT)
                end
                
                if isHostile then
                    GSouls:SetPlayerInCombat(ply)
                    break
                end
            end
        end
    end
end)

function GM:EntityTakeDamage(target, dmginfo)

    -- Prevent damage to player while they are spawning/possessing
    if target:IsPlayer() and target._GSoulsSpawning then
        dmginfo:SetDamage(0)
        return true
    end

    -- Prevent damage while resting at a bonfire
    local victim = target
    local victimPly = nil
    if victim:IsPlayer() then 
        victimPly = victim 
    elseif victim.GSoulsOwner and IsValid(victim.GSoulsOwner) then 
        victimPly = victim.GSoulsOwner 
    end

    if IsValid(victimPly) and victimPly:GetNWBool("GSoulsResting", false) then
        dmginfo:SetDamage(0)
        return true
    end

    -- Combat Status Tracking
    local attacker = dmginfo:GetAttacker()
    local victim = target
    
    -- If player is attacker
    if IsValid(attacker) then
        if attacker:IsPlayer() then
            GSouls:SetPlayerInCombat(attacker)
        elseif attacker.GSoulsOwner and IsValid(attacker.GSoulsOwner) then
            GSouls:SetPlayerInCombat(attacker.GSoulsOwner)
        end
    end

    -- If player is victim
    if IsValid(victim) then
        if victim:IsPlayer() then
            GSouls:SetPlayerInCombat(victim)
        elseif victim.GSoulsOwner and IsValid(victim.GSoulsOwner) then
            GSouls:SetPlayerInCombat(victim.GSoulsOwner)
        end
    end
end

-- Cleanup on disconnect
hook.Add("PlayerDisconnected", "GSouls_CleanupNPC", function(ply)
    CleanupPlayerNPC(ply)
end)
