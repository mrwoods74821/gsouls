-- NPC Possession and Cleanup Logic

-- Helper to cleanup NPC
function GSouls:CleanupPlayerNPC(ply)
    -- Use DrGBase internal dispossess if available
    if isfunction(ply.DrG_IsPossessing) and ply:DrG_IsPossessing() then
        local possessing = ply:DrG_Possessing()
        if IsValid(possessing) and possessing.Dispossess then
            possessing:Dispossess()
        end
    end

    if IsValid(ply.GSoulsNPC) then
        local npc = ply.GSoulsNPC
        ply.GSoulsNPC = nil
        
        -- Reset player movement state
        timer.Remove("GSouls_Sync_" .. ply:SteamID64())
        ply:SetParent(nil)
        ply:SetMoveType(MOVETYPE_WALK)
        ply:SetNotSolid(false)
        ply:SetCollisionGroup(COLLISION_GROUP_PLAYER)

        if IsValid(npc) then
            npc.GSoulsOwner = nil
            npc:StopParticles()
            -- Explicitly clear DrGBase possession vars on player to avoid "already possessing" errors
            if ply.SetNW2Entity then
                ply:SetNW2Entity("DrGBasePossessing", NULL)
            end
            if not npc:IsDead() then
                npc:Remove()
            end
        end
    end
end

-- Handle NPC Possession Logic
function GSouls:PossessClassNPC(ply, npcClass, stats)
    if not IsValid(ply) or not npcClass then return end

    self:CleanupPlayerNPC(ply)

    local npc = ents.Create(npcClass)
    if not IsValid(npc) then return end

    -- Trace down to find the floor for the NPC spawn
    local spawnPos = ply:GetPos()
    local tr = util.TraceLine({
        start = spawnPos + Vector(0, 0, 50),
        endpos = spawnPos - Vector(0, 0, 1000),
        filter = ply,
        mask = MASK_SOLID_BRUSHONLY
    })
    
    if tr.Hit then
        spawnPos = tr.HitPos
    end

    npc:SetPos(spawnPos)
    npc:SetAngles(ply:GetAngles())
    npc:Spawn()
    npc:Activate()
    
    -- Sync NPC health and stamina with player stats
    npc:SetMaxHealth(stats.HP)
    npc:SetHealth(stats.HP)
    npc.StartHealth = stats.HP -- Ensure internal StartHealth is also updated
    
    -- DrGBase Stamina handling
    if npc.SetMaxStamina then
        npc:SetMaxStamina(stats.Stamina)
        npc:SetStamina(stats.Stamina)
    else
        -- Fallback for direct variable access
        npc.MaxStamina = stats.Stamina
        npc.Stamina = stats.Stamina
    end
    
    -- Make NPC temporarily invulnerable until possessed
    npc:SetNoTarget(true)
    npc._GSoulsSpawning = true -- Flag to prevent killing owner
    npc.GSoulsOwner = ply
    ply.GSoulsNPC = npc

    -- Prevent collision with the player
    npc:SetCollisionGroup(COLLISION_GROUP_DEBRIS)

    -- Prevent dispossessing unless dead
    npc.CanDispossess = function(s, p) 
        if not IsValid(s) or s:IsDead() then return true end
        if IsValid(p) and not p:Alive() then return true end
        return false 
    end
    
    -- Ensure dispossession doesn't wake up AI if we are dead
    local oldDispossess = npc.Dispossess
    npc.Dispossess = function(s)
        if s:IsDead() or s:GetNW2Bool("DrGBaseDead") then return "ok" end
        if isfunction(oldDispossess) then return oldDispossess(s) end
    end

    -- Force possession with a slight delay
    timer.Simple(0.2, function()
        if IsValid(npc) and IsValid(ply) and ply:Alive() then
            local res = npc:Possess(ply)
            if res == "ok" then
                -- Success!
                npc:SetNoTarget(false)
                
                -- Fix "Gravitate Back" Bug: Make player non-physical and sync position manually
                ply:SetMoveType(MOVETYPE_NONE)
                ply:SetNotSolid(true)
                ply:SetCollisionGroup(COLLISION_GROUP_IN_VEHICLE)
                
                -- Create a timer-based sync to ensure the player entity follows the NPC on the server
                local timerID = "GSouls_Sync_" .. ply:SteamID64()
                timer.Create(timerID, 0.1, 0, function()
                    if IsValid(ply) and IsValid(npc) and ply:Alive() and ply:GetNW2Entity("DrGBasePossessing") == npc then
                        ply:SetPos(npc:GetPos())
                    else
                        timer.Remove(timerID)
                    end
                end)
                
                -- Sync Estus count to NPC
                npc:SetNumEST(ply:GetNWInt("GSoulsEstus", 2))
                
                -- CLEANUP BINDS ON SERVER
                -- Ensure CTRL (IN_DUCK) is never used for DrGBase actions
                if npc.PossessionBinds then
                    if npc.PossessionBinds[IN_DUCK] then
                        if not npc.PossessionBinds[IN_JUMP] then
                            npc.PossessionBinds[IN_JUMP] = npc.PossessionBinds[IN_DUCK]
                        end
                        npc.PossessionBinds[IN_DUCK] = nil
                    end
                    if npc.PossessionBinds[IN_ZOOM] then
                        npc.PossessionBinds[IN_ZOOM] = nil
                    end
                end

                -- Keep spawning flag for a short duration to ensure stability
                timer.Simple(1.5, function()
                    if IsValid(npc) then 
                        npc._GSoulsSpawning = false 
                        npc:SetCollisionGroup(COLLISION_GROUP_NPC)
                    end
                    if IsValid(ply) then 
                        ply._GSoulsSpawning = false 
                    end
                end)
                
                -- Use coroutine to ensure spawn animation plays fully
                npc:CallInCoroutine(function(s)
                    if s.PrecacheParticleSystem then
                        s:PrecacheParticleSystem("ds3_cinder_bless_cast")
                    end
                    
                    -- Try to find a chest attachment, fallback to generic indices
                    local attach = s:LookupAttachment("chest")
                    if attach == 0 then attach = s:LookupAttachment("forward") end
                    if attach == 0 then attach = 3 end -- Index 3 is commonly the chest for these NPCs
                    
                    ParticleEffectAttach("ds3_cinder_bless_cast", PATTACH_POINT_FOLLOW, s, attach)
                    
                    -- Play spawn sound from the NPC
                    s:EmitSound("ginkleheim/eldenring/main/spawn.wav.mp3", 80, 100, 1)
                    
                    s:PlaySequenceAndWait("spawn")
                    s:StopParticles()
                end)
                
                -- Freeze player movement during spawn animation
                if ply.Lock then ply:Lock() end
                timer.Simple(4.5, function() -- Duration of the spawn animation
                    if IsValid(ply) then ply:UnLock() end
                end)
            else
                print("[GSouls] Possession failed: " .. tostring(res))
                -- Try one more time if it failed and player is still alive
                timer.Simple(0.5, function()
                    if IsValid(npc) and IsValid(ply) and ply:Alive() and not IsValid(ply:GetNW2Entity("DrGBasePossessing")) then
                        local res2 = npc:Possess(ply)
                        if res2 == "ok" then
                            npc:SetNoTarget(false)
                            
                            -- Fix "Gravitate Back" Bug: Make player non-physical and sync position manually
                            ply:SetMoveType(MOVETYPE_NONE)
                            ply:SetNotSolid(true)
                            ply:SetCollisionGroup(COLLISION_GROUP_IN_VEHICLE)

                            local timerID = "GSouls_Sync_" .. ply:SteamID64()
                            timer.Create(timerID, 0.1, 0, function()
                                if IsValid(ply) and IsValid(npc) and ply:Alive() and ply:GetNW2Entity("DrGBasePossessing") == npc then
                                    ply:SetPos(npc:GetPos())
                                else
                                    timer.Remove(timerID)
                                end
                            end)

                            -- Sync Estus count to NPC
                            npc:SetNumEST(ply:GetNWInt("GSoulsEstus", 2))

                            timer.Simple(1, function()
                                if IsValid(ply) then 
                                    ply._GSoulsSpawning = false 
                                end
                                if IsValid(npc) then 
                                    npc._GSoulsSpawning = false 
                                    npc:SetCollisionGroup(COLLISION_GROUP_NPC)
                                end
                            end)
                            npc:PlaySequence("spawn")
                        else
                            -- Total failure, clean up
                            ply._GSoulsSpawning = false
                            timer.Remove("GSouls_Sync_" .. ply:SteamID64())
                            ply:SetMoveType(MOVETYPE_WALK)
                            ply:SetNotSolid(false)
                            ply:SetCollisionGroup(COLLISION_GROUP_PLAYER)
                            npc:Remove()
                        end
                    end
                end)
            end
        elseif IsValid(ply) then
            ply._GSoulsSpawning = false
            ply:SetCollisionGroup(COLLISION_GROUP_PLAYER)
        end
    end)

    -- Link death: If NPC dies, player dies
    local oldOnKilled = npc.OnKilled
    npc.OnKilled = function(s, dmg)
        local owner = s.GSoulsOwner
        if IsValid(owner) and owner:Alive() and not owner._GSoulsSpawning and not s._GSoulsSpawning then
            owner._GSoulsDying = true
            
            -- Set spectator mode to NPC
            owner:Spectate(OBS_MODE_CHASE)
            owner:SpectateEntity(s)
            
            net.Start("gsouls_player_died")
            net.Send(owner)
            owner:Kill()
        end
        if isfunction(oldOnKilled) then oldOnKilled(s, dmg) end
    end

    -- Custom death animation handling
    npc.RagdollOnDeath = false
    local oldOnDeath = npc.OnDeath
    npc.OnDeath = function(s, dmg, hitgroup)
        -- Kill all AI behaviors immediately
        s:SetNoTarget(true)
        s:SetAbsVelocity(Vector(0,0,0))
        if s.loco then s.loco:SetDesiredSpeed(0) end
        
        -- Prevent DrGBase from restarting behaviors
        s.BehaveUpdate = function() end
        s.BehaveStart = function() end

        -- Play random death animation
        local deathSeq = "death" .. math.random(1, 7)
        s:PlaySequenceAndWait(deathSeq)
        
        -- Let original OnDeath handle any final cleanup/ragdoll
        local res
        if isfunction(oldOnDeath) then res = oldOnDeath(s, dmg, hitgroup) end
        
        -- Final removal
        timer.Simple(2, function() if IsValid(s) then s:Remove() end end)
        return res
    end
    
    npc:CallOnRemove("GSouls_NPC_Cleanup", function(ent)
        if IsValid(ent.GSoulsOwner) then
            ent.GSoulsOwner.GSoulsNPC = nil
        end
    end)
end
