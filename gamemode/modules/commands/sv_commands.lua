GSouls = GSouls or {}
GSouls.Commands = GSouls.Commands or {}

-- Register a new command
function GSouls:RegisterCommand(name, data)
    name = name:lower()
    if name:sub(1,1) ~= "/" then
        name = "/" .. name
    end
    
    GSouls.Commands[name] = data
    -- print("[GSouls] Registered command: " .. name)
end

-- Execute a command
function GSouls:ExecuteCommand(ply, text)
    local args = string.Explode(" ", text)
    local cmdName = args[1]:lower()
    table.remove(args, 1)
    
    local cmd = GSouls.Commands[cmdName]
    if cmd and cmd.callback then
        cmd.callback(ply, args)
        return true
    end
    
    return false
end

-- Load all command files
GSouls:RegisterCommand("/unstuck", {
    Description = "Move your character if stuck in the world.",
    callback = function(ply, args)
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
                    GSouls:SendSystemMessage(ply, "Attempting to unstuck...", "command")
                    foundPos = true
                    break
                end
            end
            
            if not foundPos then
                -- Fallback: move up slightly
                ent:SetPos(pos + Vector(0, 0, 50))
                GSouls:SendSystemMessage(ply, "Attempting to unstuck (fallback)...", "command")
            end
        end
    end
})

GSouls:RegisterCommand("/respawn", {
    Description = "Reset your character to the map spawn.",
    callback = function(ply, args)
        if IsValid(ply) then
            GSouls:CleanupPlayerNPC(ply)
            GSouls:SendSystemMessage(ply, "Respawning...", "command")
            ply:Spawn()
        end
    end
})

GSouls:RegisterCommand("/help", {
    Description = "Display available commands.",
    callback = function(ply, args)
        GSouls:SendSystemMessage(ply, "--- GSouls Commands ---", "command")
        for name, data in pairs(GSouls.Commands) do
            GSouls:SendSystemMessage(ply, name .. ": " .. (data.Description or "No description"), "command")
        end
    end
})
