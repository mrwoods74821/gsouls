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
        Vitality = 8,
        Attunement = 6,
        Endurance = 6,
        Strength = 7,
        Dexterity = 7,
        Resistance = 6,
        Intelligence = 5,
        Faith = 7
    },
    StartingFlasks = 2,
    Price = 0,
    Model = "models/roach/ds1/valorknight3.mdl",
    NPCClass = "drg_roach_ds1_plr_valorknight3"
})

-- Starting Class: Warrior
RegisterClass("warrior", {
    Name = "Warrior",
    Description = "A fearless warrior specialized in physical combat. High strength and dexterity allow for versatile weapon use.",
    Stats = {
        Vitality = 7,
        Attunement = 5,
        Endurance = 7,
        Strength = 8,
        Dexterity = 8,
        Resistance = 7,
        Intelligence = 5,
        Faith = 5
    },
    StartingFlasks = 2,
    Price = 0,
    Model = "models/roach/ds1/valorknight2.mdl",
    NPCClass = "drg_roach_ds1_plr_valorknight2"
})

-- Starting Class: Oscar
RegisterClass("oscar", {
    Name = "Oscar",
    Description = "The knight of Astora who freed you from the Undead Asylum. A balanced warrior with a noble heart.",
    Stats = {
        Vitality = 7,
        Attunement = 6,
        Endurance = 7,
        Strength = 7,
        Dexterity = 6,
        Resistance = 6,
        Intelligence = 6,
        Faith = 7
    },
    StartingFlasks = 2,
    Price = 0,
    Model = "models/roach/ds1/oscar.mdl",
    NPCClass = "drg_roach_ds1_plr_oscar"
})

-- Advanced Class: Black Iron Tarkus
RegisterClass("tarkus", {
    Name = "Black Iron Tarkus",
    Description = "A knight known for his incredible strength and heavy black iron armor. He is a master of heavy weaponry.",
    Stats = {
        Vitality = 12,
        Attunement = 5,
        Endurance = 10,
        Strength = 20,
        Dexterity = 8,
        Resistance = 12,
        Intelligence = 5,
        Faith = 5
    },
    StartingFlasks = 2,
    Price = 12000,
    Model = "models/roach/ds1/tarkus.mdl",
    NPCClass = "drg_roach_ds1_plr_tarkus"
})

-- Advanced Class: Paladin Leeroy
RegisterClass("leeroy", {
    Name = "Paladin Leeroy",
    Description = "The first undead of the Way of White. He wields Grant and Sanctus with righteous fury.",
    Stats = {
        Vitality = 10,
        Attunement = 8,
        Endurance = 9,
        Strength = 18,
        Dexterity = 6,
        Resistance = 8,
        Intelligence = 5,
        Faith = 20
    },
    StartingFlasks = 2,
    Price = 11000,
    Model = "models/roach/ds1/leeroy.mdl",
    NPCClass = "drg_roach_ds1_plr_leeroy"
})

-- Advanced Class: Siegmeyer of Catarina
RegisterClass("siegmeyer", {
    Name = "Siegmeyer of Catarina",
    Description = "The Onion Knight. His plump armor is designed for deflecting blows, and his spirit is unbreakable.",
    Stats = {
        Vitality = 14,
        Attunement = 6,
        Endurance = 8,
        Strength = 14,
        Dexterity = 8,
        Resistance = 10,
        Intelligence = 5,
        Faith = 8
    },
    StartingFlasks = 2,
    Price = 8500,
    Model = "models/roach/ds1/siegmeyer.mdl",
    NPCClass = "drg_roach_ds1_plr_siegmeyer"
})

-- Advanced Class: Lautrec of Carim
RegisterClass("lautrec", {
    Name = "Lautrec of Carim",
    Description = "Knight of the Goddess Fina. His golden armor and twin shotels make him a deadly, agile foe.",
    Stats = {
        Vitality = 8,
        Attunement = 6,
        Endurance = 14,
        Strength = 9,
        Dexterity = 18,
        Resistance = 7,
        Intelligence = 6,
        Faith = 6
    },
    StartingFlasks = 2,
    Price = 9000,
    Model = "models/roach/ds1/lautrec.mdl",
    NPCClass = "drg_roach_ds1_plr_lautrec"
})

-- Advanced Class: Kirk, Knight of Thorns
RegisterClass("kirk", {
    Name = "Kirk, Knight of Thorns",
    Description = "A member of the Chaos Servants. His armor is covered in sharp needles, lethal for those who get too close.",
    Stats = {
        Vitality = 9,
        Attunement = 7,
        Endurance = 12,
        Strength = 10,
        Dexterity = 14,
        Resistance = 9,
        Intelligence = 6,
        Faith = 8
    },
    StartingFlasks = 2,
    Price = 7500,
    Model = "models/roach/ds1/kirk.mdl",
    NPCClass = "drg_roach_ds1_plr_kirk"
})

-- Advanced Class: Crystal General
RegisterClass("crystalgeneral", {
    Name = "Crystal General",
    Description = "A high-ranking warrior of Seath the Scaleless. His equipment is reinforced with crystalline magic.",
    Stats = {
        Vitality = 10,
        Attunement = 10,
        Endurance = 8,
        Strength = 12,
        Dexterity = 10,
        Resistance = 8,
        Intelligence = 18,
        Faith = 5
    },
    StartingFlasks = 2,
    Price = 13000,
    Model = "models/roach/ds1/crystalgeneral.mdl",
    NPCClass = "drg_roach_ds1_plr_crystalgeneral"
})

-- Advanced Class: Havel the Rock
RegisterClass("havel", {
    Name = "Havel the Rock",
    Description = "An apostle of Allfather Lloyd and old battlefield compatriot of Lord Gwyn. Possesses immense vitality and physical defense.",
    Stats = {
        Vitality = 15,
        Attunement = 5,
        Endurance = 12,
        Strength = 24,
        Dexterity = 6,
        Resistance = 9,
        Intelligence = 5,
        Faith = 6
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
        Vitality = 12,
        Attunement = 7,
        Endurance = 24,
        Strength = 10,
        Dexterity = 6,
        Resistance = 6,
        Intelligence = 6,
        Faith = 6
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
        Vitality = 8,
        Attunement = 7,
        Endurance = 7,
        Strength = 7,
        Dexterity = 7,
        Resistance = 6,
        Intelligence = 6,
        Faith = 11
    },
    StartingFlasks = 2,
    Price = 5000,
    Model = "models/roach/ds1/solaire.mdl",
    NPCClass = "drg_roach_ds1_plr_solaire"
})

-- Advanced Class: Quelana
RegisterClass("quelana", {
    Name = "Quelana of Izalith",
    Description = "Mother of Pyromancy. Low physical stats but immense potential for fire-based magic.",
    Stats = {
        Vitality = 5,
        Attunement = 11,
        Endurance = 5,
        Strength = 5,
        Dexterity = 6,
        Resistance = 6,
        Intelligence = 12,
        Faith = 6
    },
    StartingFlasks = 2,
    Price = 8000,
    Model = "models/roach/ds1/quelana.mdl",
    NPCClass = "drg_roach_ds1_plr_quelana"
})

-- Custom Hero: Inarius
RegisterClass("inarius", {
    Name = "Inarius",
    Description = "A specialized warrior with exceptional stats across the board. A true paragon of the battlefield.",
    Stats = {
        Vitality = 12,
        Attunement = 10,
        Endurance = 12,
        Strength = 14,
        Dexterity = 14,
        Resistance = 10,
        Intelligence = 10,
        Faith = 12
    },
    StartingFlasks = 2,
    Price = 25000,
    Model = "models/roach/ds1/vk_inarius.mdl",
    NPCClass = "drg_roach_ds1_plr_vk_inarius"
})

-- Custom Hero: Alexia
RegisterClass("alexia", {
    Name = "Alexia",
    Description = "A nimble warrior focusing on precision and high-speed strikes. Her endurance is legendary.",
    Stats = {
        Vitality = 10,
        Attunement = 8,
        Endurance = 18,
        Strength = 8,
        Dexterity = 22,
        Resistance = 8,
        Intelligence = 6,
        Faith = 6
    },
    StartingFlasks = 2,
    Price = 18000,
    Model = "models/roach/ds1/alexia.mdl",
    NPCClass = "drg_roach_ds1_plr_alexia"
})

-- Custom Hero: Ezra
RegisterClass("ezra", {
    Name = "Ezra",
    Description = "A mysterious combatant with a unique blend of physical prowess and mystical knowledge.",
    Stats = {
        Vitality = 9,
        Attunement = 12,
        Endurance = 9,
        Strength = 12,
        Dexterity = 12,
        Resistance = 9,
        Intelligence = 14,
        Faith = 14
    },
    StartingFlasks = 2,
    Price = 16000,
    Model = "models/roach/ds1/ezra.mdl",
    NPCClass = "drg_roach_ds1_plr_ezra"
})

-- Elite Class: Valor Knight
RegisterClass("valorknight", {
    Name = "Valor Knight",
    Description = "An elite warrior of the highest order, balanced for extreme efficiency in all combat scenarios.",
    Stats = {
        Vitality = 10,
        Attunement = 8,
        Endurance = 10,
        Strength = 10,
        Dexterity = 10,
        Resistance = 10,
        Intelligence = 8,
        Faith = 8
    },
    StartingFlasks = 2,
    Price = 4000,
    Model = "models/roach/ds1/valorknight.mdl",
    NPCClass = "drg_roach_ds1_plr_valorknight"
})

-- Misc Hero: Mathew
RegisterClass("mathew", {
    Name = "Mathew",
    Description = "A sturdy warrior with balanced strength and vitality.",
    Stats = {
        Vitality = 11,
        Attunement = 6,
        Endurance = 9,
        Strength = 13,
        Dexterity = 9,
        Resistance = 8,
        Intelligence = 5,
        Faith = 5
    },
    StartingFlasks = 2,
    Price = 6000,
    Model = "models/roach/ds1/mathew.mdl",
    NPCClass = "drg_roach_ds1_plr_mathew"
})

-- Misc Hero: Roach
RegisterClass("roach", {
    Name = "Roach",
    Description = "A legendary warrior with unpredictable but powerful attributes.",
    Stats = {
        Vitality = 10,
        Attunement = 10,
        Endurance = 10,
        Strength = 10,
        Dexterity = 10,
        Resistance = 10,
        Intelligence = 10,
        Faith = 10
    },
    StartingFlasks = 2,
    Price = 10000,
    Model = "models/roach/ds1/roach.mdl",
    NPCClass = "drg_roach_ds1_plr_roach"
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
