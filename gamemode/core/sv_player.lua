-- Player-specific server logic

util.AddNetworkString("gsouls_open_menu")
util.AddNetworkString("gsouls_select_class")
util.AddNetworkString("gsouls_load_game")
util.AddNetworkString("gsouls_delete_character")
util.AddNetworkString("gsouls_player_died")
util.AddNetworkString("gsouls_gain_souls")

-- Helper to cleanup NPC
local function CleanupPlayerNPC(ply)
    if IsValid(ply.GSoulsNPC) then
        local npc = ply.GSoulsNPC
        ply.GSoulsNPC = nil
        if IsValid(npc) then
            npc.GSoulsOwner = nil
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

function GM:PlayerInitialSpawn(ply)
    print("[GSouls] Player " .. ply:Nick() .. " has joined.")
    
    local classID = ply:GetPData("GSoulsClass")
    local hasCharacter = classID != nil
    
    -- Prevent initial spawn
    ply._GSoulsInMenu = true
    ply:SetNoDraw(true)
    ply:SetNotSolid(true)
    ply:Lock() -- Lock them so they can't move or trigger things
    ply:KillSilent()
    ply:Spectate(OBS_MODE_ROAMING)

    -- Delay slightly to ensure client is ready
    timer.Simple(1, function()
        if IsValid(ply) then
            net.Start("gsouls_open_menu")
                net.WriteBool(hasCharacter)
                if hasCharacter then
                    net.WriteString(classID)
                    -- For now, we'll send some default level/xp/stats
                    -- In the future, these will be stored in PData or a DB
                    net.WriteInt(ply:GetPData("GSoulsLevel", 1), 32)
                    net.WriteInt(ply:GetPData("GSoulsXP", 0), 32)
                    net.WriteInt(ply:GetPData("GSoulsSouls", 0), 32)
                    net.WriteInt(ply:GetPData("GSoulsEstus", 1), 32)
                end
            net.Send(ply)
        end
    end)
end

net.Receive("gsouls_select_class", function(len, ply)
    local classID = net.ReadString()
    local classData = GSouls:GetClass(classID)
    
    if classData then
        ply:SetNWString("GSoulsClass", classID)
        ply:SetPData("GSoulsClass", classID)
        ply:SetNWInt("GSoulsSouls", tonumber(ply:GetPData("GSoulsSouls", 0)))
        ply:UnLock()
        ply:SetNoDraw(false)
        
        -- Allow spawning now
        ply._GSoulsInMenu = false
        
        -- Cleanup existing NPC if any
        CleanupPlayerNPC(ply)

        ply:Spawn()
        ply:ChatPrint("You have spawned as a " .. classData.Name)
    end
end)

net.Receive("gsouls_load_game", function(len, ply)
    local classID = ply:GetPData("GSoulsClass")
    if classID then
        local classData = GSouls:GetClass(classID)
        if classData then
            ply:SetNWString("GSoulsClass", classID)
            ply:SetNWInt("GSoulsSouls", tonumber(ply:GetPData("GSoulsSouls", 0)))
            ply:UnLock()
            ply:SetNoDraw(false)
            
            -- Allow spawning now
            ply._GSoulsInMenu = false
            
            -- Cleanup existing NPC if any
            CleanupPlayerNPC(ply)

            ply:Spawn()
            ply:ChatPrint("Welcome back, " .. classData.Name)
        end
    end
end)

net.Receive("gsouls_delete_character", function(len, ply)
    print("[GSouls] Player " .. ply:Nick() .. " is deleting their character.")
    
    -- Clear all character-related PData
    ply:RemovePData("GSoulsClass")
    ply:RemovePData("GSoulsLevel")
    ply:RemovePData("GSoulsXP")
    ply:RemovePData("GSoulsEstus")
    ply:RemovePData("GSoulsSouls")
    
    -- Reset networked vars
    ply:SetNWString("GSoulsClass", "")
    
    -- Notify client to refresh menu
    net.Start("gsouls_open_menu")
        net.WriteBool(false) -- hasCharacter = false
    net.Send(ply)
end)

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

    self.BaseClass.PlayerSpawn(self, ply)
    
    -- Ensure we are visible and solid when actually spawning
    ply:SetNoDraw(false)
    ply:SetNotSolid(false)
    ply:UnLock()
    ply:SetObserverMode(OBS_MODE_NONE)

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
        -- Default stats if missing
        local vitality = (classData.Stats and classData.Stats.Vitality) or 10
        ply:SetHealth(vitality * 10)
        ply:SetMaxHealth(vitality * 10)

        -- Handle NPC Possession
        if classData.NPCClass then
            CleanupPlayerNPC(ply)

            local npc = ents.Create(classData.NPCClass)
            if IsValid(npc) then
                npc:SetPos(ply:GetPos())
                npc:SetAngles(ply:GetAngles())
                npc:Spawn()
                npc:Activate()
                
                npc.GSoulsOwner = ply
                ply.GSoulsNPC = npc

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
                timer.Simple(0.1, function()
                    if IsValid(npc) and IsValid(ply) then
                        local res = npc:Possess(ply)
                        if res != "ok" then
                            print("[GSouls] Possession failed: " .. tostring(res))
                        end
                    end
                end)

                -- Link death: If NPC dies, player dies
                local oldOnKilled = npc.OnKilled
                npc.OnKilled = function(s, dmg)
                    if IsValid(s.GSoulsOwner) and s.GSoulsOwner:Alive() then
                        s.GSoulsOwner._GSoulsDying = true
                        
                        -- Set spectator mode to NPC
                        s.GSoulsOwner:Spectate(OBS_MODE_CHASE)
                        s.GSoulsOwner:SpectateEntity(s)
                        
                        net.Start("gsouls_player_died")
                        net.Send(s.GSoulsOwner)
                        s.GSoulsOwner:Kill()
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
        else
            ply:SetModel(classData.Model or "models/player/kleiner.mdl")
        end
    end
end

-- Override to prevent Gmod ragdoll and track death time
function GM:DoPlayerDeath(ply, attacker, dmginfo)
    if ply._GSoulsInMenu then return end
    
    ply:AddDeaths(1)
    ply._GSoulsDeathTime = CurTime()
    
    if IsValid(attacker) and attacker:IsPlayer() then
        if attacker == ply then attacker:AddFrags(-1) else attacker:AddFrags(1) end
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
    if ply._GSoulsDeathTime and CurTime() < ply._GSoulsDeathTime + 6 then
        return false
    end
    
    -- If we are loading a character, don't respawn yet
    if ply:GetNWString("GSoulsClass", "") == "" and not ply._GSoulsInMenu then
        return false
    end

    return true
end

-- Cleanup on disconnect
hook.Add("PlayerDisconnected", "GSouls_CleanupNPC", function(ply)
    CleanupPlayerNPC(ply)
end)
