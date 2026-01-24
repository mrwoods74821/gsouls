-- Player-specific server logic

util.AddNetworkString("gsouls_open_menu")
util.AddNetworkString("gsouls_select_class")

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
        ply:Spawn()
        ply:ChatPrint("You have spawned as a " .. classData.Name)
    end
end)

function GM:PlayerSpawn(ply)
    self.BaseClass.PlayerSpawn(self, ply)
    
    local classID = ply:GetNWString("GSoulsClass", "")
    if classID == "" then
        classID = ply:GetPData("GSoulsClass", "")
        if classID != "" then
            ply:SetNWString("GSoulsClass", classID)
        end
    end
    local classData = GSouls:GetClass(classID)
    
    if classData then
        ply:SetModel(classData.Model or "models/player/kleiner.mdl")
        
        -- Default stats if missing
        local vitality = (classData.Stats and classData.Stats.Vitality) or 10
        ply:SetHealth(vitality * 10)
        ply:SetMaxHealth(vitality * 10)
    else
        -- Initial spawn (before class selection)
        ply:SetModel("models/player/kleiner.mdl")
        ply:SetNoDraw(true)
        ply:Lock()
    end
end
