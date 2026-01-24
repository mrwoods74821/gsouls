GM.Name = "GSouls"
GM.Author = "Elijah"
GM.Email = ""
GM.Website = ""

DeriveGamemode("sandbox")

-- Global GSouls Table
GSouls = GSouls or {}

-- Load the core loader
if SERVER then AddCSLuaFile("sh_loader.lua") end
include("sh_loader.lua")

function GM:Initialize()
    -- Common initialization
end
