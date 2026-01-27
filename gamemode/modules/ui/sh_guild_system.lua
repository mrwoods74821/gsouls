GSouls = GSouls or {}
GSouls.Guilds = GSouls.Guilds or {}

-- Guild Data Structure (Server-side)
-- GSouls.Guilds[guildID] = {
--     name = "Guild Name",
--     icon = "path/to/icon.png",
--     levelMin = 1,
--     levelMax = 100,
--     leader = "SteamID64",
--     members = { ["SteamID64"] = "Rank", ... },
--     announcement = "Hello world",
--     notifications = { { text = "...", time = ... }, ... }
-- }

if SERVER then
    -- Load Guilds from file (simple JSON storage for now)
    local function LoadGuilds()
        local data = file.Read("gsouls_guilds.txt", "DATA")
        if data then
            GSouls.Guilds = util.JSONToTable(data) or {}
            print("[GSouls] Loaded " .. table.Count(GSouls.Guilds) .. " guilds.")
        end
    end

    local function SaveGuilds()
        file.Write("gsouls_guilds.txt", util.TableToJSON(GSouls.Guilds, true))
    end

    hook.Add("Initialize", "GSouls_LoadGuilds", LoadGuilds)
    hook.Add("ShutDown", "GSouls_SaveGuilds", SaveGuilds)

    -- Helper to get player's guild
    function GSouls:GetPlayerGuildID(ply)
        local sid = ply:SteamID64()
        for id, data in pairs(self.Guilds) do
            if data.members[sid] then return id end
        end
        return nil
    end

    -- Networking for Guilds
    util.AddNetworkString("gsouls_guild_create")
    util.AddNetworkString("gsouls_guild_invite")
    util.AddNetworkString("gsouls_guild_accept")
    util.AddNetworkString("gsouls_guild_leave")
    util.AddNetworkString("gsouls_guild_kick")
    util.AddNetworkString("gsouls_guild_promote")
    util.AddNetworkString("gsouls_guild_announcement")
    util.AddNetworkString("gsouls_guild_sync")
    util.AddNetworkString("gsouls_guild_open")

    util.AddNetworkString("gsouls_guild_disband")

    util.AddNetworkString("gsouls_guild_announcement_title")

    -- Sync guild data to player
    function GSouls:SyncGuildData(ply)
        local guildID = self:GetPlayerGuildID(ply)
        net.Start("gsouls_guild_sync")
        if guildID then
            local data = self.Guilds[guildID]
            net.WriteBool(true)
            net.WriteString(guildID)
            net.WriteString(data.name)
            net.WriteString(data.icon)
            net.WriteInt(data.levelMin or 1, 32)
            net.WriteInt(data.levelMax or 100, 32)
            net.WriteString(data.leader)
            net.WriteString(data.announcement or "")
            net.WriteString(data.announcementTitle or "ANNOUNCEMENT")
            
            -- Members count
            net.WriteInt(table.Count(data.members), 32)
            for sid, mData in pairs(data.members) do
                net.WriteString(sid)
                if istable(mData) then
                    net.WriteString(mData.rank or "Member")
                    net.WriteString(mData.name or "Offline")
                else
                    -- Backward compatibility for old simple string ranks
                    net.WriteString(isstring(mData) and mData or "Member")
                    local m = player.GetBySteamID64(sid)
                    net.WriteString(IsValid(m) and m:Nick() or "Offline")
                end
            end
        else
            net.WriteBool(false)
        end
        net.Send(ply)
    end

    net.Receive("gsouls_guild_create", function(len, ply)
        if GSouls:GetPlayerGuildID(ply) then return end

        local name = net.ReadString()
        local icon = net.ReadString()
        local levelMin = net.ReadInt(32)
        local levelMax = net.ReadInt(32)
        
        -- Validation
        local pLevel = ply:GetNWInt("GSoulsLevel", 1)
        
        -- Min Level Rules:
        -- 1. Must be between 1-100
        -- 2. Cannot go higher than your own level
        levelMin = math.Clamp(levelMin, 1, 100)
        if levelMin > pLevel then levelMin = pLevel end

        -- Max Level Rules:
        -- 1. Must be between 1-100
        -- 2. Cannot go higher than your own level
        levelMax = math.Clamp(levelMax, 1, 100)
        if levelMax > pLevel then levelMax = pLevel end
        
        -- Ensure min and max are not the same and min doesn't exceed max
        if levelMin >= levelMax then 
            if levelMax > 1 then
                levelMin = levelMax - 1
            else
                levelMax = 2
                levelMin = 1
            end
        end

        if #name < 3 or #name > 17 then return end

        local guildID = util.CRC(name .. ply:SteamID64() .. os.time())
        GSouls.Guilds[guildID] = {
            name = name,
            icon = icon,
            levelMin = levelMin,
            levelMax = levelMax,
            leader = ply:SteamID64(),
            members = { [ply:SteamID64()] = { rank = "Leader", name = ply:Nick() } },
            announcement = "Welcome to " .. name .. "!",
            announcementTitle = "ANNOUNCEMENT",
            notifications = {}
        }

        SaveGuilds()
        GSouls:SyncGuildData(ply)
        ply:ChatPrint("Guild '" .. name .. "' created successfully!")

        -- Play sound attached to player for others to hear
        ply:EmitSound("ginkleheim/eldenring/main/grace.wav.mp3", 75, 100, 1, CHAN_AUTO)
    end)

    net.Receive("gsouls_guild_announcement_title", function(len, ply)
        local guildID = GSouls:GetPlayerGuildID(ply)
        if not guildID then return end
        
        local data = GSouls.Guilds[guildID]
        if data.leader != ply:SteamID64() then return end

        local title = net.ReadString()
        if #title > 32 then title = string.sub(title, 1, 32) end
        
        data.announcementTitle = title
        SaveGuilds()

        -- Sync to online members
        for sid, _ in pairs(data.members) do
            local m = player.GetBySteamID64(sid)
            if IsValid(m) then GSouls:SyncGuildData(m) end
        end
    end)

    net.Receive("gsouls_guild_disband", function(len, ply)
        local guildID = GSouls:GetPlayerGuildID(ply)
        if not guildID then return end
        
        local data = GSouls.Guilds[guildID]
        if data.leader != ply:SteamID64() then return end

        -- Notify all members and clear their guild state
        for sid, _ in pairs(data.members) do
            local m = player.GetBySteamID64(sid)
            if IsValid(m) then
                m:ChatPrint("The guild '" .. data.name .. "' has been disbanded.")
                -- Delay slightly to ensure chat print is seen
                timer.Simple(0.1, function() if IsValid(m) then GSouls:SyncGuildData(m) end end)
            end
        end

        GSouls.Guilds[guildID] = nil
        SaveGuilds()
        GSouls:SyncGuildData(ply)
    end)

    net.Receive("gsouls_guild_announcement", function(len, ply)
        local guildID = GSouls:GetPlayerGuildID(ply)
        if not guildID then return end
        
        local data = GSouls.Guilds[guildID]
        if data.leader != ply:SteamID64() then return end

        local msg = net.ReadString()
        if #msg > 200 then msg = string.sub(msg, 1, 200) end
        
        data.announcement = msg
        SaveGuilds()

        -- Sync to all online members
        for sid, _ in pairs(data.members) do
            local m = player.GetBySteamID64(sid)
            if IsValid(m) then
                GSouls:SyncGuildData(m)
                m:ChatPrint("[Guild] New announcement: " .. msg)
            end
        end
    end)

    -- Invites logic
    GSouls.PendingInvites = GSouls.PendingInvites or {}

    net.Receive("gsouls_guild_invite", function(len, ply)
        local target = net.ReadEntity()
        if not IsValid(target) or not target:IsPlayer() then return end
        
        local guildID = GSouls:GetPlayerGuildID(ply)
        if not guildID then return end
        
        local data = GSouls.Guilds[guildID]
        if data.leader != ply:SteamID64() then return end -- Only leader for now
        
        if GSouls:GetPlayerGuildID(target) then
            ply:ChatPrint(target:Nick() .. " is already in a guild.")
            return
        end

        local tLevel = target:GetNWInt("GSoulsLevel", 1)
        if tLevel < (data.levelMin or 1) or tLevel > (data.levelMax or 100) then
            ply:ChatPrint(target:Nick() .. " does not meet the level requirements (" .. (data.levelMin or 1) .. " - " .. (data.levelMax or 100) .. ").")
            return
        end

        GSouls.PendingInvites[target:SteamID64()] = GSouls.PendingInvites[target:SteamID64()] or {}
        GSouls.PendingInvites[target:SteamID64()][guildID] = {
            guildName = data.name,
            sender = ply:Nick(),
            time = os.time()
        }

        net.Start("gsouls_guild_invite")
            net.WriteString(guildID)
            net.WriteString(data.name)
            net.WriteString(ply:Nick())
        net.Send(target)
        
        ply:ChatPrint("Invite sent to " .. target:Nick() .. ".")
    end)

    net.Receive("gsouls_guild_leave", function(len, ply)
        local guildID = GSouls:GetPlayerGuildID(ply)
        if not guildID then return end
        
        local data = GSouls.Guilds[guildID]
        local sid = ply:SteamID64()
        
        -- If leader leaves, disband the guild
        if data.leader == sid then
            -- Notify all members
            for memberSID, _ in pairs(data.members) do
                local m = player.GetBySteamID64(memberSID)
                if IsValid(m) then
                    m:ChatPrint("The guild '" .. data.name .. "' has been disbanded because the leader left.")
                    timer.Simple(0.1, function() if IsValid(m) then GSouls:SyncGuildData(m) end end)
                end
            end

            GSouls.Guilds[guildID] = nil
            SaveGuilds()
            GSouls:SyncGuildData(ply)
            return
        end

        data.members[sid] = nil
        SaveGuilds()
        
        -- Sync to player (clears their guild state)
        GSouls:SyncGuildData(ply)
        ply:ChatPrint("You have left " .. data.name .. ".")

        -- Notify remaining members
        for memberSID, _ in pairs(data.members) do
            local m = player.GetBySteamID64(memberSID)
            if IsValid(m) then
                GSouls:SyncGuildData(m)
                m:ChatPrint(ply:Nick() .. " has left the guild.")
            end
        end
    end)

    net.Receive("gsouls_guild_kick", function(len, ply)
        local guildID = GSouls:GetPlayerGuildID(ply)
        if not guildID then return end
        
        local data = GSouls.Guilds[guildID]
        if data.leader != ply:SteamID64() then return end

        local targetSID = net.ReadString()
        if targetSID == ply:SteamID64() then return end
        if not data.members[targetSID] then return end

        local targetName = data.members[targetSID].name or "Player"
        data.members[targetSID] = nil
        SaveGuilds()

        ply:ChatPrint("Kicked " .. targetName .. " from the guild.")

        -- Notify target if online
        local targetPly = player.GetBySteamID64(targetSID)
        if IsValid(targetPly) then
            GSouls:SyncGuildData(targetPly)
            targetPly:ChatPrint("You have been kicked from '" .. data.name .. "'.")
        end

        -- Sync to remaining members
        for memberSID, _ in pairs(data.members) do
            local m = player.GetBySteamID64(memberSID)
            if IsValid(m) then
                GSouls:SyncGuildData(m)
            end
        end
    end)

    net.Receive("gsouls_guild_accept", function(len, ply)
        local guildID = net.ReadString()
        local sid = ply:SteamID64()
        
        if not GSouls.PendingInvites[sid] or not GSouls.PendingInvites[sid][guildID] then return end
        if GSouls:GetPlayerGuildID(ply) then return end
        
        local data = GSouls.Guilds[guildID]
        if not data then return end

        data.members[sid] = { rank = "Member", name = ply:Nick() }
        GSouls.PendingInvites[sid][guildID] = nil
        
        SaveGuilds()
        GSouls:SyncGuildData(ply)
        
        ply:ChatPrint("You have joined " .. data.name .. "!")
        
        -- Notify leader
        local leader = player.GetBySteamID64(data.leader)
        if IsValid(leader) then
            leader:ChatPrint(ply:Nick() .. " has joined the guild.")
            GSouls:SyncGuildData(leader)
        end
    end)
end

if CLIENT then
    GSouls.MyGuild = nil
    GSouls.MyInvites = GSouls.MyInvites or {}

    net.Receive("gsouls_guild_sync", function()
        local hasGuild = net.ReadBool()
        if hasGuild then
            GSouls.MyGuild = {
                id = net.ReadString(),
                name = net.ReadString(),
                icon = net.ReadString(),
                levelMin = net.ReadInt(32),
                levelMax = net.ReadInt(32),
                leader = net.ReadString(),
                announcement = net.ReadString(),
                announcementTitle = net.ReadString(),
                members = {}
            }
            local mCount = net.ReadInt(32)
            for i = 1, mCount do
                local sid = net.ReadString()
                local rank = net.ReadString()
                local name = net.ReadString()
                GSouls.MyGuild.members[sid] = { rank = rank, name = name }
            end
        else
            GSouls.MyGuild = nil
        end

        -- Refresh UI if open
        if GSouls.GuildMenuFrame and IsValid(GSouls.GuildMenuFrame) then
            GSouls:OpenGuildMenu()
        end
    end)

    net.Receive("gsouls_guild_invite", function()
        local id = net.ReadString()
        local name = net.ReadString()
        local sender = net.ReadString()
        
        GSouls.MyInvites[id] = { name = name, sender = sender }
        chat.AddText(Color(200, 180, 150), "[Guild] You have been invited to join '" .. name .. "' by " .. sender .. ". Open F4 to accept.")
        
        if GSouls.GuildMenuFrame and IsValid(GSouls.GuildMenuFrame) then
            GSouls:OpenGuildMenu()
        end
    end)
end
