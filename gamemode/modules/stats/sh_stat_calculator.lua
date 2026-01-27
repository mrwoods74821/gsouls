-- Centralized Stat Calculation and Soft Caps

-- NPC-specific Stat Multipliers/Bases
GSouls.NPCStats = {
    ["drg_roach_ds1_plr_havel"] = { HPMult = 1.2, DefMult = 1.5, StaminaMult = 0.8, EquipLoadMult = 2.0 },
    ["drg_roach_ds1_plr_giantdad"] = { HPMult = 1.15, StaminaMult = 1.2, EquipLoadMult = 1.5 },
    ["drg_roach_ds1_plr_tarkus"] = { HPMult = 1.1, DefMult = 1.3, EquipLoadMult = 1.4 },
    ["drg_roach_ds1_plr_quelana"] = { HPMult = 0.8, MagicDefMult = 1.5, StaminaMult = 1.1 },
    ["drg_roach_ds1_plr_kirk"] = { BleedResistMult = 2.0, StaminaMult = 1.1 },
    ["drg_roach_ds1_plr_solaire"] = { FaithDefMult = 1.5, HPMult = 1.05 },
    ["drg_roach_ds1_plr_siegmeyer"] = { HPMult = 1.3, DefMult = 1.2, StaminaMult = 0.9 },
    ["drg_roach_ds1_plr_lautrec"] = { DexMult = 1.2, StaminaMult = 1.3 },
    ["drg_roach_ds1_plr_crystalgeneral"] = { MagicDefMult = 1.4, DefMult = 1.2 },
    ["drg_roach_ds1_plr_leeroy"] = { FaithDefMult = 1.3, DefMult = 1.1 },
    ["drg_roach_ds1_plr_vk_inarius"] = { HPMult = 1.1, StaminaMult = 1.1, DefMult = 1.1 }
}

-- Centralized Stat Calculation
function GSouls:GetDerivedStats(attrs, npcClass)
    attrs = attrs or {}
    local vit = attrs.Vitality or 10
    local endur = attrs.Endurance or 10
    local str = attrs.Strength or 10
    local dex = attrs.Dexterity or 10
    local res = attrs.Resistance or 10
    local att = attrs.Attunement or 10
    local int = attrs.Intelligence or 10
    local faith = attrs.Faith or 10

    local mods = self.NPCStats[npcClass] or {}
    local stats = {}

    -- 1. Health (Vitality) with DS1-style Soft Caps
    local hp = 100
    for i = 1, vit do
        if i <= 30 then hp = hp + 20
        elseif i <= 50 then hp = hp + 15
        else hp = hp + 5 end
    end
    stats.HP = math.floor(hp * (mods.HPMult or 1))

    -- 2. Stamina (Endurance) with Hard Cap at 40
    local stamina = 50
    for i = 1, endur do
        if i <= 40 then stamina = stamina + 2
        else stamina = stamina + 0.1 end
    end
    stats.Stamina = math.floor(stamina * (mods.StaminaMult or 1))
    
    -- Expose Stamina to player/UI
    if CLIENT and attrs == nil then -- Only if called for LocalPlayer without custom attrs
        LocalPlayer():SetNW2Float("GSouls_Stamina", stats.Stamina)
    end

    -- 3. Equip Load
    stats.EquipLoad = math.floor((40 + (endur * 1.5)) * (mods.EquipLoadMult or 1))
    
    -- 4. Attack Power (Basic Scaling)
    stats.RWeapon1 = math.floor(50 + (str * 2) + (dex * 1.5))
    stats.LWeapon1 = math.floor(20 + (str * 1.2))
    
    -- 5. Defenses (DS1 Level-Based Scaling)
    -- In Dark Souls, every level increases all defenses.
    local totalLevel = vit + endur + str + dex + res + att + int + faith
    local baseDef = 40 + (totalLevel * 0.6)
    
    -- Physical: Scaled by Strength and Resistance
    stats.PhysicalDef = math.floor((baseDef + (str * 1.0) + (res * 2.0)) * (mods.DefMult or 1))
    
    -- Magic: Scaled by Intelligence
    stats.MagicDef = math.floor((baseDef + (int * 2.6)) * (mods.MagicDefMult or 1))
    
    -- Flame: Scaled by Resistance
    stats.FlameDef = math.floor((baseDef + (res * 2.7)) * (mods.FlameDefMult or 1))
    
    -- Lightning: Scaled by Faith
    stats.LightningDef = math.floor((baseDef + (faith * 2.7)) * (mods.LightningDefMult or 1))
    
    -- 6. Resistances
    -- Poison: Resistance
    stats.PoisonResist = math.floor((100 + (res * 3.0)) * (mods.PoisonResistMult or 1))
    
    -- Bleed: Endurance
    stats.BleedResist = math.floor((100 + (endur * 3.0)) * (mods.BleedResistMult or 1))
    
    -- Curse: Resistance and Intelligence
    stats.CurseResist = math.floor(100 + (res * 1.0) + (int * 0.2))
    
    -- 7. Attunement Slots (DS1 Breakpoints)
    local attSlots = 0
    if att >= 50 then attSlots = 10
    elseif att >= 41 then attSlots = 9
    elseif att >= 34 then attSlots = 8
    elseif att >= 28 then attSlots = 7
    elseif att >= 23 then attSlots = 6
    elseif att >= 19 then attSlots = 5
    elseif att >= 16 then attSlots = 4
    elseif att >= 14 then attSlots = 3
    elseif att >= 12 then attSlots = 2
    elseif att >= 10 then attSlots = 1
    end
    stats.AttunementSlots = attSlots
    
    return stats
end

-- Leveling Logic
function GSouls:GetRequiredXP(level)
    if level < 1 then level = 1 end
    -- Cost doubles every level
    return 500 * (2 ^ (level - 1))
end

-- XP Reward Values
GSouls.XPRewards = {
    Lesser = { min = 20, max = 100 },
    Greater = { min = 250, max = 750 },
    MiniBoss = { min = 1500, max = 3000 },
    Boss = { min = 10000, max = 25000 },
    Lord = { min = 50000, max = 100000 },
    Player = 500, -- Base reward + victim level multiplier
    Bonfire = 50,
    RetrieveSouls = 50
}

-- Helper to get stats directly from a player
function GSouls:GetPlayerStats(ply)
    if not IsValid(ply) then return self:GetDerivedStats() end
    
    local classID = ply:GetNWString("GSoulsClass", "")
    local classData = self:GetClass(classID)
    
    local attrs = {}
    for _, attr in ipairs(self.Attributes) do
        local default = (classData and classData.Stats and classData.Stats[attr]) or 10
        attrs[attr] = ply:GetNWInt("GSoulsAttr_" .. attr, default)
    end
    
    local npcClass = ply:GetNWString("GSoulsClassNPC", "")
    if npcClass == "" and classData then
        npcClass = classData.NPCClass
    end
    
    return self:GetDerivedStats(attrs, npcClass)
end
