GSouls = GSouls or {}

if CLIENT then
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
