-- Death system client-side logic

surface.CreateFont("SoulsDeath", {
    font = "Adobe Garamond Pro",
    size = ScreenScale(52),
    weight = 400,
    antialias = true,
})

local deathMat = Material("gsouls/gsouls-death.png", "smooth")
local isDead = false
local deathTime = 0

local isLevelLost = false
local levelLostTime = 0

local isBonfireLit = false
local bonfireLitTime = 0

local isRetrieval = false
local retrievalTime = 0

net.Receive("gsouls_player_died", function()
    isDead = true
    deathTime = CurTime()
    surface.PlaySound("gsouls/gsouls-death.wav")
end)

net.Receive("gsouls_level_lost", function()
    isLevelLost = true
    levelLostTime = CurTime()
end)

net.Receive("gsouls_bonfire_lit", function()
    isBonfireLit = true
    bonfireLitTime = CurTime()
end)

net.Receive("gsouls_retrieve_souls", function()
    isRetrieval = true
    retrievalTime = CurTime()
end)

hook.Add("HUDPaint", "GSouls_DeathScreen", function()
    local curTime = CurTime()
    local w, h = ScrW(), ScrH()
    local centerX, centerY = w / 2, h / 2

    -- 1. Handle YOU DIED Screen
    if isDead then
        local elapsed = curTime - deathTime
        local fadeTime = 1.5
        local displayTime = 6.0
        
        local alpha = 0
        if elapsed < fadeTime then
            alpha = (elapsed / fadeTime) * 255
        elseif elapsed < 4.5 then
            alpha = 255
        elseif elapsed < 6.0 then
            alpha = 255 * (1 - (elapsed - 4.5) / 1.5)
        else
            alpha = 0
        end
        
        if alpha > 0 then
            local zoom = 1.0 + (elapsed / displayTime) * 0.15
            local mat = Matrix()
            mat:Translate(Vector(centerX, centerY, 0))
            mat:Scale(Vector(zoom, zoom, 1))
            mat:Translate(Vector(-centerX, -centerY, 0))

            cam.PushModelMatrix(mat)
                surface.SetMaterial(deathMat)
                surface.SetDrawColor(255, 255, 255, alpha)
                local imgH = h * 0.25
                surface.DrawTexturedRect(0, centerY - imgH / 2, w, imgH)
                
                local textColor = Color(119, 24, 31, alpha)
                draw.SimpleText("YOU DIED", "SoulsDeath", centerX, centerY + (h * 0.01), textColor, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
            cam.PopModelMatrix()
        end

        if elapsed > 4.5 then
            local blackAlpha = math.Clamp(((elapsed - 4.5) / 1.5) * 255, 0, 255)
            surface.SetDrawColor(0, 0, 0, blackAlpha)
            surface.DrawRect(0, 0, w, h)
            
            if elapsed >= 6.0 then
                surface.SetDrawColor(0, 0, 0, 255)
                surface.DrawRect(0, 0, w, h)
            end
        end
    end

    -- 2. Handle LEVEL LOST Screen
    if isLevelLost then
        local elapsed = curTime - levelLostTime
        local fadeTime = 1.0
        local displayTime = 5.0
        
        if elapsed >= displayTime then
            isLevelLost = false
            return
        end

        local alpha = 0
        if elapsed < fadeTime then
            alpha = (elapsed / fadeTime) * 255
        elseif elapsed < 4.0 then
            alpha = 255
        else
            alpha = 255 * (1 - (elapsed - 4.0) / 1.0)
        end

        if alpha > 0 then
            local zoom = 1.0 + (elapsed / displayTime) * 0.1
            local mat = Matrix()
            mat:Translate(Vector(centerX, centerY, 0))
            mat:Scale(Vector(zoom, zoom, 1))
            mat:Translate(Vector(-centerX, -centerY, 0))

            cam.PushModelMatrix(mat)
                surface.SetMaterial(deathMat)
                surface.SetDrawColor(255, 255, 255, alpha * 0.8)
                local imgH = h * 0.25
                surface.DrawTexturedRect(0, centerY - imgH / 2, w, imgH)
                
                local textColor = Color(180, 20, 20, alpha)
                draw.SimpleText("LEVEL LOST", "SoulsDeath", centerX, centerY + (h * 0.01), textColor, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
            cam.PopModelMatrix()
        end
    end

    -- 3. Handle BONFIRE LIT Screen
    if isBonfireLit then
        local elapsed = curTime - bonfireLitTime
        local fadeTime = 1.0
        local displayTime = 5.0
        
        if elapsed >= displayTime then
            isBonfireLit = false
            return
        end

        local alpha = 0
        if elapsed < fadeTime then
            alpha = (elapsed / fadeTime) * 255
        elseif elapsed < 4.0 then
            alpha = 255
        else
            alpha = 255 * (1 - (elapsed - 4.0) / 1.0)
        end

        if alpha > 0 then
            local zoom = 1.0 + (elapsed / displayTime) * 0.1
            local mat = Matrix()
            mat:Translate(Vector(centerX, centerY, 0))
            mat:Scale(Vector(zoom, zoom, 1))
            mat:Translate(Vector(-centerX, -centerY, 0))

            cam.PushModelMatrix(mat)
                surface.SetMaterial(deathMat)
                surface.SetDrawColor(255, 255, 255, alpha)
                local imgH = h * 0.25
                surface.DrawTexturedRect(0, centerY - imgH / 2, w, imgH)
                
                local textColor = Color(230, 180, 60, alpha)
                draw.SimpleText("BONFIRE LIT", "SoulsDeath", centerX, centerY + (h * 0.01), textColor, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
            cam.PopModelMatrix()
        end
    end

    -- 4. Handle RETRIEVAL Screen
    if isRetrieval then
        local elapsed = curTime - retrievalTime
        local fadeTime = 1.0
        local displayTime = 5.0
        
        if elapsed >= displayTime then
            isRetrieval = false
            return
        end

        local alpha = 0
        if elapsed < fadeTime then
            alpha = (elapsed / fadeTime) * 255
        elseif elapsed < 4.0 then
            alpha = 255
        else
            alpha = 255 * (1 - (elapsed - 4.0) / 1.0)
        end

        if alpha > 0 then
            local zoom = 1.0 + (elapsed / displayTime) * 0.1
            local mat = Matrix()
            mat:Translate(Vector(centerX, centerY, 0))
            mat:Scale(Vector(zoom, zoom, 1))
            mat:Translate(Vector(-centerX, -centerY, 0))

            cam.PushModelMatrix(mat)
                surface.SetMaterial(deathMat)
                surface.SetDrawColor(255, 255, 255, alpha)
                local imgH = h * 0.25
                surface.DrawTexturedRect(0, centerY - imgH / 2, w, imgH)
                
                -- Light Blue/Teal color from reference image
                local textColor = Color(103, 158, 172, alpha)
                draw.SimpleText("RETRIEVAL", "SoulsDeath", centerX, centerY + (h * 0.01), textColor, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
            cam.PopModelMatrix()
        end
    end
end)

-- Respawn Fade-In
local respawnFadeStart = 0
local RESPAWN_FADE_DURATION = 2.0

net.Receive("gsouls_player_respawned", function()
    respawnFadeStart = CurTime()
    isDead = false
end)

hook.Add("HUDPaint", "GSouls_RespawnFade", function()
    if respawnFadeStart == 0 then return end
    
    local elapsed = CurTime() - respawnFadeStart
    if elapsed > RESPAWN_FADE_DURATION then
        respawnFadeStart = 0
        return
    end
    
    local alpha = 255 * (1 - (elapsed / RESPAWN_FADE_DURATION))
    surface.SetDrawColor(0, 0, 0, alpha)
    surface.DrawRect(0, 0, ScrW(), ScrH())
end)

-- Death Camera
hook.Add("CalcView", "GSouls_DeathCamera", function(ply, origin, angles, fov)
    if isDead then
        for _, ent in ipairs(ents.FindByClass("drg_roach_ds1_plr_*")) do
            if ent:GetPos():DistToSqr(origin) < 1000000 then
                local view = {}
                view.origin = ent:WorldSpaceCenter() + Vector(0, 0, 50) - angles:Forward() * 150
                view.angles = angles
                view.fov = fov
                view.drawviewer = true
                return view
            end
        end
    end
end)
