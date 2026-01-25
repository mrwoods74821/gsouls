-- Server-side chat routing for GSouls

util.AddNetworkString("gsouls_chat_message")
util.AddNetworkString("gsouls_chat_send")

local function GetGuild(ply)
    -- Placeholder for guild system
    return ply:GetPData("GSoulsGuild", "")
end

net.Receive("gsouls_chat_send", function(len, ply)
    local text = net.ReadString()
    local channel = net.ReadString()
    
    print("[GSouls] Server received chat from " .. ply:Nick() .. " on channel " .. channel .. ": " .. text) -- Debug
    
    if not IsValid(ply) or text == "" then return end
    
    -- Handle commands
    if text:sub(1,1) == "/" then
        local lowText = text:lower()
        if lowText == "/help" then
            -- Handle help
            return
        end
        -- Fallback for other commands
        ply:ConCommand("say " .. text)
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
