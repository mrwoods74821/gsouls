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
    end
})
