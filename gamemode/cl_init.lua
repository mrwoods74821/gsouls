include("shared.lua")

-- The loader (via shared.lua) handles the module UI includes.

function GM:Initialize()
    -- Client-side initialization
end

net.Receive("gsouls_open_menu", function()
    local hasCharacter = net.ReadBool()
    if GSouls and GSouls.OpenMainMenu then
        GSouls:OpenMainMenu(hasCharacter)
    end
end)
