-- Stat synchronization and level loss logic

function NetworkPlayerStats(ply)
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

            -- Sync HUD-specific NW2 variables for gsouls-content compatibility
            ply.GSoulsNPC:SetNW2Float("GSouls_MaxHP", stats.HP)
            ply.GSoulsNPC:SetNW2Float("GSouls_MaxStamina", stats.Stamina)
        end
        
        -- Also sync to player entity for UI that reads from player
        ply:SetNW2Float("GSouls_MaxHP", stats.HP)
        ply:SetNW2Float("GSouls_MaxStamina", stats.Stamina)
    end

    -- Network Kill Stats
    ply:SetNWInt("GSoulsKillsNPC", tonumber(ply:GetPData("GSoulsKillsNPC", 0)))
    ply:SetNWInt("GSoulsKillsLesser", tonumber(ply:GetPData("GSoulsKillsLesser", 0)))
    ply:SetNWInt("GSoulsKillsGreater", tonumber(ply:GetPData("GSoulsKillsGreater", 0)))
    ply:SetNWInt("GSoulsKillsMiniBoss", tonumber(ply:GetPData("GSoulsKillsMiniBoss", 0)))
    ply:SetNWInt("GSoulsKillsBoss", tonumber(ply:GetPData("GSoulsKillsBoss", 0)))
    ply:SetNWInt("GSoulsKillsLord", tonumber(ply:GetPData("GSoulsKillsLord", 0)))
    ply:SetNWInt("GSoulsKillsPlayer", tonumber(ply:GetPData("GSoulsKillsPlayer", 0)))
    
    -- Network Death Stats
    ply:SetNWInt("GSoulsDeathsNPC", tonumber(ply:GetPData("GSoulsDeathsNPC", 0)))
    ply:SetNWInt("GSoulsDeathsLesser", tonumber(ply:GetPData("GSoulsDeathsLesser", 0)))
    ply:SetNWInt("GSoulsDeathsGreater", tonumber(ply:GetPData("GSoulsDeathsGreater", 0)))
    ply:SetNWInt("GSoulsDeathsMiniBoss", tonumber(ply:GetPData("GSoulsDeathsMiniBoss", 0)))
    ply:SetNWInt("GSoulsDeathsBoss", tonumber(ply:GetPData("GSoulsDeathsBoss", 0)))
    ply:SetNWInt("GSoulsDeathsLord", tonumber(ply:GetPData("GSoulsDeathsLord", 0)))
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
