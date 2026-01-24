-- Player-specific server logic

util.AddNetworkString("gsouls_open_menu")
util.AddNetworkString("gsouls_select_class")

-- Helper to cleanup NPC
local function CleanupPlayerNPC(ply)
    if IsValid(ply.GSoulsNPC) then
        local npc = ply.GSoulsNPC
        ply.GSoulsNPC = nil
        if IsValid(npc) then
            npc.GSoulsOwner = nil
            if not npc:IsDead() then
                npc:Remove()
            end
        end
    end
end

function GM:PlayerInitialSpawn(ply)
    print("[GSouls] Player " .. ply:Nick() .. " has joined.")
    
    local hasCharacter = ply:GetPData("GSoulsClass") != nil
    
    -- Delay slightly to ensure client is ready
    timer.Simple(1, function()
        if IsValid(ply) then
            net.Start("gsouls_open_menu")
                net.WriteBool(hasCharacter)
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
        ply:UnLock()
        ply:SetNoDraw(false)
        
        -- Cleanup existing NPC if any
        CleanupPlayerNPC(ply)

        ply:Spawn()
        ply:ChatPrint("You have spawned as a " .. classData.Name)
    end
end)

function GM:PlayerSpawn(ply)
    self.BaseClass.PlayerSpawn(self, ply)
    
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

                -- Force possession
                timer.Simple(0, function()
                    if IsValid(npc) and IsValid(ply) then
                        npc:Possess(ply)
                    end
                end)

                -- Link death: If NPC dies, player dies
                local oldOnKilled = npc.OnKilled
                npc.OnKilled = function(s, dmg)
                    if IsValid(s.GSoulsOwner) then
                        s.GSoulsOwner:Kill()
                    end
                    if isfunction(oldOnKilled) then 
                        return oldOnKilled(s, dmg) 
                    end
                end
                
                -- Ensure NPC is removed if player dies/disconnects
                npc:CallOnRemove("GSouls_NPC_Cleanup", function(ent)
                    if IsValid(ent.GSoulsOwner) then
                        ent.GSoulsOwner.GSoulsNPC = nil
                    end
                end)
            end
        else
            ply:SetModel(classData.Model or "models/player/kleiner.mdl")
        end
    else
        -- Initial spawn (before class selection)
        ply:SetModel("models/player/kleiner.mdl")
        ply:SetNoDraw(true)
        ply:Lock()
    end
end

-- Cleanup on disconnect
hook.Add("PlayerDisconnected", "GSouls_CleanupNPC", function(ply)
    CleanupPlayerNPC(ply)
end)

-- Cleanup on death
hook.Add("DoPlayerDeath", "GSouls_DeathCleanup", function(ply)
    if IsValid(ply.GSoulsNPC) then
        if not ply.GSoulsNPC:IsDead() then
            ply.GSoulsNPC:Remove()
        end
    end
end)
