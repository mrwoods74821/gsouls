-- Button Prompts UI System
GSouls = GSouls or {}

surface.CreateFont("SoulsPrompt", {
    font = "Adobe Garamond Pro",
    size = ScreenScale(16),
    weight = 500,
    antialias = true,
})

surface.CreateFont("SoulsPromptKey", {
    font = "Adobe Garamond Pro",
    size = ScreenScale(13),
    weight = 800,
    antialias = true,
})

local currentPrompt = nil
local promptAlpha = 0
local lastTargetEnt = nil

local function GetInteractText(ent)
    if not IsValid(ent) then return nil end
    
    local class = ent:GetClass()
    if class == "gsouls_bonfire" then
        if not ent:GetIsLit() then
            return "Light bonfire"
        else
            return "Rest at bonfire"
        end
    elseif class == "gsouls_lost_souls" then
        return "Retrieve souls"
    end
    
    return nil
end

hook.Add("HUDPaint", "GSouls_InteractionPrompts", function()
    local ply = LocalPlayer()
    if not IsValid(ply) or not ply:Alive() or ply:GetNWBool("GSoulsInMenu", false) or ply:GetNWBool("GSoulsResting", false) then 
        promptAlpha = math.Approach(promptAlpha, 0, RealFrameTime() * 1000)
        return 
    end

    -- Get interaction position (NPC or Player)
    local pos = ply:GetPos()
    if IsValid(ply:GetNW2Entity("DrGBasePossessing")) then
        pos = ply:GetNW2Entity("DrGBasePossessing"):GetPos()
    end

    -- Find nearest interactable
    local targetEnt = nil
    local minDist = 85 * 85 -- Slightly increased range for comfort

    -- Check Bonfires
    for _, ent in ipairs(ents.FindByClass("gsouls_bonfire")) do
        local dist = ent:GetPos():DistToSqr(pos)
        if dist < minDist then
            minDist = dist
            targetEnt = ent
        end
    end

    -- Check Lost Souls
    if not IsValid(targetEnt) then
        for _, ent in ipairs(ents.FindByClass("gsouls_lost_souls")) do
            if ent:GetSoulOwner() == ply then
                local dist = ent:GetPos():DistToSqr(pos)
                if dist < minDist then
                    minDist = dist
                    targetEnt = ent
                end
            end
        end
    end

    local targetText = GetInteractText(targetEnt)
    
    if targetText then
        currentPrompt = targetText
        promptAlpha = math.Approach(promptAlpha, 255, RealFrameTime() * 800)
        lastTargetEnt = targetEnt
    else
        promptAlpha = math.Approach(promptAlpha, 0, RealFrameTime() * 1000)
    end

    if promptAlpha <= 0 then return end

    local scrW, scrH = ScrW(), ScrH()
    local scale = scrH / 1080
    
    -- UI Settings
    local barW = 800 * scale -- Wider bar like reference
    local barH = 65 * scale
    local x = scrW / 2 - barW / 2
    local y = scrH * 0.72

    local alpha = promptAlpha / 255

    -- 1. Main Background (Dark Gradient Style)
    -- Center bar
    surface.SetDrawColor(0, 0, 0, 225 * alpha) -- Less transparent
    surface.DrawRect(x, y, barW, barH)
    
    -- "Frayed" edges (Fade out sides)
    for i = 1, 40 do
        local sideAlpha = (225 * (1 - i/40)) * alpha
        surface.SetDrawColor(0, 0, 0, sideAlpha)
        surface.DrawRect(x - i, y, 1, barH)
        surface.DrawRect(x + barW + i - 1, y, 1, barH)
    end

    -- 2. Style Borders (matching soulscounter.lua)
    surface.SetDrawColor(60, 60, 60, 240 * alpha)
    surface.DrawOutlinedRect(x, y, barW, barH, 1)

    -- Corner highlights
    local cornerSize = 12 * scale
    surface.SetDrawColor(120, 120, 120, 230 * alpha)
    -- Top Left
    surface.DrawRect(x, y, cornerSize, 1)
    surface.DrawRect(x, y, 1, cornerSize)
    -- Top Right
    surface.DrawRect(x + barW - cornerSize, y, cornerSize, 1)
    surface.DrawRect(x + barW - 1, y, 1, cornerSize)
    -- Bottom Left
    surface.DrawRect(x, y + barH - 1, cornerSize, 1)
    surface.DrawRect(x, y + barH - cornerSize, 1, cornerSize)
    -- Bottom Right
    surface.DrawRect(x + barW - cornerSize, y + barH - 1, cornerSize, 1)
    surface.DrawRect(x + barW - 1, y + barH - cornerSize, 1, cornerSize)

    -- 3. Parallel Warm Lines (Reference Image Detail)
    local lineY1 = y + 18 * scale
    local lineY2 = y + barH - 18 * scale
    surface.SetDrawColor(80, 65, 50, 50 * alpha)
    surface.DrawRect(x + 50 * scale, lineY1, barW - 100 * scale, 2) -- Thicker lines
    surface.DrawRect(x + 50 * scale, lineY2, barW - 100 * scale, 2)

    -- 4. Content Layout
    local displayPrompt = ":  " .. currentPrompt
    surface.SetFont("SoulsPrompt")
    local textW, textH = surface.GetTextSize(displayPrompt)
    
    local circleSize = 40 * scale
    local spacing = 2 * scale -- Very close to the F circle
    local totalContentW = circleSize + spacing + textW
    local contentX = scrW / 2 - totalContentW / 2
    local centerY = y + barH / 2

    -- Draw Key Circle
    local circleX = contentX + circleSize / 2
    
    -- Inner Circle (Dark Gray)
    draw.NoTexture()
    surface.SetDrawColor(35, 35, 35, 255 * alpha)
    draw.RoundedBox(circleSize / 2, contentX, centerY - circleSize / 2, circleSize, circleSize, surface.GetDrawColor())
    
    -- Key Letter
    draw.SimpleText("F", "SoulsPromptKey", circleX, centerY + 3 * scale, Color(150, 255, 100, 255 * alpha), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)

    -- Action Text (With colon)
    draw.SimpleText(displayPrompt, "SoulsPrompt", contentX + circleSize + spacing, centerY, Color(210, 210, 210, 255 * alpha), TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
end)
