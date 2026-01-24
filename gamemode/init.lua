AddCSLuaFile("cl_init.lua")
AddCSLuaFile("shared.lua")
AddCSLuaFile("sh_loader.lua")

include("shared.lua")

-- All other files are included via sh_loader.lua (which is included in shared.lua)
