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

-- Function to get class data
function GSouls:GetClass(id)
    return self.Classes[id]
end

-- Function to get all available classes
function GSouls:GetAllClasses()
    -- Sort them so they always appear in the same order
    local sorted = {}
    for id, data in pairs(self.Classes) do
        table.insert(sorted, data)
    end
    table.sort(sorted, function(a, b) return a.Name < b.Name end)
    return sorted
end
