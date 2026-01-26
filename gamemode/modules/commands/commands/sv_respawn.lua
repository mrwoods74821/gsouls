GSouls:RegisterCommand("/respawn", {
    Description = "Reset your character to the map spawn.",
    callback = function(ply, args)
        if IsValid(ply) then
            GSouls:SendSystemMessage(ply, "Respawning...")
            ply:Spawn()
        end
    end
})
