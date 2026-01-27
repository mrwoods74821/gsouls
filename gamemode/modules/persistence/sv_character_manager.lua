-- Character creation, loading, and deletion logic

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

    -- Sync Guild Data
    if GSouls and GSouls.SyncGuildData then
        GSouls:SyncGuildData(ply)
    end

    -- Delay slightly to ensure client is ready
    timer.Simple(1, function()
        if IsValid(ply) then
            if GSouls and GSouls.Attributes then
                NetworkPlayerStats(ply)
            end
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
        
        -- Cleanup existing NPC if any (handled in sv_player.lua for now)
        if isfunction(CleanupPlayerNPC) then
            CleanupPlayerNPC(ply)
        end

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
            
            -- Cleanup existing NPC if any (handled in sv_player.lua for now)
            if isfunction(CleanupPlayerNPC) then
                CleanupPlayerNPC(ply)
            end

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
