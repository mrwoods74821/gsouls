GSouls:RegisterCommand("/help", {
    Description = "Display the list of available commands.",
    callback = function(ply, args)
        GSouls:SendSystemMessage(ply, "Available Commands:")
        for name, data in pairs(GSouls.Commands) do
            GSouls:SendSystemMessage(ply, " - " .. name .. ": " .. (data.Description or "No description available."))
        end
    end
})
