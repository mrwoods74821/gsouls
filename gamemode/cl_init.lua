include("shared.lua")

CreateClientConVar("gsouls_music_volume", "0.5", true, false)
CreateClientConVar("gsouls_sfx_volume", "0.5", true, false)
CreateClientConVar("gsouls_camshake", "1", true, false)
CreateClientConVar("gsouls_show_tutorials", "1", true, false)

-- Include GSouls Graphics Modules
include("postprocess/shader_lib.lua")
include("postprocess/fxaa.lua")
include("postprocess/phys_base_bloom.lua")
include("postprocess/pp_ssr.lua")
include("postprocess/ssao.lua")

-- Force-enable GSouls Graphics on first join
hook.Add("InitPostEntity", "GSouls_EnsureGraphics", function()
    -- We use a cookie to ensure we only force-set these once per version
    if cookie.GetNumber("gsouls_v2_graphics_init", 0) == 0 then
        -- Enable all high-end graphics by default
        RunConsoleCommand("r_fxaa", "1")
        RunConsoleCommand("pp_pbb", "1")
        RunConsoleCommand("r_ssr", "1")
        RunConsoleCommand("pp_ssao_plus", "1")
        
        -- Ensure engine settings are optimized
        RunConsoleCommand("mat_postprocess_enable", "1")
        RunConsoleCommand("mat_colorcorrection", "1")
        RunConsoleCommand("r_shaderlib", "1")
        RunConsoleCommand("r_shaderlib_depthbuffer", "1")
        
        cookie.Set("gsouls_v2_graphics_init", "1")
    end
end)

-- The loader (via shared.lua) handles the module UI includes.

function GM:Initialize()
    -- Client-side initialization
end

-- 1. Disable Source Engine HUD
local hide = {
    ["CHudHealth"] = true,
    ["CHudBattery"] = true,
    ["CHudAmmo"] = true,
    ["CHudSecondaryAmmo"] = true,
    ["CHudCrosshair"] = true, -- Souls doesn't usually have a crosshair
    ["CHudHistoryResource"] = true,
    ["CHudPoisonDamageIndicator"] = true,
    ["CHudSquadStatus"] = true,
    ["CHudGeiger"] = true,
    ["CHudChat"] = true,
    ["CHudWeaponSelection"] = true,
    ["CHudPickupNotices"] = true,
}

hook.Add("HUDShouldDraw", "GSouls_HideDefaultHUD", function(name)
    if hide[name] then return false end
end)

-- Brute force remove any manual crosshairs
local oldDrawRect = surface.DrawRect
function surface.DrawRect(x, y, w, h)
    local ply = LocalPlayer()
    if IsValid(ply) and isfunction(ply.DrG_IsPossessing) and ply:DrG_IsPossessing() then
        -- Block EVERYTHING small near the center
        local cx, cy = ScrW() / 2, ScrH() / 2
        if math.abs(x - cx) < 150 and math.abs(y - cy) < 150 and w < 100 and h < 100 then
            return 
        end
    end
    oldDrawRect(x, y, w, h)
end

local oldDrawLine = surface.DrawLine
function surface.DrawLine(x1, y1, x2, y2)
    local ply = LocalPlayer()
    if IsValid(ply) and isfunction(ply.DrG_IsPossessing) and ply:DrG_IsPossessing() then
        -- Block EVERYTHING near the center
        local cx, cy = ScrW() / 2, ScrH() / 2
        if (math.abs(x1 - cx) < 150 and math.abs(y1 - cy) < 150) or (math.abs(x2 - cx) < 150 and math.abs(y2 - cy) < 150) then
            return
        end
    end
    oldDrawLine(x1, y1, x2, y2)
end

local oldSimpleText = draw.SimpleText
function draw.SimpleText(text, font, x, y, color, xalign, yalign)
    local ply = LocalPlayer()
    if IsValid(ply) and isfunction(ply.DrG_IsPossessing) and ply:DrG_IsPossessing() then
        local cx, cy = ScrW() / 2, ScrH() / 2
        if math.abs(x - cx) < 150 and math.abs(y - cy) < 150 and string.len(tostring(text)) <= 2 then return end
    end
    return oldSimpleText(text, font, x, y, color, xalign, yalign)
end

local oldDrawTexturedRect = surface.DrawTexturedRect
function surface.DrawTexturedRect(x, y, w, h)
    local ply = LocalPlayer()
    if IsValid(ply) and isfunction(ply.DrG_IsPossessing) and ply:DrG_IsPossessing() then
        local cx, cy = ScrW() / 2, ScrH() / 2
        if math.abs(x - cx) < 150 and math.abs(y - cy) < 150 and w < 150 and h < 150 then return end
    end
    oldDrawTexturedRect(x, y, w, h)
end

local oldDrawPoly = surface.DrawPoly
function surface.DrawPoly(poly)
    local ply = LocalPlayer()
    if IsValid(ply) and isfunction(ply.DrG_IsPossessing) and ply:DrG_IsPossessing() then
        local cx, cy = ScrW() / 2, ScrH() / 2
        for _, v in ipairs(poly) do
            if math.abs(v.x - cx) < 150 and math.abs(v.y - cy) < 150 then return end
        end
    end
    oldDrawPoly(poly)
end

local oldDrawCircle = surface.DrawCircle
function surface.DrawCircle(x, y, radius, color)
    local ply = LocalPlayer()
    if IsValid(ply) and isfunction(ply.DrG_IsPossessing) and ply:DrG_IsPossessing() then
        local cx, cy = ScrW() / 2, ScrH() / 2
        if math.abs(x - cx) < 150 and math.abs(y - cy) < 150 then return end
    end
    oldDrawCircle(x, y, radius, color)
end

local oldRenderDrawLine = render.DrawLine
function render.DrawLine(v1, v2, color, writeZ)
    local ply = LocalPlayer()
    if IsValid(ply) and isfunction(ply.DrG_IsPossessing) and ply:DrG_IsPossessing() then
        -- Block lines that are near the center of the view
        local s1 = v1:ToScreen()
        local s2 = v2:ToScreen()
        local cx, cy = ScrW() / 2, ScrH() / 2
        if (math.abs(s1.x - cx) < 150 and math.abs(s1.y - cy) < 150) or (math.abs(s2.x - cx) < 150 and math.abs(s2.y - cy) < 150) then
            return
        end
    end
    oldRenderDrawLine(v1, v2, color, writeZ)
end

-- 2. Disable Suit Zoom
hook.Add("PlayerBindPress", "GSouls_DisableZoom", function(ply, bind, pressed)
    if string.find(bind, "+zoom") then return true end
end)

-- 3. Spawn Menu & Context Menu (Admins Only)
hook.Add("Think", "GSouls_ForcePossessionSettings", function()
    local ply = LocalPlayer()
    if not IsValid(ply) then return end
    if not isfunction(ply.DrG_Possessing) then return end
    
    local possessing = ply:DrG_Possessing()
    if IsValid(possessing) then
        -- Force centered camera
        if possessing.PossessionViews and possessing.PossessionViews[1] then
            possessing.PossessionViews[1].offset = Vector(0, 0, 20)
        end
        -- Force remove crosshair
        possessing.PossessionCrosshair = false
        possessing.PossessionPrompt = false
        
        -- Disable weapon crosshair if using DrGBase possession weapon
        local weapon = ply:GetActiveWeapon()
        if IsValid(weapon) and weapon:GetClass() == "drgbase_possession" then
            weapon.DrawCrosshair = false
        end
    end
end)

hook.Add("PlayerButtonDown", "GSouls_InteractButton", function(ply, button)
    if IsFirstTimePredicted() and button == KEY_F then
        net.Start("gsouls_interact")
        net.SendToServer()
    end
end)

hook.Add("SpawnMenuOpen", "GSouls_AdminOnlySpawnMenu", function()
    if not LocalPlayer():IsAdmin() then return false end
end)

hook.Add("ContextMenuOpen", "GSouls_AdminOnlyContextMenu", function()
    if not LocalPlayer():IsAdmin() then return false end
end)

-- 4. Death Screen Functionality
surface.CreateFont("SoulsDeath", {
    font = "OptimusPrinceps",
    size = ScreenScale(52), -- Reduced from 60
    weight = 800,
    antialias = true,
    bold = true,
})

local deathMat = Material("gsouls/gsouls-death.png", "smooth")
local isDead = false
local deathTime = 0

local isLevelLost = false
local levelLostTime = 0

local isBonfireLit = false
local bonfireLitTime = 0

net.Receive("gsouls_player_died", function()
    isDead = true
    deathTime = CurTime()
    surface.PlaySound("gsouls/gsouls-death.wav")
end)

net.Receive("gsouls_level_lost", function()
    isLevelLost = true
    levelLostTime = CurTime()
    -- Sound is played from server spatialized
end)

net.Receive("gsouls_bonfire_lit", function()
    isBonfireLit = true
    bonfireLitTime = CurTime()
end)

hook.Add("HUDPaint", "GSouls_DeathScreen", function()
    local curTime = CurTime()
    local w, h = ScrW(), ScrH()
    local centerX, centerY = w / 2, h / 2

    -- 1. Handle YOU DIED Screen
    if isDead then
        local elapsed = curTime - deathTime
        local fadeTime = 1.5
        local displayTime = 6.0 -- Total duration
        
        -- Alpha for the banner and text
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
        
        -- Draw "YOU DIED" Banner and Text with Zoom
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

        -- Fade Screen to Black (Starts at 4.5s)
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

    -- 2. Handle LEVEL LOST Screen (After Respawn)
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
                surface.SetDrawColor(255, 255, 255, alpha * 0.8) -- Slightly dimmer banner for level loss
                local imgH = h * 0.25
                surface.DrawTexturedRect(0, centerY - imgH / 2, w, imgH)
                
                local textColor = Color(180, 20, 20, alpha) -- Brighter red for level lost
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
                surface.SetDrawColor(255, 255, 255, alpha) -- Banner alpha
                local imgH = h * 0.25
                surface.DrawTexturedRect(0, centerY - imgH / 2, w, imgH)
                
                local textColor = Color(230, 180, 60, alpha) -- Golden Souls color
                draw.SimpleText("BONFIRE LIT", "SoulsDeath", centerX, centerY + (h * 0.01), textColor, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
            cam.PopModelMatrix()
        end
    end
end)

-- 5. Respawn Fade-In
local respawnFadeStart = 0
local RESPAWN_FADE_DURATION = 2.0

net.Receive("gsouls_player_respawned", function()
    respawnFadeStart = CurTime()
    isDead = false -- Ensure death screen stops drawing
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

-- 6. Death Camera (Stay on NPC)
hook.Add("CalcView", "GSouls_DeathCamera", function(ply, origin, angles, fov)
    if isDead then
        -- Find the NPC we were possessing (usually the only drgbase nextbot near us)
        -- In a real scenario, we might need a better way to track this, 
        -- but for now we can check for nextbots.
        for _, ent in ipairs(ents.FindByClass("drg_roach_ds1_plr_*")) do
            if ent:GetPos():DistToSqr(origin) < 1000000 then -- Within 1000 units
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

net.Receive("gsouls_open_menu", function()
    local hasCharacter = net.ReadBool()
    local charData = nil
    
    if hasCharacter then
        charData = {
            classID = net.ReadString(),
            level = net.ReadInt(32),
            xp = net.ReadInt(32),
            souls = net.ReadInt(32),
            estus = net.ReadInt(32),
            attributes = {}
        }
        for _, attr in ipairs(GSouls.Attributes) do
            charData.attributes[attr] = net.ReadInt(32)
        end
    end
    
    if GSouls and GSouls.OpenMainMenu then
        GSouls:OpenMainMenu(hasCharacter, charData)
    end
end)