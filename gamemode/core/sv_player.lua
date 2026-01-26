-- Player-specific server logic

util.AddNetworkString("gsouls_open_menu")
util.AddNetworkString("gsouls_request_menu")
util.AddNetworkString("gsouls_select_class")
util.AddNetworkString("gsouls_load_game")
util.AddNetworkString("gsouls_delete_character")
util.AddNetworkString("gsouls_player_died")
util.AddNetworkString("gsouls_player_respawned")
util.AddNetworkString("gsouls_gain_souls")
util.AddNetworkString("gsouls_gain_xp")
util.AddNetworkString("gsouls_loss_souls")
util.AddNetworkString("gsouls_retrieve_souls")
util.AddNetworkString("gsouls_interact")
util.AddNetworkString("gsouls_bonfire_menu")
util.AddNetworkString("gsouls_apply_levelup")
util.AddNetworkString("gsouls_level_lost")
util.AddNetworkString("gsouls_bonfire_lit")

local function NetworkPlayerStats(ply)
    if not IsValid(ply) then return end
    
    ply:SetNWInt("GSoulsSouls", tonumber(ply:GetPData("GSoulsSouls", 0)))
    ply:SetNWInt("GSoulsLevel", tonumber(ply:GetPData("GSoulsLevel", 1)))
    ply:SetNWInt("GSoulsXP", tonumber(ply:GetPData("GSoulsXP", 0)))
    ply:SetNWInt("GSoulsAttributePoints", tonumber(ply:GetPData("GSoulsAttributePoints", 0)))
    local classID = ply:GetPData("GSoulsClass", "")
    ply:SetNWString("GSoulsClass", classID)
    
    local classData = GSouls:GetClass(classID)
    
    local defaultEstus = (classData and classData.StartingFlasks) or 2
    local currentEstus = tonumber(ply:GetPData("GSoulsEstus", defaultEstus))
    
    -- If player has less than starting amount and hasn't upgraded yet (just joined/updated)
    if currentEstus < defaultEstus then
        currentEstus = defaultEstus
        ply:SetPData("GSoulsEstus", currentEstus)
    end
    
    ply:SetNWInt("GSoulsEstus", currentEstus)
    
    if classData and classData.NPCClass then
        ply:SetNWString("GSoulsClassNPC", classData.NPCClass)
    end

    -- Network Character Attributes
    local attrs = {}
    for _, attr in ipairs(GSouls.Attributes) do
        local default = 10
        if classData and classData.Stats and classData.Stats[attr] then
            default = classData.Stats[attr]
        end
        local val = tonumber(ply:GetPData("GSoulsAttr_" .. attr, default))
        ply:SetNWInt("GSoulsAttr_" .. attr, val)
        attrs[attr] = val
    end

    -- Update derived stats (Max HP, etc.)
    if classData then
        local stats = GSouls:GetDerivedStats(attrs, classData.NPCClass)
        ply:SetMaxHealth(stats.HP)
        if not ply._GSoulsSpawning then
            ply:SetHealth(math.min(ply:Health(), stats.HP))
        end

        -- Update currently possessed NPC
        if IsValid(ply.GSoulsNPC) then
            ply.GSoulsNPC:SetMaxHealth(stats.HP)
            ply.GSoulsNPC:SetHealth(math.min(ply.GSoulsNPC:Health(), stats.HP))
            if ply.GSoulsNPC.SetMaxStamina then
                ply.GSoulsNPC:SetMaxStamina(stats.Stamina)
            else
                ply.GSoulsNPC.MaxStamina = stats.Stamina
            end
            
            -- Sync raw attributes to NPC entity for external/DrGBase compatibility
            for attr, val in pairs(attrs) do
                ply.GSoulsNPC:SetNWInt("GSoulsAttr_" .. attr, val)
            end
            ply.GSoulsNPC:SetNWInt("GSoulsLevel", ply:GetNWInt("GSoulsLevel", 1))
        end
    end

    -- Network Kill Stats
    ply:SetNWInt("GSoulsKillsNPC", tonumber(ply:GetPData("GSoulsKillsNPC", 0)))
    ply:SetNWInt("GSoulsKillsLesser", tonumber(ply:GetPData("GSoulsKillsLesser", 0)))
    ply:SetNWInt("GSoulsKillsGreater", tonumber(ply:GetPData("GSoulsKillsGreater", 0)))
    ply:SetNWInt("GSoulsKillsMiniBoss", tonumber(ply:GetPData("GSoulsKillsMiniBoss", 0)))
    ply:SetNWInt("GSoulsKillsBoss", tonumber(ply:GetPData("GSoulsKillsBoss", 0)))
    ply:SetNWInt("GSoulsKillsPlayer", tonumber(ply:GetPData("GSoulsKillsPlayer", 0)))
    
    -- Network Death Stats
    ply:SetNWInt("GSoulsDeathsNPC", tonumber(ply:GetPData("GSoulsDeathsNPC", 0)))
    ply:SetNWInt("GSoulsDeathsLesser", tonumber(ply:GetPData("GSoulsDeathsLesser", 0)))
    ply:SetNWInt("GSoulsDeathsGreater", tonumber(ply:GetPData("GSoulsDeathsGreater", 0)))
    ply:SetNWInt("GSoulsDeathsMiniBoss", tonumber(ply:GetPData("GSoulsDeathsMiniBoss", 0)))
    ply:SetNWInt("GSoulsDeathsBoss", tonumber(ply:GetPData("GSoulsDeathsBoss", 0)))
    ply:SetNWInt("GSoulsDeathsPlayer", tonumber(ply:GetPData("GSoulsDeathsPlayer", 0)))
    
    ply:SetNWInt("GSoulsSoulsLost", tonumber(ply:GetPData("GSoulsSoulsLost", 0)))
    ply:SetNWInt("GSoulsDeathsInRow", tonumber(ply:GetPData("GSoulsDeathsInRow", 0)))
end

function GSouls:HandleLevelLoss(ply)
    if not IsValid(ply) then return end
    
    local currentLevel = tonumber(ply:GetPData("GSoulsLevel", 1))
    if currentLevel <= 1 then 
        ply:SetPData("GSoulsDeathsInRow", 0)
        return 
    end
    
    -- 1. Reduce Level
    local newLevel = currentLevel - 1
    ply:SetPData("GSoulsLevel", newLevel)
    ply:SetNWInt("GSoulsLevel", newLevel)
    
    -- 2. Handle Attribute Reversion
    local currentPoints = tonumber(ply:GetPData("GSoulsAttributePoints", 0))
    local pointRemoved = false

    -- Priority 1: Remove an unspent point if they have any in their pool
    if currentPoints > 0 then
        local newPoints = currentPoints - 1
        ply:SetPData("GSoulsAttributePoints", newPoints)
        ply:SetNWInt("GSoulsAttributePoints", newPoints)
        pointRemoved = true
    end

    -- Priority 2: If no unspent points, remove from a spent attribute
    if not pointRemoved then
        local classID = ply:GetPData("GSoulsClass", "")
        local classData = GSouls:GetClass(classID)
        
        local availableAttributes = table.Copy(GSouls.Attributes)
        table.Shuffle(availableAttributes)
        
        for _, attr in ipairs(availableAttributes) do
            local default = (classData and classData.Stats and classData.Stats[attr]) or 10
            local current = tonumber(ply:GetPData("GSoulsAttr_" .. attr, default))
            
            if current > default then
                ply:SetPData("GSoulsAttr_" .. attr, current - 1)
                ply:SetNWInt("GSoulsAttr_" .. attr, current - 1)
                pointRemoved = true
                break
            end
        end
    end
    
    -- Reset death counter
    ply:SetPData("GSoulsDeathsInRow", 0)
    ply:SetNWInt("GSoulsDeathsInRow", 0)
    
    -- Refresh stats (HP, etc.)
    NetworkPlayerStats(ply)
    
    -- Flag for UI display on next spawn
    ply._GSoulsLevelLostPending = true
    
    print("[GSouls] Player " .. ply:Nick() .. " lost a level due to 5 consecutive deaths.")
end

net.Receive("gsouls_apply_levelup", function(len, ply)
    if not IsValid(ply) or not ply:IsPlayer() then return end
    
    local level = net.ReadInt(32)
    local xp = net.ReadInt(32)
    local attrPoints = net.ReadInt(32)
    local attrs = {}
    for _, attr in ipairs(GSouls.Attributes) do
        attrs[attr] = net.ReadInt(32)
    end
    
    -- Verification (Basic)
    -- In a production environment, you'd calculate if the XP spent matches the levels gained
    -- and if the attribute points spent match the points available.
    
    ply:SetPData("GSoulsLevel", level)
    ply:SetNWInt("GSoulsLevel", level)
    
    ply:SetPData("GSoulsXP", xp)
    ply:SetNWInt("GSoulsXP", xp)
    
    ply:SetPData("GSoulsAttributePoints", attrPoints)
    ply:SetNWInt("GSoulsAttributePoints", attrPoints)
    
    -- Reset death in a row counter upon leveling up successfully
    ply:SetPData("GSoulsDeathsInRow", 0)
    ply:SetNWInt("GSoulsDeathsInRow", 0)
    
    for attr, val in pairs(attrs) do
        ply:SetPData("GSoulsAttr_" .. attr, val)
        ply:SetNWInt("GSoulsAttr_" .. attr, val)
    end
    
    -- Force stat refresh
    NetworkPlayerStats(ply)
    
    ply:ChatPrint("Character progression applied.")
    
    local soundPath = "ginkleheim/eldenring/main/levelup.wav.mp3"
    if IsValid(ply.GSoulsNPC) then
        ply.GSoulsNPC:EmitSound(soundPath, 100, 100, 1)
    else
        ply:EmitSound(soundPath, 100, 100, 1)
    end
end)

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
    
    -- Sync orientation immediately
    if IsValid(self.GSoulsNPC) then
        self.GSoulsNPC:SetAbsVelocity(Vector(0,0,0))
        if self.GSoulsNPC.loco then self.GSoulsNPC.loco:SetDesiredSpeed(0) end
        
        local dir = (bonfire:GetPos() - self.GSoulsNPC:GetPos()):Angle()
        dir.p = 0
        self.GSoulsNPC:SetAngles(dir)
        self:SetEyeAngles(dir)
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

    net.Start("gsouls_bonfire_menu")
        net.WriteBool(false)
    net.Send(self)
end

-- Use StartCommand to detect "Intention to move" to break rest
-- This is more reliable than SetupMove when the player is Locked
hook.Add("StartCommand", "GSouls_Bonfire_BreakRest", function(ply, cmd)
    if ply:GetNWBool("GSoulsResting", false) then
        -- If any movement key is pressed, stop resting
        if cmd:GetForwardMove() != 0 or cmd:GetSideMove() != 0 or cmd:GetUpMove() != 0 then
            ply:GSouls_StopResting()
        end
    end
end)

-- Helper to cleanup NPC
local function CleanupPlayerNPC(ply)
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
    ply:SetNWBool("GSoulsInMenu", true)
    ply:SetNoDraw(true)
    ply:SetNotSolid(true)
    ply:Lock() -- Lock them so they can't move or trigger things
    ply:KillSilent()
    ply:Spectate(OBS_MODE_ROAMING)

    -- Delay slightly to ensure client is ready
    timer.Simple(1, function()
        if IsValid(ply) then
            NetworkPlayerStats(ply)
            net.Start("gsouls_open_menu")
                net.WriteBool(hasCharacter)
                if hasCharacter then
                    net.WriteString(classID)
                    net.WriteInt(ply:GetNWInt("GSoulsLevel"), 32)
                    net.WriteInt(ply:GetNWInt("GSoulsXP"), 32)
                    net.WriteInt(ply:GetNWInt("GSoulsSouls"), 32)
                    net.WriteInt(ply:GetNWInt("GSoulsEstus"), 32)
                    -- Send current attributes
                    for _, attr in ipairs(GSouls.Attributes) do
                        local val = ply:GetNWInt("GSoulsAttr_" .. attr, -1)
                        if val == -1 then
                            local classData = GSouls:GetClass(classID)
                            local default = (classData and classData.Stats and classData.Stats[attr]) or 10
                            val = tonumber(ply:GetPData("GSoulsAttr_" .. attr, default))
                        end
                        net.WriteInt(val, 32)
                    end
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
        ply:SetPData("GSoulsEstus", classData.StartingFlasks)
        
        -- Set Initial Stats
        if classData.Stats then
            for _, attr in ipairs(GSouls.Attributes) do
                local val = classData.Stats[attr] or 10
                ply:SetPData("GSoulsAttr_" .. attr, val)
            end
        end

        NetworkPlayerStats(ply)

        ply:UnLock()
        ply:SetNoDraw(false)
        
        -- Allow spawning now
        ply._GSoulsInMenu = false
        ply:SetNWBool("GSoulsInMenu", false)
        ply._GSoulsLoadingCharacter = true
        
        -- Cleanup existing NPC if any
        CleanupPlayerNPC(ply)

        -- Reset spawn flags to ensure animation triggers
        ply._GSoulsSpawning = false
        ply._GSoulsDeathTime = nil

        ply:Spawn()
        ply:ChatPrint("You have spawned as a " .. classData.Name)
        ply._GSoulsLoadingCharacter = nil
    end
end)

net.Receive("gsouls_load_game", function(len, ply)
    local classID = ply:GetPData("GSoulsClass")
    if classID then
        local classData = GSouls:GetClass(classID)
        if classData then
            ply:SetNWString("GSoulsClass", classID)
            NetworkPlayerStats(ply)

            ply:UnLock()
            ply:SetNoDraw(false)
            
            -- Allow spawning now
            ply._GSoulsInMenu = false
            ply:SetNWBool("GSoulsInMenu", false)
            ply._GSoulsLoadingCharacter = true
            
            -- Cleanup existing NPC if any
            CleanupPlayerNPC(ply)

            -- Reset spawn flags to ensure animation triggers
            ply._GSoulsSpawning = false
            ply._GSoulsDeathTime = nil

            ply:Spawn()
            ply:ChatPrint("Welcome back, " .. classData.Name)
            ply._GSoulsLoadingCharacter = nil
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
    
    -- Clear Attributes
    for _, attr in ipairs(GSouls.Attributes) do
        ply:RemovePData("GSoulsAttr_" .. attr)
    end
    
    -- Clear Kill Stats
    ply:RemovePData("GSoulsKillsNPC")
    ply:RemovePData("GSoulsKillsLesser")
    ply:RemovePData("GSoulsKillsGreater")
    ply:RemovePData("GSoulsKillsMiniBoss")
    ply:RemovePData("GSoulsKillsBoss")
    ply:RemovePData("GSoulsKillsPlayer")
    
    -- Clear Death Stats
    ply:RemovePData("GSoulsDeathsNPC")
    ply:RemovePData("GSoulsDeathsLesser")
    ply:RemovePData("GSoulsDeathsGreater")
    ply:RemovePData("GSoulsDeathsMiniBoss")
    ply:RemovePData("GSoulsDeathsBoss")
    ply:RemovePData("GSoulsDeathsPlayer")
    
    ply:RemovePData("GSoulsSoulsLost")
    
    -- Reset networked vars
    ply:SetNWString("GSoulsClass", "")
    ply:SetNWBool("GSoulsInMenu", true)
    NetworkPlayerStats(ply)
    
    -- Notify client to refresh menu
    net.Start("gsouls_open_menu")
        net.WriteBool(false) -- hasCharacter = false
    net.Send(ply)
end)

net.Receive("gsouls_request_menu", function(len, ply)
    local classID = ply:GetPData("GSoulsClass")
    local hasCharacter = classID != nil
    
    NetworkPlayerStats(ply)
    net.Start("gsouls_open_menu")
        net.WriteBool(hasCharacter)
                if hasCharacter then
                    net.WriteString(classID)
                    net.WriteInt(ply:GetNWInt("GSoulsLevel"), 32)
                    net.WriteInt(ply:GetNWInt("GSoulsXP"), 32)
                    net.WriteInt(ply:GetNWInt("GSoulsSouls"), 32)
                    net.WriteInt(ply:GetNWInt("GSoulsEstus"), 32)
                    -- Send current attributes
                    for _, attr in ipairs(GSouls.Attributes) do
                        local val = ply:GetNWInt("GSoulsAttr_" .. attr, -1)
                        if val == -1 then
                            local classData = GSouls:GetClass(classID)
                            local default = (classData and classData.Stats and classData.Stats[attr]) or 10
                            val = tonumber(ply:GetPData("GSoulsAttr_" .. attr, default))
                        end
                        net.WriteInt(val, 32)
                    end
                end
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

    -- Play respawn sound audible to all
    ply:EmitSound("ginkleheim/eldenring/main/spawn.wav.mp3", 75, 100, 1)
    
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
            CleanupPlayerNPC(ply)

            local npc = ents.Create(classData.NPCClass)
            if IsValid(npc) then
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
                            -- We avoid SetParent as it causes rotation feedback loops (walking in circles)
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
                                s:PlaySequenceAndWait("spawn")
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
                    if IsValid(s.GSoulsOwner) and s.GSoulsOwner:Alive() and not s.GSoulsOwner._GSoulsSpawning and not s._GSoulsSpawning then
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
            ply._GSoulsSpawning = false
        end
    end
end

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
        
        if entType == GSOULS_TYPE_BOSS then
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

function GM:EntityTakeDamage(target, dmginfo)
    -- Prevent damage to player while they are spawning/possessing
    if target:IsPlayer() and target._GSoulsSpawning then
        dmginfo:SetDamage(0)
        return true
    end

    -- Combat Status Tracking
    local attacker = dmginfo:GetAttacker()
    local victim = target
    
    local function SetInCombat(ply)
        if not IsValid(ply) or not ply:IsPlayer() then return end
        ply:SetNWBool("GSoulsInCombat", true)
        local timerID = "GSoulsCombat_" .. ply:SteamID64()
        timer.Create(timerID, 10, 1, function()
            if IsValid(ply) then
                ply:SetNWBool("GSoulsInCombat", false)
            end
        end)
    end

    -- If player is attacker
    if IsValid(attacker) then
        if attacker:IsPlayer() then
            SetInCombat(attacker)
        elseif attacker.GSoulsOwner and IsValid(attacker.GSoulsOwner) then
            SetInCombat(attacker.GSoulsOwner)
        end
    end

    -- If player is victim
    if IsValid(victim) then
        if victim:IsPlayer() then
            SetInCombat(victim)
        elseif victim.GSoulsOwner and IsValid(victim.GSoulsOwner) then
            SetInCombat(victim.GSoulsOwner)
        end
    end
end

-- Cleanup on disconnect
hook.Add("PlayerDisconnected", "GSouls_CleanupNPC", function(ply)
    CleanupPlayerNPC(ply)
end)
