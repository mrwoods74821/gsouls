-- HUD hiding and crosshair blocking logic

local hide = {
    ["CHudHealth"] = true,
    ["CHudBattery"] = true,
    ["CHudAmmo"] = true,
    ["CHudSecondaryAmmo"] = true,
    ["CHudCrosshair"] = true,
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
