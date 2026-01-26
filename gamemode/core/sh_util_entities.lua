GSouls = GSouls or {}

-- Boss Detection Logic
function GSouls:IsBoss(ent)
    if not IsValid(ent) then return false end
    if ent.IsBoss or ent.IsDrGBaseBoss or ent.IsDrGBoss then return true end
    
    -- Heuristic: If health is very high and it's a nextbot, it might be a boss
    if ent:IsNextBot() and ent:GetMaxHealth() >= 2000 then return true end
    
    -- Check for boss-related categories
    local category = ent.Category or ""
    if string.find(string.lower(category), "boss") then return true end
    
    return false
end

-- Utility function to get entity type
function GSouls:GetEntityType(ent)
    if not IsValid(ent) then return nil end
    
    -- Check if it's a player
    if ent:IsPlayer() then return GSOULS_TYPE_PLAYER end
    
    -- Check if it's a possessed NPC (controlled by a player)
    if ent.GSoulsOwner and IsValid(ent.GSoulsOwner) then
        return GSOULS_TYPE_PLAYER
    end
    
    -- Check class name in database
    local class = ent:GetClass()
    if GSouls.NPCDB and GSouls.NPCDB[class] then
        return GSouls.NPCDB[class]
    end
    
    -- Fallback to existing boss detection logic
    if self:IsBoss(ent) then
        return GSOULS_TYPE_BOSS
    end
    
    -- Default to Lesser Enemy if it's an NPC or NextBot but not in DB
    if ent:IsNPC() or ent:IsNextBot() then
        return GSOULS_TYPE_LESSER
    end
    
    return nil
end
