-- XP Counter UI
GSouls = GSouls or {}

surface.CreateFont("SoulsXP", {
    font = "OptimusPrinceps",
    size = ScreenScale(14),
    weight = 500,
    antialias = true,
})

surface.CreateFont("SoulsXPGain", {
    font = "OptimusPrinceps",
    size = ScreenScale(10),
    weight = 500,
    antialias = true,
})

local totalXP = 0
local displayedXP = 0
local xpGain = 0
local lastGainTime = 0
local gainAnimStartTime = 0
local isAnimatingGain = false
local menuAlpha = 0

-- Animation Settings
local GAIN_HOLD_TIME = 0.8
local GAIN_MOVE_TIME = 0.4

net.Receive("gsouls_gain_xp", function()
    local gain = net.ReadInt(32)
    local total = net.ReadInt(32)
    
    xpGain = xpGain + gain
    totalXP = total
    
    -- Attempt using surface.PlaySound for maximum reliability in UI
    surface.PlaySound("ginkleheim/eldenring/main/inventory_exit.wav.mp3")
    
    lastGainTime = CurTime()
    
    if not isAnimatingGain or (CurTime() - gainAnimStartTime) < GAIN_HOLD_TIME then
        gainAnimStartTime = CurTime()
        isAnimatingGain = true
    end
end)

hook.Add("HUDPaint", "GSouls_XPCounter", function()
    if not LocalPlayer():Alive() then return end
    if LocalPlayer():GetNWString("GSoulsClass", "") == "" then return end

    -- Sync from server networked variable
    local serverXP = LocalPlayer():GetNWInt("GSoulsXP", -1)
    if serverXP != -1 and serverXP != totalXP then
        -- If XP decreased (level up), start countdown immediately
        if serverXP < totalXP then
            totalXP = serverXP
            isAnimatingGain = false -- Stop gain animation to prioritize countdown
        elseif not isAnimatingGain then
            totalXP = serverXP
            if displayedXP == 0 then displayedXP = totalXP end
        end
    end
    
    local curTime = CurTime()
    local isMenuOpen = IsValid(GSouls.BonfirePanel) or IsValid(GSouls.LevelUpPanel)
    local targetMenuAlpha = isMenuOpen and 255 or 0
    menuAlpha = math.Approach(menuAlpha, targetMenuAlpha, RealFrameTime() * 800)

    local elapsedSinceGain = curTime - lastGainTime
    local fadeTime = 1
    local fadeOutDelay = 8
    
    local gAlpha = 0
    if elapsedSinceGain < fadeOutDelay then
        gAlpha = 255
    elseif elapsedSinceGain < (fadeOutDelay + fadeTime) then
        gAlpha = 255 * (1 - (elapsedSinceGain - fadeOutDelay) / fadeTime)
    end
    
    -- If XP is currently counting down, keep the UI visible
    local isCountingDown = displayedXP > totalXP
    local alpha = math.max(menuAlpha, gAlpha, isCountingDown and 255 or 0)
    if alpha <= 0 then 
        xpGain = 0
        displayedXP = totalXP
        isAnimatingGain = false
        return 
    end

    local scrW, scrH = ScrW(), ScrH()
    local scale = scrH / 1080
    
    -- XP Box Settings (Right side, middle)
    local padding = 40 * scale
    local boxW = 150 * scale -- Decreased from 165
    local boxH = 52 * scale -- Slightly increased
    local x = scrW - boxW - padding
    local y = (scrH - boxH) / 2
    
    -- Draw Frame
    surface.SetDrawColor(0, 0, 0, 180 * (alpha / 255))
    surface.DrawRect(x, y, boxW, boxH)
    
    surface.SetDrawColor(50, 50, 50, 200 * (alpha / 255))
    surface.DrawOutlinedRect(x, y, boxW, boxH, 1)
    
    -- Corner highlights
    local cornerSize = 10 * scale
    local cornerAlpha = 150 * (alpha / 255)
    surface.SetDrawColor(100, 100, 100, cornerAlpha)
    surface.DrawRect(x, y, cornerSize, 1)
    surface.DrawRect(x, y, 1, cornerSize)
    surface.DrawRect(x + boxW - cornerSize, y, cornerSize, 1)
    surface.DrawRect(x + boxW - 1, y, 1, cornerSize)
    surface.DrawRect(x, y + boxH - 1, cornerSize, 1)
    surface.DrawRect(x, y + boxH - cornerSize, 1, cornerSize)
    surface.DrawRect(x + boxW - cornerSize, y + boxH - 1, cornerSize, 1)
    surface.DrawRect(x + boxW - 1, y + boxH - cornerSize, 1, cornerSize)

    -- XP Text (White, formatted with XP)
    local xpText = "XP " .. string.Comma(math.floor(displayedXP))
    draw.SimpleText(xpText, "SoulsXP", x + boxW - 12 * scale, y + boxH / 2 + 1, Color(255, 255, 255, alpha), TEXT_ALIGN_RIGHT, TEXT_ALIGN_CENTER)
    
    -- Gain Animation
    if isAnimatingGain and xpGain > 0 then
        local animDt = curTime - gainAnimStartTime
        local gainAlpha = alpha
        local gainY = y - 5 * scale
        
        if animDt < GAIN_HOLD_TIME then
            -- Hold
        elseif animDt < (GAIN_HOLD_TIME + GAIN_MOVE_TIME) then
            local t = (animDt - GAIN_HOLD_TIME) / GAIN_MOVE_TIME
            local smoothT = t * t * (3 - 2 * t)
            gainY = Lerp(smoothT, y - 5 * scale, y + boxH / 2)
            gainAlpha = alpha * (1 - smoothT)
            
            if t > 0.5 then
                local diff = totalXP - displayedXP
                displayedXP = math.Approach(displayedXP, totalXP, math.max(1, math.abs(diff) * RealFrameTime() * 8))
            end
        else
            local diff = totalXP - displayedXP
            displayedXP = math.Approach(displayedXP, totalXP, math.max(1, math.abs(diff) * RealFrameTime() * 10))
            if displayedXP == totalXP then
                xpGain = 0
                isAnimatingGain = false
            end
            gainAlpha = 0
        end
        
        if gainAlpha > 0 then
            local gainText = "+" .. string.Comma(xpGain)
            draw.SimpleText(gainText, "SoulsXPGain", x + boxW - 12 * scale, gainY, Color(255, 255, 255, gainAlpha), TEXT_ALIGN_RIGHT, TEXT_ALIGN_BOTTOM)
        end
    else
        if displayedXP != totalXP then
            local diff = totalXP - displayedXP
            displayedXP = math.Approach(displayedXP, totalXP, math.max(1, math.abs(diff) * RealFrameTime() * 10))
        end
    end
end)
