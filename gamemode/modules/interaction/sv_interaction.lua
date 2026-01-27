-- Interaction and bonfire resting logic

net.Receive("gsouls_interact", function(len, ply)
    print("[GSouls] Received interact message from " .. ply:Nick())
    
    -- Get player position or NPC position if possessing
    local pos = ply:GetPos()
    if IsValid(ply.GSoulsNPC) then
        pos = ply.GSoulsNPC:GetPos()
    end

    -- 1. Priority: Check if already resting (any interact button breaks rest)
    if ply:GetNWBool("GSoulsResting", false) then
        ply:GSouls_StopResting()
        return
    end

    -- 2. Check for nearest lost souls entity owned by this player
    local lostSouls = nil
    local minDistSouls = 40000 -- 200 units squared
    
    for _, ent in ipairs(ents.FindByClass("gsouls_lost_souls")) do
        if ent:GetSoulOwner() == ply then
            local dist = ent:GetPos():DistToSqr(pos)
            if dist < minDistSouls then
                minDistSouls = dist
                lostSouls = ent
            end
        end
    end

    if IsValid(lostSouls) then
        local amount = lostSouls:GetSouls()
        local current = tonumber(ply:GetPData("GSoulsSouls", 0))
        local newTotal = current + amount
        
        ply:SetPData("GSoulsSouls", newTotal)
        ply:SetNWInt("GSoulsSouls", newTotal)
        
        net.Start("gsouls_gain_souls")
            net.WriteInt(amount, 32)
            net.WriteInt(newTotal, 32)
        net.Send(ply)

        -- Trigger "RETRIEVAL" UI
        net.Start("gsouls_retrieve_souls")
        net.Send(ply)
        
        -- Grant XP for retrieving souls
        GSouls:GrantXP(ply, GSouls.XPRewards.RetrieveSouls, "Retrieving lost souls")

        -- Play retrieval sound (audible to all nearby)
        if IsValid(ply.GSoulsNPC) then
            ply.GSoulsNPC:EmitSound("ginkleheim/eldenring/main/revive.wav.mp3", 75, 100, 1)
        else
            ply:EmitSound("ginkleheim/eldenring/main/revive.wav.mp3", 75, 100, 1)
        end
        
        print("[GSouls] Player " .. ply:Nick() .. " retrieved " .. amount .. " souls.")
        
        if ply.GSoulsLostEntity == lostSouls then
            ply.GSoulsLostEntity = nil
        end
        lostSouls:Remove()
        return -- Handled
    end

    -- 3. Check for nearest Bonfire
    local bonfire = nil
    local minDistBonfire = 10000 -- 100 units squared
    
    for _, ent in ipairs(ents.FindByClass("gsouls_bonfire")) do
        local dist = ent:GetPos():DistToSqr(pos)
        if dist < minDistBonfire then
            minDistBonfire = dist
            bonfire = ent
        end
    end

    if IsValid(bonfire) then
        -- 1. Check for active combat flag (includes 10s post-combat lockout)
        if ply:GetNWBool("GSoulsInCombat", false) then
            ply:ChatPrint("Cannot rest while in combat!")
            ply:EmitSound("gsouls/gsouls-rollover.mp3", 60, 80, 0.5)
            return
        end

        -- 2. Immediate check for any hostile NPC targeting the player
        -- This provides instant feedback even if the Think hook hasn't run yet
        local targetEnt = IsValid(ply.GSoulsNPC) and ply.GSoulsNPC or ply
        local hostileFound = false
        for _, npc in ipairs(ents.GetAll()) do
            if IsValid(npc) and (npc:IsNPC() or npc:IsNextBot()) and isfunction(npc.GetEnemy) and npc:GetEnemy() == targetEnt then
                local isHostile = true
                if npc.IsDrGNextbot and isfunction(npc.GetRelationship) then
                    isHostile = (npc:GetRelationship(targetEnt) == D_HT)
                elseif isfunction(npc.Disposition) then
                    isHostile = (npc:Disposition(targetEnt) == D_HT)
                end
                
                if isHostile then
                    hostileFound = true
                    GSouls:SetPlayerInCombat(ply) -- Trigger the 10s lockout
                    break
                end
            end
        end

        if hostileFound then
            ply:ChatPrint("Cannot rest while being targeted by enemies!")
            ply:EmitSound("gsouls/gsouls-rollover.mp3", 60, 80, 0.5)
            return
        end

        if not bonfire:GetIsLit() then
            bonfire:Light(ply)
        else
            bonfire:Rest(ply)
        end
        return -- Handled
    end

    print("[GSouls] No valid interactable found within range.")
end)

-- Resting Logic
local PLAYER = debug.getregistry().Player

function PLAYER:GSouls_StartResting(bonfire)
    if self:GetNWBool("GSoulsResting", false) then return end
    
    self:SetNWBool("GSoulsResting", true)
    self:SetNWEntity("GSoulsRestingAt", bonfire)
    
    -- Freeze the player entity
    self:Lock()
    
    -- Sync orientation immediately and set NoTarget
    if IsValid(self.GSoulsNPC) then
        self.GSoulsNPC:SetAbsVelocity(Vector(0,0,0))
        if self.GSoulsNPC.loco then self.GSoulsNPC.loco:SetDesiredSpeed(0) end
        
        local dir = (bonfire:GetPos() - self.GSoulsNPC:GetPos()):Angle()
        dir.p = 0
        self.GSoulsNPC:SetAngles(dir)
        self:SetEyeAngles(dir)

        -- Make the NPC invisible to AI
        self.GSoulsNPC:SetNoTarget(true)
    end

    net.Start("gsouls_bonfire_menu")
        net.WriteBool(true)
    net.Send(self)

    -- Create a server-side think loop to keep the NPC looking at the bonfire
    -- and check for movement keys to break the rest
    local timerID = "GSouls_Resting_" .. self:SteamID64()
    timer.Create(timerID, 0.1, 0, function()
        if not IsValid(self) or not self:GetNWBool("GSoulsResting", false) or not IsValid(bonfire) then
            timer.Remove(timerID)
            return
        end

        -- Keep the NPC oriented towards the fire (DrGBase NPCs often try to turn)
        if IsValid(self.GSoulsNPC) then
            local dir = (bonfire:GetPos() - self.GSoulsNPC:GetPos()):Angle()
            dir.p = 0
            self.GSoulsNPC:SetAngles(dir)
        end
    end)
end

function PLAYER:GSouls_StopResting()
    if not self:GetNWBool("GSoulsResting", false) then return end
    
    self:SetNWBool("GSoulsResting", false)
    self:SetNWEntity("GSoulsRestingAt", NULL)
    
    self:UnLock()
    timer.Remove("GSouls_Resting_" .. self:SteamID64())

    -- Restore visibility to AI
    if IsValid(self.GSoulsNPC) then
        self.GSoulsNPC:SetNoTarget(false)
    end

    net.Start("gsouls_bonfire_menu")
        net.WriteBool(false)
    net.Send(self)
end

-- Use StartCommand to detect "Intention to move" to break rest
hook.Add("StartCommand", "GSouls_Bonfire_BreakRest", function(ply, cmd)
    if ply:GetNWBool("GSoulsResting", false) then
        -- If any movement key is pressed, stop resting
        if cmd:GetForwardMove() != 0 or cmd:GetSideMove() != 0 or cmd:GetUpMove() != 0 then
            ply:GSouls_StopResting()
        end
    end
end)
