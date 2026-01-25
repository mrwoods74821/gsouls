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
}

hook.Add("HUDShouldDraw", "GSouls_HideDefaultHUD", function(name)
    if hide[name] then return false end
end)

-- 2. Disable Suit Zoom
hook.Add("PlayerBindPress", "GSouls_DisableZoom", function(ply, bind, pressed)
    if string.find(bind, "+zoom") then return true end
end)

-- 3. Spawn Menu & Context Menu (Admins Only)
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

net.Receive("gsouls_player_died", function()
    isDead = true
    deathTime = CurTime()
    surface.PlaySound("gsouls/gsouls-death.wav")
end)

hook.Add("HUDPaint", "GSouls_DeathScreen", function()
    if not isDead then return end
    
    local curTime = CurTime()
    local elapsed = curTime - deathTime
    local fadeTime = 1.5
    local displayTime = 6.0 -- Total duration
    
    if elapsed > displayTime then
        isDead = false
        return
    end
    
    -- Alpha for the banner and text
    local alpha = 0
    if elapsed < fadeTime then
        alpha = (elapsed / fadeTime) * 255
    else
        alpha = 255
    end
    
    -- Zoom Factor (1.0 to 1.15)
    local zoom = 1.0 + (elapsed / displayTime) * 0.15
    
    local w, h = ScrW(), ScrH()
    local centerX, centerY = w / 2, h / 2

    -- 1. Draw "YOU DIED" Banner and Text with Zoom
    local mat = Matrix()
    mat:Translate(Vector(centerX, centerY, 0))
    mat:Scale(Vector(zoom, zoom, 1))
    mat:Translate(Vector(-centerX, -centerY, 0))

    cam.PushModelMatrix(mat)
        -- Draw Banner (Stretched wide)
        surface.SetMaterial(deathMat)
        surface.SetDrawColor(255, 255, 255, alpha) -- More visible (100% alpha)
        local imgH = h * 0.25
        surface.DrawTexturedRect(0, centerY - imgH / 2, w, imgH)
        
        -- Draw Text (Slightly offset down)
        local textColor = Color(119, 24, 31, alpha)
        draw.SimpleText("YOU DIED", "SoulsDeath", centerX, centerY + (h * 0.01), textColor, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    cam.PopModelMatrix()

    -- 2. Fade Screen to Black (Starts at 4.5s)
    if elapsed > 4.5 then
        local blackAlpha = math.Clamp(((elapsed - 4.5) / 1.5) * 255, 0, 255)
        surface.SetDrawColor(0, 0, 0, blackAlpha)
        surface.DrawRect(0, 0, w, h)
    end
end)

-- 5. Death Camera (Stay on NPC)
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
            estus = net.ReadInt(32)
        }
    end
    
    if GSouls and GSouls.OpenMainMenu then
        GSouls:OpenMainMenu(hasCharacter, charData)
    end
end)