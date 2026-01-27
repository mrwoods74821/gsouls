-- XP Counter UI
GSouls = GSouls or {}

surface.CreateFont("SoulsXP", {
    font = "Adobe Garamond Pro",
    size = ScreenScale(14),
    weight = 500,
    antialias = true,
})

surface.CreateFont("SoulsXPGain", {
    font = "Adobe Garamond Pro",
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

-- Initialize totalXP if we already have character data
if GSouls and GSouls.CharacterData and GSouls.CharacterData.xp then
    totalXP = GSouls.CharacterData.xp
    displayedXP = totalXP
end

-- Fallback check for networked XP
timer.Simple(2, function()
    if IsValid(LocalPlayer()) and totalXP == 0 then
        local nwXP = LocalPlayer():GetNWInt("GSoulsXP", 0)
        if nwXP != 0 then
            totalXP = nwXP
            displayedXP = totalXP
        end
    end
end)

-- Animation Settings
local GAIN_HOLD_TIME = 0.8
local GAIN_MOVE_TIME = 0.4

net.Receive("gsouls_gain_xp", function()
    local gain = net.ReadInt(32)
    local total = net.ReadInt(32)
    
    xpGain = gain -- Don't accumulate if it's a loss, or handle differently
    totalXP = total
    
    -- Attempt using surface.PlaySound for maximum reliability in UI
    if gain > 0 then
        surface.PlaySound("ginkleheim/eldenring/main/inventory_exit.wav.mp3")
    else
        -- Maybe a different sound for loss?
        surface.PlaySound("gsouls/gsouls-death.wav") 
    end
    
    lastGainTime = CurTime()
    
    if not isAnimatingGain or (CurTime() - gainAnimStartTime) < GAIN_HOLD_TIME then
        gainAnimStartTime = CurTime()
        isAnimatingGain = true
    end

    -- Sync back to GSouls global table
    if GSouls and GSouls.CharacterData then
        GSouls.CharacterData.xp = total
    end
end)

hook.Add("HUDPaint", "GSouls_XPCounter", function()
    local ply = LocalPlayer()
    if not IsValid(ply) then return end

    -- Keep visible even if dead if we are animating gain or recently gained XP
    local isDead = not ply:Alive()
    local curTime = CurTime()
    local elapsedSinceGain = curTime - lastGainTime
    local isCountingDown = math.abs(displayedXP - totalXP) > 0.1
    
    if isDead and not isAnimatingGain and not isCountingDown and elapsedSinceGain > 5 then return end
    if ply:GetNWString("GSoulsClass", "") == "" then return end

    -- Sync from server networked variable
    local serverXP = ply:GetNWInt("GSoulsXP", -1)
    if serverXP != -1 and serverXP != totalXP and not isAnimatingGain then
        -- If XP decreased (level up or death loss), we let the net message handle it
        -- We only force sync if it's been a while since the last gain/loss message
        if serverXP < totalXP then
            if (curTime - lastGainTime) > 2 then
                totalXP = serverXP
                displayedXP = serverXP
            end
        else
            -- For increases, sync if not already animating
            totalXP = serverXP
            if displayedXP == 0 then displayedXP = totalXP end
        end
    end
    
    local isMenuOpen = IsValid(GSouls.BonfirePanel) or IsValid(GSouls.LevelUpPanel)
    local targetMenuAlpha = isMenuOpen and 255 or 0
    menuAlpha = math.Approach(menuAlpha, targetMenuAlpha, RealFrameTime() * 800)

    local elapsedSinceGain = curTime - lastGainTime
    local fadeTime = 1
    local fadeOutDelay = 1
    
    local gAlpha = 0
    if elapsedSinceGain < fadeOutDelay then
        gAlpha = 255
    elseif elapsedSinceGain < (fadeOutDelay + fadeTime) then
        gAlpha = 255 * (1 - (elapsedSinceGain - fadeOutDelay) / fadeTime)
    end
    
    -- If XP is currently counting down or animating, keep the UI visible
    local alpha = math.max(menuAlpha, gAlpha, (isCountingDown or isAnimatingGain) and 255 or 0)
    
    -- Keep visible even if dead
    if isDead and alpha < 255 and (isAnimatingGain or isCountingDown or elapsedSinceGain < 5) then
        alpha = 255
    end

    if alpha <= 0 then 
        if not isDead or elapsedSinceGain > 5 then
            xpGain = 0
            displayedXP = totalXP
            isAnimatingGain = false
            return 
        end
    end

    -- Update lastGainTime while counting to delay fade until finished
    if isCountingDown or isAnimatingGain then
        lastGainTime = curTime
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
    if isAnimatingGain and xpGain != 0 then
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
            local prefix = xpGain > 0 and "+" or ""
            local col = xpGain > 0 and Color(255, 255, 255, gainAlpha) or Color(255, 50, 50, gainAlpha)
            local gainText = prefix .. string.Comma(xpGain)
            draw.SimpleText(gainText, "SoulsXPGain", x + boxW - 12 * scale, gainY, col, TEXT_ALIGN_RIGHT, TEXT_ALIGN_BOTTOM)
        end
    else
        if displayedXP != totalXP then
            local diff = totalXP - displayedXP
            displayedXP = math.Approach(displayedXP, totalXP, math.max(1, math.abs(diff) * RealFrameTime() * 10))
        end
    end
end)
