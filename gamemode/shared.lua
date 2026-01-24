GM.Name = "GSouls"
GM.Author = "dayflare"

DeriveGamemode("sandbox")

-- Global GSouls Table
GSouls = GSouls or {}
GSouls.Version = "0.1.1"

-- Load the core loader
if SERVER then AddCSLuaFile("sh_loader.lua") end
include("sh_loader.lua")

function GM:Initialize()
end
