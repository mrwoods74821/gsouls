GSouls = GSouls or {}

local btnMat = Material("gsouls/gsouls-button.png", "smooth")

local function CreateAttributeRow(parent, name, getVal, y, onClick, colorOverrideFunc)
    local row = vgui.Create("DButton", parent)
    local scrH = ScrH()
    local scale = scrH / 1080
    local rowW = parent:GetWide()
    local rowH = 38 * scale
    
    row:SetSize(rowW, rowH)
    row:SetPos(0, y)
    row:SetText("")
    
    local color_normal = Color(180, 180, 180, 255)
    local color_hover = Color(230, 180, 60, 255)
    local color_pending = Color(100, 200, 255, 255) -- Blue for preview
    local color_bg_hover = Color(235, 120, 30, 40)
    local color_border_hover = Color(235, 120, 30, 100)
    
    function row:Paint(w, h)
        local hovered = self:IsHovered()
        local parentPanel = self:GetParent()
        if not IsValid(parentPanel) then return end
        local topPanel = parentPanel:GetParent()
        if not IsValid(topPanel) then return end
        
        local alpha = topPanel:GetAlpha() / 255
        
        if hovered and onClick then
            surface.SetDrawColor(color_bg_hover.r, color_bg_hover.g, color_bg_hover.b, color_bg_hover.a * alpha)
            surface.DrawRect(0, 0, w, h)
            
            surface.SetDrawColor(color_border_hover.r, color_border_hover.g, color_border_hover.b, color_border_hover.a * alpha)
            surface.DrawRect(0, 0, 4 * scale, h)
        end
        
        local origVal, curVal = getVal()
        local isChanged = tostring(origVal) != tostring(curVal)
        local label_color = (hovered and onClick) and color_hover or color_normal
        local val_color = isChanged and color_pending or label_color
        
        if colorOverrideFunc then
            val_color = colorOverrideFunc() or val_color
        end
        
        draw.SimpleText(name, "SoulsStats", 35 * scale, h / 2, Color(label_color.r, label_color.g, label_color.b, label_color.a * alpha), TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
        draw.SimpleText(curVal, "SoulsStats", w - 35 * scale, h / 2, Color(val_color.r, val_color.g, val_color.b, val_color.a * alpha), TEXT_ALIGN_RIGHT, TEXT_ALIGN_CENTER)
    end
    
    function row:OnCursorEntered()
        if onClick then
            LocalPlayer():EmitSound("gsouls/gsouls-rollover.mp3", 0, 100, 1)
        end
    end

    if onClick then
        function row:DoClick()
            onClick()
            LocalPlayer():EmitSound("gsouls/gsouls-select.mp3", 0, 100, 1)
        end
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
    
    local classID = LocalPlayer():GetNWString("GSoulsClass", "")
    local classData = GSouls:GetClass(classID)

    -- Original Stats
    local origLevel = LocalPlayer():GetNWInt("GSoulsLevel", 1)
    local origXP = LocalPlayer():GetNWInt("GSoulsXP", 0)
    local origAttrPoints = LocalPlayer():GetNWInt("GSoulsAttributePoints", 0)
    local origAttrs = {}
    for _, attr in ipairs(GSouls.Attributes) do
        local default = (classData and classData.Stats and classData.Stats[attr]) or 10
        origAttrs[attr] = LocalPlayer():GetNWInt("GSoulsAttr_" .. attr, default)
    end

    -- Pending Stats
    local pendingLevel = origLevel
    local pendingXP = origXP
    local pendingAttrPoints = origAttrPoints
    local pendingAttrs = table.Copy(origAttrs)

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
        surface.DrawRect(w * 0.1, 48 * scale, w * 0.8, 1)
    end

    local p1Y = 60 * scale
    local p1Spacing = 38 * scale
    
    -- Level info
    CreateAttributeRow(panel1, "Level", function() 
        return origLevel, pendingLevel
    end, p1Y)
    p1Y = p1Y + p1Spacing
    
    CreateAttributeRow(panel1, "Souls", function() 
        local val = string.Comma(LocalPlayer():GetNWInt("GSoulsSouls", 0))
        return val, val
    end, p1Y)
    p1Y = p1Y + p1Spacing
    
    CreateAttributeRow(panel1, "Experience (XP)", function() 
        return string.Comma(origXP), string.Comma(pendingXP)
    end, p1Y)
    p1Y = p1Y + p1Spacing
    
    CreateAttributeRow(panel1, "Next Level at", function() 
        local origCost = GSouls:GetRequiredXP(origLevel)
        local pendCost = GSouls:GetRequiredXP(pendingLevel)
        return string.Comma(origCost) .. " XP", string.Comma(pendCost) .. " XP"
    end, p1Y, function()
        local cost = GSouls:GetRequiredXP(pendingLevel)
        if pendingXP >= cost then
            pendingXP = pendingXP - cost
            pendingLevel = pendingLevel + 1
            pendingAttrPoints = pendingAttrPoints + 1
        else
            LocalPlayer():ChatPrint("Not enough XP!")
        end
    end, function()
        local cost = GSouls:GetRequiredXP(pendingLevel)
        if pendingXP < cost then
            return Color(255, 50, 50)
        end
    end)
    p1Y = p1Y + p1Spacing
    
    CreateAttributeRow(panel1, "Attribute Points", function() 
        return origAttrPoints, pendingAttrPoints
    end, p1Y)
    
    p1Y = p1Y + p1Spacing + 10 * scale
    
    for _, attr in ipairs(GSouls.Attributes) do
        CreateAttributeRow(panel1, attr, function() 
            return origAttrs[attr], pendingAttrs[attr]
        end, p1Y, function()
            if pendingAttrPoints > 0 then
                pendingAttrPoints = pendingAttrPoints - 1
                pendingAttrs[attr] = pendingAttrs[attr] + 1
            else
                LocalPlayer():ChatPrint("No attribute points available!")
            end
        end)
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
        if pendingLevel == origLevel and pendingAttrPoints == origAttrPoints then
            LocalPlayer():EmitSound("gsouls/gsouls-select.mp3", 0, 100, 1)
            GSouls:CloseLevelUpMenu()
            return
        end

        net.Start("gsouls_apply_levelup")
            net.WriteInt(pendingLevel, 32)
            net.WriteInt(pendingXP, 32)
            net.WriteInt(pendingAttrPoints, 32)
            for _, attr in ipairs(GSouls.Attributes) do
                net.WriteInt(pendingAttrs[attr], 32)
            end
        net.SendToServer()

        -- We don't play the select sound here because the server plays a level-up sound
        GSouls:CloseLevelUpMenu()
    end

    -- Reset Button
    local resetBtn = vgui.Create("DButton", panel1)
    resetBtn:SetText("")
    resetBtn:SetSize(panel1W * 0.6, 45 * scale)
    resetBtn:SetPos(panel1W * 0.2, mainH - 120 * scale)
    
    function resetBtn:Paint(w, h)
        local hovered = self:IsHovered()
        local alpha = self:GetParent():GetParent():GetAlpha() / 255
        local text_color = hovered and Color(230, 180, 60, 255 * alpha) or Color(180, 180, 180, 255 * alpha)
        if hovered then
            surface.SetMaterial(btnMat)
            surface.SetDrawColor(235, 120, 30, 80 * alpha)
            surface.DrawTexturedRect(0, 0, w, h)
        end
        draw.SimpleText("RESET", "SoulsMenu", w/2, h/2, text_color, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    end
    function resetBtn:OnCursorEntered()
        LocalPlayer():EmitSound("gsouls/gsouls-rollover.mp3", 0, 100, 1)
    end
    function resetBtn:DoClick()
        pendingLevel = origLevel
        pendingXP = origXP
        pendingAttrPoints = origAttrPoints
        pendingAttrs = table.Copy(origAttrs)
        LocalPlayer():EmitSound("gsouls/gsouls-return.mp3", 0, 100, 1)
    end

    -- Panel 2: Primary Stats
    local panel2W = mainW * 0.32
    local panel2 = CreateStoneFrame(self.LevelUpPanel, panel2W, mainH, mainX + panel1W + (mainW * 0.02), mainY)
    
    local function CreateStatRow(parent, name, getVals, y)
        local row = vgui.Create("DPanel", parent)
        row:SetSize(parent:GetWide(), 35 * scale)
        row:SetPos(0, y)
        
        local color_normal = Color(180, 180, 180, 255)
        local color_pending = Color(100, 200, 255, 255)

        function row:Paint(w, h)
            local topPanel = self:GetParent():GetParent()
            if not IsValid(topPanel) then return end
            local alpha = topPanel:GetAlpha() / 255
            
            local orig, cur = getVals()
            local isChanged = tostring(orig) != tostring(cur)
            
            draw.SimpleText(name, "SoulsStats", 35 * scale, h / 2, Color(color_normal.r, color_normal.g, color_normal.b, color_normal.a * alpha), TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
            
            if isChanged then
                draw.SimpleText(orig, "SoulsStats", w - 120 * scale, h / 2, Color(color_normal.r, color_normal.g, color_normal.b, color_normal.a * alpha), TEXT_ALIGN_RIGHT, TEXT_ALIGN_CENTER)
                draw.SimpleText(">>", "SoulsStats", w - 90 * scale, h / 2, Color(color_normal.r, color_normal.g, color_normal.b, color_normal.a * alpha), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
                draw.SimpleText(cur, "SoulsStats", w - 35 * scale, h / 2, Color(color_pending.r, color_pending.g, color_pending.b, color_pending.a * alpha), TEXT_ALIGN_RIGHT, TEXT_ALIGN_CENTER)
            else
                draw.SimpleText(orig, "SoulsStats", w - 35 * scale, h / 2, Color(color_normal.r, color_normal.g, color_normal.b, color_normal.a * alpha), TEXT_ALIGN_RIGHT, TEXT_ALIGN_CENTER)
            end
        end
        return row
    end

    local p2Y = 40 * scale
    local p2Spacing = 35 * scale
    
    local npcClass = LocalPlayer():GetNWString("GSoulsClassNPC", "")

    local function GetPendingStats()
        return GSouls:GetDerivedStats(pendingAttrs, npcClass)
    end
    local function GetOrigStats()
        return GSouls:GetDerivedStats(origAttrs, npcClass)
    end

    local statsList = {
        { "HP", "HP" },
        { "Stamina", "Stamina" }
    }
    
    for _, s in ipairs(statsList) do
        CreateStatRow(panel2, s[1], function()
            return GetOrigStats()[s[2]], GetPendingStats()[s[2]]
        end, p2Y)
        p2Y = p2Y + p2Spacing
    end
    
    p2Y = p2Y + 20 * scale
    
    local defenses = {
        { "Physical Def.", "PhysicalDef" },
        { "Magic DEF", "MagicDef" },
        { "Flame DEF", "FlameDef" },
        { "Lightning DEF", "LightningDef" }
    }
    
    for _, def in ipairs(defenses) do
        CreateStatRow(panel2, def[1], function()
            return GetOrigStats()[def[2]], GetPendingStats()[def[2]]
        end, p2Y)
        p2Y = p2Y + p2Spacing
    end

    -- Panel 3: Secondary Stats
    local panel3W = mainW * 0.32
    local panel3 = CreateStoneFrame(self.LevelUpPanel, panel3W, mainH, mainX + (panel1W + panel2W) + (mainW * 0.04), mainY)
    
    local p3Y = 40 * scale
    local secondary = {
        { "Bleed Resist", "BleedResist" },
        { "Poison Resist", "PoisonResist" },
        { "Curse Resist", "CurseResist" },
        { "Attunement Slots", "AttunementSlots" }
    }
    
    for _, sec in ipairs(secondary) do
        CreateStatRow(panel3, sec[1], function()
            return GetOrigStats()[sec[2]], GetPendingStats()[sec[2]]
        end, p3Y)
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
