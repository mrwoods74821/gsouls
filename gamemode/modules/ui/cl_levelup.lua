GSouls = GSouls or {}

local btnMat = Material("gsouls/gsouls-button.png", "smooth")

local function CreateAttributeRow(parent, name, val, y)
    local row = vgui.Create("DPanel", parent)
    local scrH = ScrH()
    local scale = scrH / 1080
    local rowW = parent:GetWide()
    local rowH = 38 * scale
    
    row:SetSize(rowW, rowH)
    row:SetPos(0, y)
    
    local color_normal = Color(180, 180, 180, 255)
    local color_hover = Color(230, 180, 60, 255)
    local color_bg_hover = Color(235, 120, 30, 40)
    local color_border_hover = Color(235, 120, 30, 100)
    
    function row:Paint(w, h)
        local hovered = self:IsHovered()
        local text_color = hovered and color_hover or color_normal
        local parentPanel = self:GetParent()
        if not IsValid(parentPanel) then return end
        local topPanel = parentPanel:GetParent()
        if not IsValid(topPanel) then return end
        
        local alpha = topPanel:GetAlpha() / 255
        
        if hovered then
            surface.SetDrawColor(color_bg_hover.r, color_bg_hover.g, color_bg_hover.b, color_bg_hover.a * alpha)
            surface.DrawRect(0, 0, w, h)
            
            surface.SetDrawColor(color_border_hover.r, color_border_hover.g, color_border_hover.b, color_border_hover.a * alpha)
            surface.DrawRect(0, 0, 4 * scale, h)
        end
        
        draw.SimpleText(name, "SoulsStats", 35 * scale, h / 2, Color(text_color.r, text_color.g, text_color.b, text_color.a * alpha), TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
        draw.SimpleText(val, "SoulsStats", w - 35 * scale, h / 2, Color(text_color.r, text_color.g, text_color.b, text_color.a * alpha), TEXT_ALIGN_RIGHT, TEXT_ALIGN_CENTER)
    end
    
    function row:OnCursorEntered()
        LocalPlayer():EmitSound("gsouls/gsouls-rollover.mp3", 0, 100, 1)
    end
    
    return row
end

local function CreateStoneFrame(parent, w, h, x, y, title)
    local frame = vgui.Create("DPanel", parent)
    frame:SetSize(w, h)
    frame:SetPos(x, y)
    
    local scale = ScrH() / 1080
    
    function frame:Paint(w, h)
        local alpha = self:GetParent():GetAlpha()
        
        -- Dark Inner
        surface.SetDrawColor(10, 10, 10, 235 * (alpha / 255))
        surface.DrawRect(0, 0, w, h)
        
        -- Stone Frame/Border
        surface.SetDrawColor(50, 50, 50, 255 * (alpha / 255))
        surface.DrawOutlinedRect(0, 0, w, h, 2)
        
        -- Corner highlights
        surface.SetDrawColor(80, 80, 80, 255 * (alpha / 255))
        surface.DrawRect(0, 0, 15 * scale, 2)
        surface.DrawRect(0, 0, 2, 15 * scale)
        surface.DrawRect(w - 15 * scale, 0, 15 * scale, 2)
        surface.DrawRect(w - 2, 0, 2, 15 * scale)
        surface.DrawRect(0, h - 2, 15 * scale, 2)
        surface.DrawRect(0, h - 15 * scale, 2, 15 * scale)
        surface.DrawRect(w - 15 * scale, h - 2, 15 * scale, 2)
        surface.DrawRect(w - 2, h - 15 * scale, 2, 15 * scale)
        
        -- Background lines
        surface.SetDrawColor(30, 30, 30, 100 * (alpha / 255))
        for i = 0, h, 40 * scale do
            surface.DrawRect(0, i, w, 1)
        end
        
        if title then
            draw.SimpleText(title, "SoulsStats", 20 * scale, 20 * scale, Color(150, 150, 150, 200 * (alpha/255)), TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
        end
    end
    
    return frame
end

function GSouls:OpenLevelUpMenu()
    if IsValid(self.LevelUpPanel) then self.LevelUpPanel:Remove() end
    
    local scrW, scrH = ScrW(), ScrH()
    local scale = scrH / 1080
    
    self.LevelUpPanel = vgui.Create("DPanel")
    self.LevelUpPanel:SetSize(scrW, scrH)
    self.LevelUpPanel:SetAlpha(0)
    self.LevelUpPanel:AlphaTo(255, 0.4, 0)
    self.LevelUpPanel:MakePopup()
    
    function self.LevelUpPanel:Paint(w, h)
        surface.SetDrawColor(0, 0, 0, 180)
        surface.DrawRect(0, 0, w, h)
        
        local alpha = self:GetAlpha() / 255
        -- Top Header Style
        draw.SimpleText("LEVEL UP", "SoulsLogo", scrW * 0.1, scrH * 0.05, Color(220, 220, 220, 255 * alpha))
        draw.SimpleText("Select a parameter to boost", "SoulsStats", scrW * 0.1, scrH * 0.1, Color(180, 180, 180, 200 * alpha))
    end

    local mainW = scrW * 0.85
    local mainH = scrH * 0.75
    local mainX = (scrW - mainW) / 2
    local mainY = scrH * 0.18

    -- Panel 1: Attributes
    local panel1W = mainW * 0.32
    local panel1 = CreateStoneFrame(self.LevelUpPanel, panel1W, mainH, mainX, mainY)
    
    -- Sub-header for character name
    local oldP1Paint = panel1.Paint
    function panel1:Paint(w, h)
        oldP1Paint(self, w, h)
        local alpha = self:GetParent():GetAlpha() / 255
        draw.SimpleText(LocalPlayer():Nick():upper(), "SoulsStats", w / 2, 22 * scale, Color(150, 150, 150, 200 * alpha), TEXT_ALIGN_CENTER)
        surface.SetDrawColor(200, 160, 50, 60 * alpha)
        surface.DrawRect(w * 0.1, 48 * scale, w * 0.8, 1) -- Moved line down from 45 to 48
    end

    local p1Y = 60 * scale
    local p1Spacing = 38 * scale
    
    -- Level info
    CreateAttributeRow(panel1, "Level", LocalPlayer():GetNWInt("GSoulsLevel", 1), p1Y)
    p1Y = p1Y + p1Spacing
    CreateAttributeRow(panel1, "Souls", string.Comma(LocalPlayer():GetNWInt("GSoulsSouls", 0)), p1Y)
    p1Y = p1Y + p1Spacing
    CreateAttributeRow(panel1, "Req. Souls", "0", p1Y)
    
    p1Y = p1Y + p1Spacing + 10 * scale
    
    for _, attr in ipairs(GSouls.Attributes) do
        local val = LocalPlayer():GetNWInt("GSoulsAttr_" .. attr, 10)
        CreateAttributeRow(panel1, attr, val, p1Y)
        p1Y = p1Y + p1Spacing
    end

    -- Accept Button
    local acceptBtn = vgui.Create("DButton", panel1)
    acceptBtn:SetText("")
    acceptBtn:SetSize(panel1W * 0.6, 45 * scale)
    acceptBtn:SetPos(panel1W * 0.2, mainH - 60 * scale)
    
    function acceptBtn:Paint(w, h)
        local hovered = self:IsHovered()
        local alpha = self:GetParent():GetParent():GetAlpha() / 255
        local text_color = hovered and Color(230, 180, 60, 255 * alpha) or Color(180, 180, 180, 255 * alpha)
        if hovered then
            surface.SetMaterial(btnMat)
            surface.SetDrawColor(235, 120, 30, 80 * alpha)
            surface.DrawTexturedRect(0, 0, w, h)
        end
        draw.SimpleText("ACCEPT", "SoulsMenu", w/2, h/2, text_color, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    end
    function acceptBtn:OnCursorEntered()
        LocalPlayer():EmitSound("gsouls/gsouls-rollover.mp3", 0, 100, 1)
    end
    function acceptBtn:DoClick()
        LocalPlayer():EmitSound("gsouls/gsouls-select.mp3", 0, 100, 1)
        GSouls:CloseLevelUpMenu()
    end

    -- Panel 2: Primary Stats
    local panel2W = mainW * 0.32
    local panel2 = CreateStoneFrame(self.LevelUpPanel, panel2W, mainH, mainX + panel1W + (mainW * 0.02), mainY)
    
    local function CreateStatRow(parent, name, val, y)
        local row = vgui.Create("DPanel", parent)
        row:SetSize(parent:GetWide(), 35 * scale)
        row:SetPos(0, y)
        function row:Paint(w, h)
            local topPanel = self:GetParent():GetParent()
            if not IsValid(topPanel) then return end
            local alpha = topPanel:GetAlpha() / 255
            
            draw.SimpleText(name, "SoulsStats", 35 * scale, h / 2, Color(180, 180, 180, 255 * alpha), TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
            -- Current Value (Right Aligned)
            draw.SimpleText(val, "SoulsStats", w - 35 * scale, h / 2, Color(220, 220, 220, 255 * alpha), TEXT_ALIGN_RIGHT, TEXT_ALIGN_CENTER)
        end
        return row
    end

    local p2Y = 40 * scale
    local p2Spacing = 35 * scale
    
    local stats = GSouls:GetPlayerStats(LocalPlayer())

    local stats1 = {
        { "HP", stats.HP },
        { "Stamina", stats.Stamina },
        { "Equip Load", stats.EquipLoad },
        { "R Weapon 1", stats.RWeapon1 },
        { "R Weapon 2", 0 },
        { "L Weapon 1", stats.LWeapon1 },
        { "L Weapon 2", 0 }
    }
    
    for _, stat in ipairs(stats1) do
        CreateStatRow(panel2, stat[1], stat[2], p2Y)
        p2Y = p2Y + p2Spacing
    end
    
    p2Y = p2Y + 20 * scale
    
    local defenses = {
        { "Physical Def.", stats.PhysicalDef },
        { "VS Strike", stats.PhysicalDef }, -- Simplified for now
        { "VS Slash", stats.PhysicalDef },
        { "VS Thrust", stats.PhysicalDef },
        { "Magic DEF", stats.MagicDef },
        { "Flame DEF", stats.FlameDef },
        { "Lightning DEF", stats.LightningDef }
    }
    
    for _, def in ipairs(defenses) do
        CreateStatRow(panel2, def[1], def[2], p2Y)
        p2Y = p2Y + p2Spacing
    end

    -- Panel 3: Secondary Stats
    local panel3W = mainW * 0.32
    local panel3 = CreateStoneFrame(self.LevelUpPanel, panel3W, mainH, mainX + (panel1W + panel2W) + (mainW * 0.04), mainY)
    
    local p3Y = 40 * scale
    local secondary = {
        { "Poise", 0 },
        { "Bleed Resist", stats.BleedResist },
        { "Poison Resist", stats.PoisonResist },
        { "Curse Resist", stats.CurseResist },
        { "Item Discovery", 100 },
        { "Attunement Slots", stats.AttunementSlots }
    }
    
    for _, sec in ipairs(secondary) do
        CreateStatRow(panel3, sec[1], sec[2], p3Y)
        p3Y = p3Y + p2Spacing
    end
end

function GSouls:CloseLevelUpMenu()
    if IsValid(self.LevelUpPanel) then
        self.LevelUpPanel:AlphaTo(0, 0.3, 0, function()
            if IsValid(self.LevelUpPanel) then
                self.LevelUpPanel:Remove()
            end
        end)
    end
end
