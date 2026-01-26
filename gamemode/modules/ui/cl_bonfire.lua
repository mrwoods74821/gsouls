GSouls = GSouls or {}

local btnMat = Material("gsouls/gsouls-button.png", "smooth")

local function CreateBonfireButton(parent, text, y, callback, isReturn)
    local btn = vgui.Create("DButton", parent)
    btn:SetText("")
    
    local scrH = ScrH()
    local scale = scrH / 1080
    local btnW = parent:GetWide()
    local btnH = 45 * scale
    
    btn:SetSize(btnW, btnH)
    btn:SetPos(0, y)
    
    local color_normal = Color(180, 180, 180, 255)
    local color_hover = Color(230, 180, 60, 255)
    local color_bg_hover = Color(235, 120, 30, 40)
    local color_border_hover = Color(235, 120, 30, 100)
    
    function btn:Paint(w, h)
        local hovered = self:IsHovered()
        local text_color = hovered and color_hover or color_normal
        local alpha = self:GetParent():GetParent():GetAlpha() / 255
        
        if hovered then
            -- Background highlight (Settings Menu style)
            surface.SetDrawColor(color_bg_hover.r, color_bg_hover.g, color_bg_hover.b, color_bg_hover.a * alpha)
            surface.DrawRect(0, 0, w, h)
            
            -- Left selection border
            surface.SetDrawColor(color_border_hover.r, color_border_hover.g, color_border_hover.b, color_border_hover.a * alpha)
            surface.DrawRect(0, 0, 4 * scale, h)

            -- Selection glow (optional, kept for aesthetic)
            for i = 1, 2 do
                draw.SimpleText(text, "SoulsMenu", 35 * scale, h / 2, Color(text_color.r, text_color.g, text_color.b, 20 / i), TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
            end
        end
        
        draw.SimpleText(text, "SoulsMenu", 35 * scale, h / 2, Color(text_color.r, text_color.g, text_color.b, text_color.a * alpha), TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
    end
    
    function btn:OnCursorEntered()
        LocalPlayer():EmitSound("gsouls/gsouls-rollover.mp3", 0, 100, 1)
    end
    
    function btn:DoClick()
        if isReturn then
            LocalPlayer():EmitSound("gsouls/gsouls-return.mp3", 0, 100, 1)
        else
            LocalPlayer():EmitSound("gsouls/gsouls-select.mp3", 0, 100, 1)
        end
        if callback then callback(self) end
    end
    
    return btn
end

function GSouls:OpenBonfireMenu()
    if IsValid(self.BonfirePanel) then self.BonfirePanel:Remove() end
    
    local scrW, scrH = ScrW(), ScrH()
    local scale = scrH / 1080
    
    -- Main Overlay
    self.BonfirePanel = vgui.Create("DPanel")
    self.BonfirePanel:SetSize(scrW, scrH)
    self.BonfirePanel:SetAlpha(0)
    self.BonfirePanel:AlphaTo(255, 0.5, 0)
    self.BonfirePanel:MakePopup()
    
    function self.BonfirePanel:Paint(w, h)
        surface.SetDrawColor(0, 0, 0, 150)
        surface.DrawRect(0, 0, w, h)
    end
    
    -- Centered Frame
    local frameW = math.min(scrW * 0.9, 500 * scale)
    local frameH = math.min(scrH * 0.9, 450 * scale)
    local frame = vgui.Create("DPanel", self.BonfirePanel)
    frame:SetSize(frameW, frameH)
    frame:Center()
    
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
        
        -- Background lines (GSouls Style)
        surface.SetDrawColor(30, 30, 30, 120 * (alpha / 255))
        for i = 0, h, 40 * scale do
            surface.DrawRect(0, i, w, 1)
        end
        
        -- Header
        draw.SimpleText("BONFIRE", "SoulsMenu", w / 2, 35 * scale, Color(230, 180, 60, alpha), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        surface.SetDrawColor(200, 160, 50, 80 * (alpha / 255))
        surface.DrawRect(w * 0.1, 65 * scale, w * 0.8, 1)
    end
    
    local startY = 90 * scale
    local spacing = 45 * scale -- Standard row spacing for souls-like list
    local currentY = startY
    
    local buttons = {
        { "Leave", function() 
            net.Start("gsouls_interact")
            net.SendToServer()
        end, true },
        { "Level Up", function() GSouls:OpenLevelUpMenu() end },
        { "Flasks", function() end },
        { "Warp", function() end }
    }
    
    for _, data in ipairs(buttons) do
        CreateBonfireButton(frame, data[1], currentY, data[2], data[3])
        currentY = currentY + spacing
    end
    
    function self.BonfirePanel:OnRemove()
        -- Handle cleanup if needed
    end
end

function GSouls:CloseBonfireMenu()
    if IsValid(self.BonfirePanel) then
        self.BonfirePanel:AlphaTo(0, 0.3, 0, function()
            if IsValid(self.BonfirePanel) then
                self.BonfirePanel:Remove()
            end
        end)
    end
end

net.Receive("gsouls_bonfire_menu", function()
    local open = net.ReadBool()
    if open then
        -- Play select sound when opening the bonfire menu
        LocalPlayer():EmitSound("gsouls/gsouls-select.mp3", 0, 100, 1)
        GSouls:OpenBonfireMenu()
    else
        GSouls:CloseBonfireMenu()
    end
end)
