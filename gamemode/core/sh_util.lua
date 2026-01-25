GSouls = GSouls or {}

-- Global Character Attributes
GSouls.Attributes = {
    "Vitality",
    "Attunement",
    "Endurance",
    "Strength",
    "Dexterity",
    "Resistance",
    "Intelligence",
    "Faith"
}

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
    Player = 500, -- Base reward + victim level multiplier
    Bonfire = 50,
    RetrieveSouls = 500
}

-- Helper for text wrapping (pixel-based)
function GSouls:WrapText(text, font, maxWidth)
    surface.SetFont(font)
    local words = string.Explode(" ", text)
    local lines = {}
    local currentLine = ""

    for _, word in ipairs(words) do
        local testLine = currentLine == "" and word or currentLine .. " " .. word
        local w, _ = surface.GetTextSize(testLine)

        if w > maxWidth then
            if currentLine ~= "" then
                table.insert(lines, currentLine)
            end
            currentLine = word
        else
            currentLine = testLine
        end
    end

    if currentLine ~= "" then
        table.insert(lines, currentLine)
    end

    return table.concat(lines, "\n")
end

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

-- String wrapping by character count (legacy/backup)
function string.wrap(text, limit)
    limit = limit or 72
    local lines = {}
    local line = ""
    for word in text:gmatch("%S+") do
        if #line + #word + 1 > limit then
            table.insert(lines, line)
            line = word
        else
            if #line > 0 then
                line = line .. " " .. word
            else
                line = word
            end
        end
    end
    table.insert(lines, line)
    return table.concat(lines, "\n")
end
