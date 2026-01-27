-- Souls Counter UI
GSouls = GSouls or {}
local soulMat = Material("gsouls/gsouls-soul.png", "mips smooth")

surface.CreateFont("SoulsSouls", {
    font = "Adobe Garamond Pro",
    size = ScreenScale(14),
    weight = 500,
    antialias = true,
})

surface.CreateFont("SoulsSoulsGain", {
    font = "Adobe Garamond Pro",
    size = ScreenScale(10),
    weight = 500,
    antialias = true,
})

local totalSouls = 0
local displayedSouls = 0
local soulsGain = 0
local lastGainTime = 0
local gainAnimStartTime = 0
local isAnimatingGain = false
local isAnimatingLoss = false
local menuAlpha = 0

-- Animation Settings
local GAIN_HOLD_TIME = 0.8
local GAIN_MOVE_TIME = 0.4
local LOSS_COUNTDOWN_TIME = 2.0

-- Initialize totalSouls if we already have character data
if GSouls and GSouls.CharacterData and GSouls.CharacterData.souls then
    totalSouls = GSouls.CharacterData.souls
    displayedSouls = totalSouls
end

-- Fallback check for networked souls
timer.Simple(2, function()
    if IsValid(LocalPlayer()) and totalSouls == 0 then
        local nwSouls = LocalPlayer():GetNWInt("GSoulsSouls", 0)
        if nwSouls != 0 then
            totalSouls = nwSouls
            displayedSouls = totalSouls
        end
    end
end)

net.Receive("gsouls_gain_souls", function()
    local gain = net.ReadInt(32)
    local total = net.ReadInt(32)
    
    soulsGain = soulsGain + gain
    totalSouls = total
    lastGainTime = CurTime()
    
    -- Reset animation timer if we are still holding or just starting
    if not isAnimatingGain or (CurTime() - gainAnimStartTime) < GAIN_HOLD_TIME then
        gainAnimStartTime = CurTime()
        isAnimatingGain = true
    end
    
    -- Sync back to GSouls global table
    if GSouls and GSouls.CharacterData then
        GSouls.CharacterData.souls = total
    end
end)

net.Receive("gsouls_loss_souls", function()
    local total = net.ReadInt(32) -- Should be 0
    totalSouls = total
    lastGainTime = CurTime()
    isAnimatingLoss = true
    
    if GSouls and GSouls.CharacterData then
        GSouls.CharacterData.souls = total
    end
end)

hook.Add("HUDPaint", "GSouls_SoulsCounter", function()
    local curTime = CurTime()
    local isCountingDown = math.abs(displayedSouls - totalSouls) > 0.1
    
    -- Allow drawing while dead for the countdown effect
    if not LocalPlayer():Alive() and not isAnimatingLoss and not isCountingDown and not isAnimatingGain then return end
    if LocalPlayer():GetNWString("GSoulsClass", "") == "" then return end
    
    -- Update from CharacterData if it changed elsewhere
    if GSouls and GSouls.CharacterData and GSouls.CharacterData.souls and totalSouls == 0 and GSouls.CharacterData.souls != 0 then
        totalSouls = GSouls.CharacterData.souls
        displayedSouls = totalSouls
    end
    
    -- Sync from server networked variable (source of truth)
    local serverSouls = LocalPlayer():GetNWInt("GSoulsSouls", -1)
    if serverSouls != -1 and serverSouls != totalSouls and not isAnimatingGain and not isAnimatingLoss then
        totalSouls = serverSouls
        -- If we were at 0, just snap to the value
        if displayedSouls == 0 then displayedSouls = totalSouls end
    end

    local curTime = CurTime()
    
    local isMenuOpen = IsValid(GSouls.BonfirePanel) or IsValid(GSouls.LevelUpPanel)
    local targetMenuAlpha = isMenuOpen and 255 or 0
    menuAlpha = math.Approach(menuAlpha, targetMenuAlpha, RealFrameTime() * 800) -- Smooth fade in/out

    -- Loss Animation
    if isAnimatingLoss then
        if displayedSouls > 0 then
            local step = math.max(1, displayedSouls * RealFrameTime() * (1 / LOSS_COUNTDOWN_TIME) * 5)
            displayedSouls = math.Approach(displayedSouls, 0, step)
            lastGainTime = curTime -- Keep HUD visible
        else
            isAnimatingLoss = false
        end
    end

    local elapsedSinceGain = curTime - lastGainTime
    local fadeTime = 1
    local fadeOutDelay = 1
    
    -- HUD Fade Logic (Max of gain fade and menu fade)
    local gainAlpha = 0
    if elapsedSinceGain < fadeOutDelay then
        gainAlpha = 255
    elseif elapsedSinceGain < (fadeOutDelay + fadeTime) then
        gainAlpha = 255 * (1 - (elapsedSinceGain - fadeOutDelay) / fadeTime)
    end
    
    -- Keep visible while counting or loss animation
    local alpha = math.max(menuAlpha, gainAlpha, (isCountingDown or isAnimatingGain or isAnimatingLoss) and 255 or 0)
    
    -- Keep visible even if dead if loss is animating
    if not LocalPlayer():Alive() and (isAnimatingLoss or isCountingDown) then
        alpha = 255
    end
    
    if alpha <= 0 then 
        soulsGain = 0
        displayedSouls = totalSouls
        isAnimatingGain = false
        return 
    end

    -- Update lastGainTime while counting to delay fade until finished
    if isCountingDown or isAnimatingGain or isAnimatingLoss then
        lastGainTime = curTime
    end

    local scrW, scrH = ScrW(), ScrH()
    local scale = scrH / 1080
    
    -- Frame Settings
    local padding = 40 * scale
    local boxW = 220 * scale
    local boxH = 45 * scale
    local x = scrW - boxW - padding
    local y = scrH - boxH - padding
    
    -- Draw Frame (Styled after menu)
    surface.SetDrawColor(0, 0, 0, 180 * (alpha / 255))
    surface.DrawRect(x, y, boxW, boxH)
    
    surface.SetDrawColor(50, 50, 50, 200 * (alpha / 255))
    surface.DrawOutlinedRect(x, y, boxW, boxH, 1)
    
    -- Corner highlights (Styled after menu)
    local cornerSize = 10 * scale
    local cornerAlpha = 150 * (alpha / 255)
    surface.SetDrawColor(100, 100, 100, cornerAlpha)
    -- Top Left
    surface.DrawRect(x, y, cornerSize, 1)
    surface.DrawRect(x, y, 1, cornerSize)
    -- Top Right
    surface.DrawRect(x + boxW - cornerSize, y, cornerSize, 1)
    surface.DrawRect(x + boxW - 1, y, 1, cornerSize)
    -- Bottom Left
    surface.DrawRect(x, y + boxH - 1, cornerSize, 1)
    surface.DrawRect(x, y + boxH - cornerSize, 1, cornerSize)
    -- Bottom Right
    surface.DrawRect(x + boxW - cornerSize, y + boxH - 1, cornerSize, 1)
    surface.DrawRect(x + boxW - 1, y + boxH - cornerSize, 1, cornerSize)

    -- Soul Icon (Left aligned in box)
    local iconSize = 32 * scale
    surface.SetMaterial(soulMat)
    surface.SetDrawColor(255, 255, 255, alpha)
    surface.DrawTexturedRect(x + 10 * scale, y + (boxH - iconSize) / 2, iconSize, iconSize)
    
    -- Total Souls Text (Right aligned in box)
    local soulText = string.Comma(math.floor(displayedSouls))
    draw.SimpleText(soulText, "SoulsSouls", x + boxW - 12 * scale, y + boxH / 2, Color(220, 220, 220, alpha), TEXT_ALIGN_RIGHT, TEXT_ALIGN_CENTER)
    
    -- Gain Animation (+100 moving into total)
    if isAnimatingGain and soulsGain > 0 then
        local animDt = curTime - gainAnimStartTime
        local gainAlpha = alpha
        local gainY = y - 5 * scale
        
        -- Phase 1: Hold above
        if animDt < GAIN_HOLD_TIME then
            -- Stay put
        -- Phase 2: Move down into total
        elseif animDt < (GAIN_HOLD_TIME + GAIN_MOVE_TIME) then
            local t = (animDt - GAIN_HOLD_TIME) / GAIN_MOVE_TIME
            -- Smooth step for movement
            local smoothT = t * t * (3 - 2 * t)
            gainY = Lerp(smoothT, y - 5 * scale, y + boxH / 2)
            gainAlpha = alpha * (1 - smoothT)
            
            -- Once we've moved significantly, start counting up the total
            if t > 0.5 then
                local diff = totalSouls - displayedSouls
                local step = math.max(1, diff * RealFrameTime() * 8)
                displayedSouls = math.Approach(displayedSouls, totalSouls, step)
            end
        else
            -- Animation complete, just count up the rest
            local diff = totalSouls - displayedSouls
            displayedSouls = math.Approach(displayedSouls, totalSouls, math.max(1, diff * RealFrameTime() * 10))
            
            -- If we've reached the total, reset animation state
            if displayedSouls >= totalSouls then
                soulsGain = 0
                isAnimatingGain = false
            end
            gainAlpha = 0
        end
        
        if gainAlpha > 0 then
            local gainText = "+" .. string.Comma(soulsGain)
            draw.SimpleText(gainText, "SoulsSoulsGain", x + boxW - 12 * scale, gainY, Color(255, 180, 20, gainAlpha), TEXT_ALIGN_RIGHT, TEXT_ALIGN_BOTTOM)
        end
    else
        -- Fallback if not animating gain but displayed count is behind (e.g. rapid multiple gains)
        if displayedSouls < totalSouls then
            local diff = totalSouls - displayedSouls
            displayedSouls = math.Approach(displayedSouls, totalSouls, math.max(1, diff * RealFrameTime() * 10))
        end
    end
end)
