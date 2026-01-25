-- Server-side chat routing for GSouls

util.AddNetworkString("gsouls_chat_message")
util.AddNetworkString("gsouls_chat_send")

local function GetGuild(ply)
    -- Placeholder for guild system
    return ply:GetPData("GSoulsGuild", "")
end

function GSouls:SendSystemMessage(ply, text)
    net.Start("gsouls_chat_message")
        net.WriteEntity(NULL)
        net.WriteString(text)
        net.WriteString("system")
    if ply then net.Send(ply) else net.Broadcast() end
end

net.Receive("gsouls_chat_send", function(len, ply)
    local text = net.ReadString()
    local channel = net.ReadString()
    
    if not IsValid(ply) or text == "" then return end
    
    -- Handle commands
    if text:sub(1,1) == "/" then
        local args = string.Explode(" ", text)
        local cmd = args[1]:lower()
        
        if cmd == "/unstuck" then
            local ent = ply.GSoulsNPC or ply
            if IsValid(ent) then
                local pos = ent:GetPos()
                local searchRange = 50
                local foundPos = false
                
                -- Simple unstuck: try to find a clear spot nearby
                for i = 1, 8 do
                    local ang = Angle(0, i * 45, 0)
                    local testPos = pos + ang:Forward() * searchRange + Vector(0, 0, 10)
                    
                    local tr = util.TraceHull({
                        start = testPos + Vector(0, 0, 50),
                        endpos = testPos,
                        mins = Vector(-16, -16, 0),
                        maxs = Vector(16, 16, 72),
                        filter = ent
                    })
                    
                    if not tr.Hit then
                        ent:SetPos(testPos)
                        GSouls:SendSystemMessage(ply, "Attempting to unstuck...")
                        foundPos = true
                        break
                    end
                end
                
                if not foundPos then
                    -- Fallback: move up slightly
                    ent:SetPos(pos + Vector(0, 0, 50))
                    GSouls:SendSystemMessage(ply, "Attempting to unstuck (fallback)...")
                end
            end
            return
        end

        if cmd == "/help" then
            GSouls:SendSystemMessage(ply, "Available Commands:")
            GSouls:SendSystemMessage(ply, " - /unstuck: Move your character if stuck in the world.")
            GSouls:SendSystemMessage(ply, " - /respawn: Reset your character to the map spawn.")
            GSouls:SendSystemMessage(ply, " - /help: Display this list of commands.")
            return
        end

        if cmd == "/respawn" then
            if IsValid(ply) then
                GSouls:SendSystemMessage(ply, "Respawning...")
                ply:Spawn()
            end
            return
        end
        return
    end

    -- Broadcast based on channel
    if channel == "local" then
        local targets = GetPlayersInRange(ply:GetPos(), 500)
        net.Start("gsouls_chat_message")
            net.WriteEntity(ply)
            net.WriteString(text)
            net.WriteString("local")
        net.Send(targets)
    elseif channel == "guild" then
        local guild = GetGuild(ply)
        if guild == "" then
            ply:ChatPrint("You are not in a guild!")
            return
        end
        local targets = {}
        for _, v in ipairs(player.GetAll()) do
            if GetGuild(v) == guild then table.insert(targets, v) end
        end
        net.Start("gsouls_chat_message")
            net.WriteEntity(ply)
            net.WriteString(text)
            net.WriteString("guild")
        net.Send(targets)
    else -- Global
        net.Start("gsouls_chat_message")
            net.WriteEntity(ply)
            net.WriteString(text)
            net.WriteString("global")
        net.Broadcast()
    end
end)

hook.Add("PlayerCanSeePlayersChat", "GSouls_ChatRouting", function(text, bTeam, pListener, pSpeaker)
    if not IsValid(pSpeaker) or not IsValid(pListener) then return end

    -- Local Chat
    if text:sub(1, 7) == "/local " then
        local dist = pListener:GetPos():DistToSqr(pSpeaker:GetPos())
        return dist < (500 * 500) -- 500 units
    end

    -- Guild Chat
    if text:sub(1, 7) == "/guild " then
        local guild = GetGuild(pSpeaker)
        if guild == "" then return false end
        return guild == GetGuild(pListener)
    end

    -- Default Global Chat
    return true
end)

-- Help command or others can be added here
hook.Add("PlayerSay", "GSouls_ChatCommands", function(ply, text, bTeam)
    local lowText = text:lower()

    if lowText == "/help" then
        -- We could send a specialized message
        return ""
    end

    -- Routing logic for prefix-based channels
    if text:sub(1, 7) == "/local " then
        local actualText = text:sub(8)
        net.Start("gsouls_chat_message")
            net.WriteEntity(ply)
            net.WriteString(actualText)
            net.WriteString("local")
        net.Send(GetPlayersInRange(ply:GetPos(), 500))
        return ""
    end

    if text:sub(1, 7) == "/guild " then
        local guild = GetGuild(ply)
        if guild == "" then
            ply:ChatPrint("You are not in a guild!")
            return ""
        end
        local actualText = text:sub(8)
        net.Start("gsouls_chat_message")
            net.WriteEntity(ply)
            net.WriteString(actualText)
            net.WriteString("guild")
        -- Send to all guild members
        local targets = {}
        for _, v in ipairs(player.GetAll()) do
            if GetGuild(v) == guild then table.insert(targets, v) end
        end
        net.Send(targets)
        return ""
    end

    -- Normal chat: Send to all via net message so it shows up in custom chatbox
    net.Start("gsouls_chat_message")
        net.WriteEntity(ply)
        net.WriteString(text)
        net.WriteString("global")
    net.Broadcast()

    -- Return empty string to suppress default GMod chat message
    return ""
end)

function GetPlayersInRange(pos, range)
    local targets = {}
    local rSqr = range * range
    for _, v in ipairs(player.GetAll()) do
        if v:GetPos():DistToSqr(pos) <= rSqr then
            table.insert(targets, v)
        end
    end
    return targets
end
