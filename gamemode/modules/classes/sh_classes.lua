GSouls = GSouls or {}
GSouls.Classes = GSouls.Classes or {}

local function RegisterClass(id, data)
    data.ID = id
    GSouls.Classes[id] = data
end

-- Starting Class: Knight
RegisterClass("knight", {
    Name = "Knight",
    Description = "A heavily armored knight with high defense and vitality. Excellent for beginners who prefer stability.",
    Stats = {
        Vitality = 14,
        Attunement = 10,
        Endurance = 10,
        Strength = 11,
        Dexterity = 11,
        Resistance = 10,
        Intelligence = 9,
        Faith = 11
    },
    StartingFlasks = 1,
    Price = 0,
    Model = "models/roach/ds1/valorknight3.mdl",
    NPCClass = "drg_roach_ds1_plr_valorknight3"
})

-- Starting Class: Warrior
RegisterClass("warrior", {
    Name = "Warrior",
    Description = "A fearless warrior specialized in physical combat. High strength and dexterity allow for versatile weapon use.",
    Stats = {
        Vitality = 11,
        Attunement = 8,
        Endurance = 12,
        Strength = 13,
        Dexterity = 13,
        Resistance = 11,
        Intelligence = 9,
        Faith = 9
    },
    StartingFlasks = 1,
    Price = 0,
    Model = "models/roach/ds1/valorknight2.mdl",
    NPCClass = "drg_roach_ds1_plr_valorknight2"
})

-- Starting Class: Oscar
RegisterClass("oscar", {
    Name = "Oscar",
    Description = "The knight of Astora who freed you from the Undead Asylum. A balanced warrior with a noble heart.",
    Stats = {
        Vitality = 12,
        Attunement = 10,
        Endurance = 11,
        Strength = 12,
        Dexterity = 10,
        Resistance = 10,
        Intelligence = 10,
        Faith = 12
    },
    StartingFlasks = 1,
    Price = 0,
    Model = "models/roach/ds1/oscar.mdl",
    NPCClass = "drg_roach_ds1_plr_oscar"
})

-- Advanced Class: Havel the Rock
RegisterClass("havel", {
    Name = "Havel the Rock",
    Description = "An apostle of Allfather Lloyd and old battlefield compatriot of Lord Gwyn. Possesses immense vitality and physical defense.",
    Stats = {
        Vitality = 25,
        Attunement = 8,
        Endurance = 20,
        Strength = 40,
        Dexterity = 10,
        Resistance = 15,
        Intelligence = 8,
        Faith = 10
    },
    StartingFlasks = 2,
    Price = 10000,
    Model = "models/roach/ds1/havel.mdl",
    NPCClass = "drg_roach_ds1_plr_havel"
})

-- Advanced Class: Giant Dad
RegisterClass("giantdad", {
    Name = "Giant Dad",
    Description = "The legend never dies. Focused on endurance and vitality, optimized for maximum efficiency.",
    Stats = {
        Vitality = 20,
        Attunement = 12,
        Endurance = 40,
        Strength = 16,
        Dexterity = 10,
        Resistance = 10,
        Intelligence = 10,
        Faith = 10
    },
    StartingFlasks = 2,
    Price = 15000,
    Model = "models/roach/ds1/giantdad.mdl",
    NPCClass = "drg_roach_ds1_plr_giantdad"
})

-- Advanced Class: Solaire of Astora
RegisterClass("solaire", {
    Name = "Solaire of Astora",
    Description = "A cheerful knight and a Warrior of Sunlight. Balanced stats with a focus on faith and cooperation.",
    Stats = {
        Vitality = 14,
        Attunement = 12,
        Endurance = 12,
        Strength = 12,
        Dexterity = 12,
        Resistance = 10,
        Intelligence = 10,
        Faith = 18
    },
    StartingFlasks = 1,
    Price = 5000,
    Model = "models/roach/ds1/solaire.mdl",
    NPCClass = "drg_roach_ds1_plr_solaire"
})

-- Advanced Class: Quelana
RegisterClass("quelana", {
    Name = "Quelana of Izalith",
    Description = "Mother of Pyromancy. Low physical stats but immense potential for fire-based magic.",
    Stats = {
        Vitality = 8,
        Attunement = 18,
        Endurance = 8,
        Strength = 8,
        Dexterity = 10,
        Resistance = 10,
        Intelligence = 20,
        Faith = 10
    },
    StartingFlasks = 1,
    Price = 8000,
    Model = "models/roach/ds1/quelana.mdl",
    NPCClass = "drg_roach_ds1_plr_quelana"
})

-- NPC-specific Stat Multipliers/Bases
GSouls.NPCStats = {
    ["drg_roach_ds1_plr_havel"] = { HPMult = 1.2, DefMult = 1.5, StaminaMult = 0.8, EquipLoadMult = 2.0 },
    ["drg_roach_ds1_plr_giantdad"] = { HPMult = 1.15, StaminaMult = 1.2, EquipLoadMult = 1.5 },
    ["drg_roach_ds1_plr_tarkus"] = { HPMult = 1.1, DefMult = 1.3, EquipLoadMult = 1.4 },
    ["drg_roach_ds1_plr_quelana"] = { HPMult = 0.8, MagicDefMult = 1.5, StaminaMult = 1.1 },
    ["drg_roach_ds1_plr_kirk"] = { BleedResistMult = 2.0, StaminaMult = 1.1 },
    ["drg_roach_ds1_plr_solaire"] = { FaithDefMult = 1.5, HPMult = 1.05 },
    ["drg_roach_ds1_plr_siegmeyer"] = { HPMult = 1.3, DefMult = 1.2, StaminaMult = 0.9 },
    ["drg_roach_ds1_plr_lautrec"] = { DexMult = 1.2, StaminaMult = 1.3 }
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

    stats.HP = math.floor(vit * 40 * (mods.HPMult or 1))
    stats.Stamina = math.floor((80 + (endur * 2)) * (mods.StaminaMult or 1))
    stats.EquipLoad = math.floor((40 + (endur * 1.5)) * (mods.EquipLoadMult or 1))
    stats.RWeapon1 = math.floor(50 + (str * 2) + (dex * 1.5))
    stats.LWeapon1 = math.floor(20 + (str * 1.2))
    
    local baseDef = 100 + (res * 3)
    stats.PhysicalDef = math.floor(baseDef * (mods.DefMult or 1))
    stats.MagicDef = math.floor((100 + (res * 2) + (int * 0.5)) * (mods.MagicDefMult or 1))
    stats.FlameDef = math.floor((100 + (res * 2) + (faith * 0.5)) * (mods.FlameDefMult or 1))
    stats.LightningDef = math.floor((100 + (res * 2) + (faith * 0.5)) * (mods.LightningDefMult or 1))
    
    stats.PoisonResist = math.floor((100 + (res * 5)) * (mods.PoisonResistMult or 1))
    stats.BleedResist = math.floor((100 + (res * 5)) * (mods.BleedResistMult or 1))
    stats.CurseResist = math.floor(100 + (res * 2))
    stats.AttunementSlots = math.floor(att / 10)
    
    return stats
end

-- Helper to get stats directly from a player
function GSouls:GetPlayerStats(ply)
    if not IsValid(ply) then return self:GetDerivedStats() end
    
    local attrs = {}
    for _, attr in ipairs(self.Attributes) do
        attrs[attr] = ply:GetNWInt("GSoulsAttr_" .. attr, 10)
    end
    
    local npcClass = ply:GetNWString("GSoulsClassNPC", "")
    if npcClass == "" then
        local classID = ply:GetNWString("GSoulsClass", "")
        local classData = self:GetClass(classID)
        if classData then npcClass = classData.NPCClass end
    end
    
    return self:GetDerivedStats(attrs, npcClass)
end

-- Function to get class data
function GSouls:GetClass(id)
    return self.Classes[id]
end

-- Function to get all available classes
function GSouls:GetAllClasses()
    local sorted = {}
    for id, data in pairs(self.Classes) do
        table.insert(sorted, data)
    end
    table.sort(sorted, function(a, b) return a.Name < b.Name end)
    return sorted
end
