-- Entity Registration for GSouls

local function RegisterEntity(name, path)
    if SERVER then AddCSLuaFile(path) end
    
    ENT = {}
    include(path)
    scripted_ents.Register(ENT, name)
    ENT = nil
end

-- Core Entities
RegisterEntity("gsouls_lost_souls", "entities/gsouls_lost_souls/shared.lua")
RegisterEntity("gsouls_bonfire", "entities/gsouls_bonfire/shared.lua")
