GSouls = GSouls or {}
GSouls.Subtitles = GSouls.Subtitles or {}
GSouls.Subtitles.History = GSouls.Subtitles.History or {}

-- 1. Fonts
surface.CreateFont("SoulsSubtitle", {
    font = "Adobe Garamond Pro",
    size = ScreenScale(10),
    weight = 500,
    antialias = true,
    shadow = true,
})

surface.CreateFont("SoulsOverhead", {
    font = "Adobe Garamond Pro",
    size = ScreenScale(8),
    weight = 500,
    antialias = true,
    shadow = true,
})

-- 2. Constants
local SUBTITLE_Y_POS = ScrH() * 0.85
local MAX_SUBTITLE_WIDTH = ScrW() * 0.6
local SUBTITLE_SPACING = ScreenScale(12)

-- 3. Logic
function GSouls.Subtitles:Add(ply, text, channel)
    if not IsValid(ply) then return end

    local duration = 5
    local len = string.len(text)
    if len > 100 then
        duration = 15
    elseif len > 40 then
        duration = 10
    end

    local subtitle = {
        ply = ply,
        name = ply:Nick(),
        text = text,
        startTime = CurTime(),
        endTime = CurTime() + duration,
        channel = channel
    }

    -- Overhead text for the NPC
    ply._GSoulsOverheadText = {
        text = text,
        endTime = CurTime() + duration,
        startTime = CurTime()
    }

    -- Add to history for multiple subtitles
    table.insert(self.History, subtitle)
    
    -- Limit history size
    if #self.History > 5 then
        table.remove(self.History, 1)
    end
end

net.Receive("gsouls_chat_message", function()
    local ply = net.ReadEntity()
    local text = net.ReadString()
    local channel = net.ReadString()
    
    -- Standard chatbox message
    if IsValid(ply) then
        local color = team.GetColor(ply:Team())
        GSouls.Chat:AddMessage({ color, ply:Nick(), Color(255, 255, 255), ": " .. text }, channel)
        
        -- Subtitle system for Local and Guild
        if channel == "local" or channel == "guild" then
            GSouls.Subtitles:Add(ply, text, channel)
        end
    else
        GSouls.Chat:AddMessage({ Color(150, 150, 150), text }, channel)
    end
end)

-- 4. Rendering
hook.Add("HUDPaint", "GSouls_RenderSubtitles", function()
    local curTime = CurTime()
    local fadeInTime = 0.5
    local fadeOutTime = 0.5
    
    -- Clean up expired subtitles
    for i = #GSouls.Subtitles.History, 1, -1 do
        if curTime > GSouls.Subtitles.History[i].endTime then
            table.remove(GSouls.Subtitles.History, i)
        end
    end

    local yOffset = 0
    -- Render from newest to oldest, moving upwards
    for i = #GSouls.Subtitles.History, 1, -1 do
        local sub = GSouls.Subtitles.History[i]
        local alpha = 255

        if sub.startTime and curTime < sub.startTime + fadeInTime then
            alpha = math.Clamp((curTime - sub.startTime) / fadeInTime, 0, 1) * 255
        elseif sub.endTime and curTime > sub.endTime - fadeOutTime then
            alpha = math.Clamp((sub.endTime - curTime) / fadeOutTime, 0, 1) * 255
        end

        local fullText = sub.name .. ": " .. sub.text
        local wrappedText = GSouls:WrapText(fullText, "SoulsSubtitle", MAX_SUBTITLE_WIDTH)
        
        -- Calculate height for spacing
        surface.SetFont("SoulsSubtitle")
        local _, h = surface.GetTextSize(wrappedText)
        
        draw.DrawText(wrappedText, "SoulsSubtitle", ScrW() / 2, SUBTITLE_Y_POS - yOffset, Color(255, 255, 255, alpha), TEXT_ALIGN_CENTER)
        
        yOffset = yOffset + h + SUBTITLE_SPACING
    end
end)

hook.Add("PostDrawTranslucentRenderables", "GSouls_RenderOverheadText", function()
    local players = player.GetAll()
    local client = LocalPlayer()

    for _, ply in ipairs(players) do
        local data = ply._GSoulsOverheadText
        if not data or not data.endTime or CurTime() > data.endTime then continue end

        local target = ply
        if IsValid(ply.GSoulsNPC) then
            target = ply.GSoulsNPC
        end

        local pos = target:GetPos() + Vector(0, 0, target:OBBMaxs().z + 5)
        
        -- Correct orientation: Face the player
        local ang = client:EyeAngles()
        ang:RotateAroundAxis(ang:Forward(), 90)
        ang:RotateAroundAxis(ang:Right(), 90)

        local curTime = CurTime()
        local alpha = 255
        local fadeIn = 0.3
        local fadeOut = 0.5

        if data.startTime and curTime < data.startTime + fadeIn then
            alpha = math.Clamp((curTime - data.startTime) / fadeIn, 0, 1) * 255
        elseif data.endTime and curTime > data.endTime - fadeOut then
            alpha = math.Clamp((data.endTime - curTime) / fadeOut, 0, 1) * 255
        end

        cam.Start3D2D(pos, ang, 0.1)
            local wrapped = GSouls:WrapText(data.text, "SoulsOverhead", 400)
            draw.DrawText(wrapped, "SoulsOverhead", 0, 0, Color(255, 255, 255, alpha), TEXT_ALIGN_CENTER)
        cam.End3D2D()
    end
end)
