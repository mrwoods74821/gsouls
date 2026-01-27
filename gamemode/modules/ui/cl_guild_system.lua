GSouls = GSouls or {}

local titleMat = Material("gsouls/gsouls-title.png", "smooth")
local btnMat = Material("gsouls/gsouls-button.png", "smooth")

-- Available Icons for Guilds
local guildIcons = {
    "hud/eldenring/nightlord/nightlord_adel.png",
    "hud/eldenring/nightlord/nightlord_caligo.png",
    "hud/eldenring/nightlord/nightlord_fulghor.png",
    "hud/eldenring/nightlord/nightlord_gladius.png",
    "hud/eldenring/nightlord/nightlord_gnoster.png",
    "hud/eldenring/nightlord/nightlord_heolster.png",
    "hud/eldenring/nightlord/nightlord_hidden.png",
    "hud/eldenring/nightlord/nightlord_libra.png",
    "hud/eldenring/nightlord/nightlord_maris.png",
}

-- Shared styling function to match cl_menu.lua
local function PaintSoulsFrame(s, w, h, alpha)
    local scale = ScrH() / 1080
    alpha = alpha or s:GetAlpha()
    
    -- Dark Inner
    surface.SetDrawColor(10, 10, 10, 220 * (alpha / 255))
    surface.DrawRect(0, 0, w, h)
    
    -- Frame/Border (Stone-ish)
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
end

-- Shared button creation to match cl_menu.lua
local function CreateSoulsButton(parent, text, callback, smallFont)
    local btn = vgui.Create("DButton", parent)
    btn:SetText("")
    
    local color_normal = Color(150, 150, 150)
    local color_text_hover = Color(230, 180, 60)
    local color_overlay_hover = Color(235, 120, 30)
    
    function btn:Paint(w, h)
        local hovered = self:IsHovered()
        local alpha = parent:GetAlpha()
        local text_color = hovered and color_text_hover or color_normal
        text_color = Color(text_color.r, text_color.g, text_color.b, alpha)
        
        if hovered then
            surface.SetMaterial(btnMat)
            surface.SetDrawColor(color_overlay_hover.r, color_overlay_hover.g, color_overlay_hover.b, 120 * (alpha / 255))
            surface.DrawTexturedRect(0, 0, w, h)
        end
        
        draw.SimpleText(text:upper(), smallFont and "SoulsGuildSmall" or "SoulsMenu", w/2, h/2, text_color, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    end
    
    function btn:OnCursorEntered()
        LocalPlayer():EmitSound("gsouls/gsouls-rollover.mp3", 0, 100, 1)
    end

    btn.DoClick = function(s)
        LocalPlayer():EmitSound("gsouls/gsouls-select.mp3", 0, 100, 1)
        if callback then callback(s) end
    end
    return btn
end

surface.CreateFont("SoulsGuildName", {
    font = "Adobe Garamond Pro",
    size = ScreenScale(14),
    weight = 500,
    antialias = true,
})

surface.CreateFont("SoulsGuildSmall", {
    font = "Adobe Garamond Pro",
    size = ScreenScale(10),
    weight = 500,
    antialias = true,
})

function GSouls:OpenGuildMenu()
    local scrW, scrH = ScrW(), ScrH()
    local scale = scrH / 1080
    local w, h = scrW * 0.7, scrH * 0.75

    -- If frame already exists, just clear content and redraw
    if IsValid(self.GuildMenuFrame) then
        local content = self.GuildMenuFrame.Content
        if IsValid(content) then
            content:Clear()
            if not GSouls.MyGuild then
                self:DrawGuildCreation(content)
            else
                self:DrawGuildDashboard(content)
            end
        end
        return
    end

    local frame = vgui.Create("DFrame")
    frame:SetSize(w, h)
    frame:Center()
    frame:SetTitle("")
    frame:MakePopup()
    frame:SetDraggable(false)
    frame:ShowCloseButton(false)
    frame:SetAlpha(0)
    frame:AlphaTo(255, 0.2, 0)
    self.GuildMenuFrame = frame

    frame.OnRemove = function()
        self.GuildMenuFrame = nil
    end

    frame.Paint = function(s, w, h)
        local alphaFrac = s:GetAlpha() / 255
        -- Full screen dim (respects frame alpha for fade out)
        surface.SetDrawColor(0, 0, 0, 200 * alphaFrac)
        surface.DrawRect(-frame:GetPos(), -select(2, frame:GetPos()), scrW, scrH)

        -- Main Frame Styling (Cornered Frame + Lines)
        PaintSoulsFrame(s, w, h, s:GetAlpha())

        -- Title Text (Grey, Left Aligned)
        draw.SimpleText("GUILD SYSTEM", "SoulsHeader", 40 * scale, 35 * scale, Color(150, 150, 150, 255 * alphaFrac), TEXT_ALIGN_LEFT)
    end

    -- Allow F4 to close the menu even when it has focus
    frame.Think = function(s)
        if input.IsKeyDown(KEY_F4) then
            local curTime = CurTime()
            if (GSouls.LastGuildMenuToggle or 0) + 0.5 < curTime then
                GSouls.LastGuildMenuToggle = curTime
                LocalPlayer():EmitSound("gsouls/gsouls-return.mp3", 0, 100, 1)
                
                s:AlphaTo(0, 0.2, 0, function()
                    if IsValid(s) then s:Remove() end
                    GSouls.GuildMenuFrame = nil
                end)
            end
        end
    end

    local content = vgui.Create("DPanel", frame)
    content:SetPos(40 * scale, 130 * scale)
    content:SetSize(w - 80 * scale, h - 200 * scale)
    content.Paint = nil
    frame.Content = content

    if not GSouls.MyGuild then
        self:DrawGuildCreation(content)
    else
        self:DrawGuildDashboard(content)
    end
end

function GSouls:DrawGuildCreation(parent)
    local w, h = parent:GetSize()
    local scale = ScrH() / 1080
    
    -- Left Panel: Creation
    local left = vgui.Create("DPanel", parent)
    left:SetSize(w * 0.48, h)
    left:SetPos(0, 0)
    left.Paint = function(s, w, h)
        PaintSoulsFrame(s, w, h)
        draw.SimpleText("FOUND A GUILD", "SoulsMenu", 20 * scale, 20 * scale, Color(230, 180, 60))
    end

    local nameLabel = vgui.Create("DLabel", left)
    nameLabel:SetText("GUILD NAME")
    nameLabel:SetFont("SoulsStats")
    nameLabel:SetPos(30 * scale, 60 * scale)
    nameLabel:SetTextColor(Color(150, 150, 150))
    nameLabel:SizeToContents()

    local nameEntry = vgui.Create("DTextEntry", left)
    nameEntry:SetPos(30 * scale, 95 * scale) -- Increased from 85 to 95 for more spacing
    nameEntry:SetSize(left:GetWide() - 60 * scale, 35 * scale)
    nameEntry:SetFont("SoulsStats")
    nameEntry:SetMaximumCharCount(17) -- Limit guild name length
    nameEntry.Paint = function(s, w, h)
        surface.SetDrawColor(20, 20, 20, 255)
        surface.DrawRect(0, 0, w, h)
        surface.SetDrawColor(50, 50, 50, 255)
        surface.DrawOutlinedRect(0, 0, w, h, 1)
        s:DrawTextEntryText(Color(230, 180, 60), Color(255, 255, 255), Color(255, 255, 255))
    end

    local iconLabel = vgui.Create("DLabel", left)
    iconLabel:SetText("SELECT ICON")
    iconLabel:SetFont("SoulsStats")
    iconLabel:SetPos(30 * scale, 160 * scale) -- Shifted down from 150 to keep spacing consistent
    iconLabel:SetTextColor(Color(150, 150, 150))
    iconLabel:SizeToContents()

    local selectedIcon = guildIcons[1]
    local iconContainer = vgui.Create("DIconLayout", left)
    iconContainer:SetPos(30 * scale, 195 * scale) -- Shifted down from 185
    iconContainer:SetSize(left:GetWide() - 60 * scale, 100 * scale)
    iconContainer:SetSpaceX(15 * scale)
    iconContainer:SetSpaceY(15 * scale)

    for _, path in ipairs(guildIcons) do
        local ic = iconContainer:Add("DButton")
        ic:SetSize(50 * scale, 50 * scale)
        ic:SetText("")
        local mat = Material(path, "smooth")
        ic.Paint = function(s, w, h)
            local hovered = s:IsHovered()
            local selected = selectedIcon == path
            
            if selected or hovered then
                surface.SetDrawColor(235, 120, 30, selected and 100 or 40)
                surface.DrawRect(0, 0, w, h)
                surface.SetDrawColor(235, 120, 30, 200)
                surface.DrawOutlinedRect(0, 0, w, h, 2)
            else
                surface.SetDrawColor(50, 50, 50, 100)
                surface.DrawOutlinedRect(0, 0, w, h, 1)
            end

            surface.SetMaterial(mat)
            surface.SetDrawColor(255, 255, 255, 255)
            surface.DrawTexturedRect(5 * scale, 5 * scale, w - 10 * scale, h - 10 * scale)
        end
        ic.DoClick = function() 
            selectedIcon = path 
            LocalPlayer():EmitSound("gsouls/gsouls-select.mp3", 0, 100, 1)
        end
    end

    local pLevel = LocalPlayer():GetNWInt("GSoulsLevel", 1)

    -- Minimum Level Requirement
    local minLevelLabel = vgui.Create("DLabel", left)
    minLevelLabel:SetText("MINIMUM LEVEL REQUIREMENT")
    minLevelLabel:SetFont("SoulsStats")
    minLevelLabel:SetPos(30 * scale, 330 * scale) -- Moved down from 310
    minLevelLabel:SetTextColor(Color(150, 150, 150))
    minLevelLabel:SizeToContents()

    local minLevelSlider = vgui.Create("DNumSlider", left)
    minLevelSlider:SetPos(30 * scale, 355 * scale) -- Moved down from 335
    minLevelSlider:SetSize(left:GetWide() - 60 * scale, 40 * scale)
    minLevelSlider:SetText("")
    minLevelSlider:SetMin(1)
    minLevelSlider:SetMax(math.max(1, pLevel - 1))
    minLevelSlider:SetDecimals(0)
    minLevelSlider:SetValue(1)
    
    -- Style Slider
    minLevelSlider.Label:SetVisible(false)
    minLevelSlider.TextArea:SetVisible(false)
    function minLevelSlider.Slider:Paint(w, h)
        surface.SetDrawColor(50, 50, 50, 255)
        surface.DrawRect(0, h/2 - 1, w, 2)
    end
    function minLevelSlider.Slider.Knob:Paint(w, h)
        surface.SetDrawColor(230, 180, 60, 255)
        surface.DrawRect(w/2 - 2, 0, 4, h)
    end

    local minLevelVal = vgui.Create("DLabel", left)
    minLevelVal:SetFont("SoulsStats")
    minLevelVal:SetTextColor(Color(230, 180, 60))
    minLevelVal:SetPos(left:GetWide() - 60 * scale, 330 * scale) -- Moved down from 310
    minLevelVal:SetText("1")
    function minLevelVal:Think()
        self:SetText(math.floor(minLevelSlider:GetValue()))
        self:SizeToContents()
    end

    -- Maximum Level Requirement
    local maxLevelLabel = vgui.Create("DLabel", left)
    maxLevelLabel:SetText("MAXIMUM LEVEL REQUIREMENT")
    maxLevelLabel:SetFont("SoulsStats")
    maxLevelLabel:SetPos(30 * scale, 405 * scale) -- Moved down from 385
    maxLevelLabel:SetTextColor(Color(150, 150, 150))
    maxLevelLabel:SizeToContents()

    local maxLevelSlider = vgui.Create("DNumSlider", left)
    maxLevelSlider:SetPos(30 * scale, 430 * scale) -- Moved down from 410
    maxLevelSlider:SetSize(left:GetWide() - 60 * scale, 40 * scale)
    maxLevelSlider:SetText("")
    maxLevelSlider:SetMin(1)
    maxLevelSlider:SetMax(math.min(100, pLevel))
    maxLevelSlider:SetDecimals(0)
    maxLevelSlider:SetValue(math.min(100, pLevel))
    
    -- Style Slider
    maxLevelSlider.Label:SetVisible(false)
    maxLevelSlider.TextArea:SetVisible(false)
    function maxLevelSlider.Slider:Paint(w, h)
        surface.SetDrawColor(50, 50, 50, 255)
        surface.DrawRect(0, h/2 - 1, w, 2)
    end
    function maxLevelSlider.Slider.Knob:Paint(w, h)
        surface.SetDrawColor(230, 180, 60, 255)
        surface.DrawRect(w/2 - 2, 0, 4, h)
    end

    local maxLevelVal = vgui.Create("DLabel", left)
    maxLevelVal:SetFont("SoulsStats")
    maxLevelVal:SetTextColor(Color(230, 180, 60))
    maxLevelVal:SetPos(left:GetWide() - 60 * scale, 405 * scale) -- Moved down from 385
    maxLevelVal:SetText(tostring(math.min(100, pLevel)))
    function maxLevelVal:Think()
        self:SetText(math.floor(maxLevelSlider:GetValue()))
        self:SizeToContents()
    end

    local createBtn = CreateSoulsButton(left, "FOUND GUILD", function()
        net.Start("gsouls_guild_create")
            net.WriteString(nameEntry:GetValue())
            net.WriteString(selectedIcon)
            net.WriteInt(math.floor(minLevelSlider:GetValue()), 32)
            net.WriteInt(math.floor(maxLevelSlider:GetValue()), 32)
        net.SendToServer()
    end)
    createBtn:SetSize(left:GetWide() - 60 * scale, 45 * scale)
    createBtn:SetPos(30 * scale, h - 70 * scale)

    -- Right Panel: Invites
    local right = vgui.Create("DPanel", parent)
    right:SetSize(w * 0.48, h)
    right:SetPos(w * 0.52, 0)
    right.Paint = function(s, w, h)
        PaintSoulsFrame(s, w, h)
        draw.SimpleText("INVITATIONS", "SoulsMenu", 20 * scale, 20 * scale, Color(230, 180, 60))
    end

    local scroll = vgui.Create("DScrollPanel", right)
    scroll:SetPos(10 * scale, 60 * scale)
    scroll:SetSize(right:GetWide() - 20 * scale, h - 80 * scale)

    local list = vgui.Create("DListLayout", scroll)
    list:Dock(FILL)

    local hasInvites = false
    for id, data in pairs(GSouls.MyInvites or {}) do
        hasInvites = true
        local inv = list:Add("DPanel")
        inv:SetTall(70 * scale)
        inv:DockMargin(0, 0, 0, 10 * scale)
        inv.Paint = function(s, w, h)
            surface.SetDrawColor(255, 255, 255, 5)
            surface.DrawRect(0, 0, w, h)
            draw.SimpleText(data.name:upper(), "SoulsStats", 15 * scale, 15 * scale, Color(255, 255, 255))
            draw.SimpleText("FROM: " .. data.sender:upper(), "SoulsCopyright", 15 * scale, 40 * scale, Color(150, 150, 150))
        end

        local accept = CreateSoulsButton(inv, "JOIN", function()
            net.Start("gsouls_guild_accept")
                net.WriteString(id)
            net.SendToServer()
            GSouls.MyInvites[id] = nil
            self:OpenGuildMenu()
        end)
        accept:SetSize(80 * scale, 30 * scale)
        accept:SetPos(inv:GetWide() - 95 * scale, 20 * scale)
    end

    if not hasInvites then
        local empty = vgui.Create("DLabel", right)
        empty:SetText("NO PENDING INVITES")
        empty:SetFont("SoulsStats")
        empty:SetTextColor(Color(80, 80, 80))
        empty:SizeToContents()
        empty:SetPos(right:GetWide()/2 - empty:GetWide()/2, h/2)
    end
end

function GSouls:DrawGuildDashboard(parent)
    local w, h = parent:GetSize()
    local scale = ScrH() / 1080
    local guild = GSouls.MyGuild

    -- Left: Guild Info & Announcements
    local left = vgui.Create("DPanel", parent)
    left:SetSize(w * 0.48, h)
    left:SetPos(0, 0)
    left.Paint = function(s, w, h)
        PaintSoulsFrame(s, w, h)
    end

    local iconMat = Material(guild.icon, "smooth")
    local header = vgui.Create("DPanel", left)
    header:SetSize(left:GetWide(), 120 * scale) -- Increased height from 100 to 120
    header:SetPos(0, 0)
    header.Paint = function(s, w, h)
        surface.SetMaterial(iconMat)
        surface.SetDrawColor(255, 255, 255, 255)
        surface.DrawTexturedRect(20 * scale, 20 * scale, 60 * scale, 60 * scale)

        draw.SimpleText(guild.name:upper(), "SoulsGuildName", 100 * scale, 25 * scale, Color(230, 180, 60))
        draw.SimpleText("LEVEL REQ: " .. guild.levelMin .. " - " .. guild.levelMax, "SoulsCopyright", 100 * scale, 75 * scale, Color(150, 150, 150)) -- Lowered from 65 to 75
    end

    local annLabel = vgui.Create("DLabel", left)
    annLabel:SetText(guild.announcementTitle or "ANNOUNCEMENT")
    annLabel:SetFont("SoulsMenu")
    annLabel:SetTextColor(Color(150, 150, 150))
    annLabel:SetPos(20 * scale, 120 * scale)
    annLabel:SizeToContents()
    annLabel:SetMouseInputEnabled(true)

    -- Leader specific logic for double-click editing
    if guild.leader == LocalPlayer():SteamID64() then
        local titleEntry = vgui.Create("DTextEntry", left)
        titleEntry:SetPos(20 * scale, 120 * scale)
        titleEntry:SetSize(left:GetWide() * 0.6, 25 * scale)
        titleEntry:SetFont("SoulsMenu")
        titleEntry:SetText(guild.announcementTitle or "ANNOUNCEMENT")
        titleEntry:SetMaximumCharCount(32)
        titleEntry:SetVisible(false)
        titleEntry.Paint = function(s, w, h)
            surface.SetDrawColor(20, 20, 20, 200)
            surface.DrawRect(0, 0, w, h)
            surface.SetDrawColor(50, 50, 50, 255)
            surface.DrawOutlinedRect(0, 0, w, h, 1)
            s:DrawTextEntryText(Color(150, 150, 150), Color(230, 180, 60), Color(255, 255, 255))
        end

        local titleEntry = vgui.Create("DTextEntry", left)
        titleEntry:SetPos(20 * scale, 115 * scale)
        titleEntry:SetSize(left:GetWide() * 0.65, 35 * scale)
        titleEntry:SetFont("SoulsMenu")
        titleEntry:SetText(guild.announcementTitle or "ANNOUNCEMENT")
        titleEntry:SetMaximumCharCount(32)
        titleEntry:SetVisible(false)
        titleEntry.Paint = function(s, w, h)
            surface.SetDrawColor(20, 20, 20, 200)
            surface.DrawRect(0, 0, w, h)
            surface.SetDrawColor(50, 50, 50, 255)
            surface.DrawOutlinedRect(0, 0, w, h, 1)
            s:DrawTextEntryText(Color(150, 150, 150), Color(230, 180, 60), Color(255, 255, 255))
        end

        local annText = vgui.Create("DLabel", left)
        local wrapped = GSouls:WrapText(guild.announcement or "No announcement.", "SoulsStats", left:GetWide() - 40 * scale)
        annText:SetText(wrapped)
        annText:SetFont("SoulsStats")
        annText:SetTextColor(Color(200, 200, 200))
        annText:SetPos(25 * scale, 160 * scale)
        annText:SetSize(left:GetWide() - 50 * scale, h - 280 * scale) -- Extended to near bottom
        annText:SetContentAlignment(7)
        annText:SetMouseInputEnabled(true)
        annText:SetAutoStretchVertical(true)

        local annEntry = vgui.Create("DTextEntry", left)
        annEntry:SetPos(25 * scale, 160 * scale)
        annEntry:SetSize(left:GetWide() - 50 * scale, h - 280 * scale) -- Extended to near bottom
        annEntry:SetMultiline(true)
        annEntry:SetFont("SoulsStats")
        annEntry:SetText(guild.announcement or "")
        annEntry:SetMaximumCharCount(200)
        annEntry:SetVisible(false)
        annEntry.Paint = function(s, w, h)
            surface.SetDrawColor(20, 20, 20, 200)
            surface.DrawRect(0, 0, w, h)
            surface.SetDrawColor(50, 50, 50, 255)
            surface.DrawOutlinedRect(0, 0, w, h, 1)
            s:DrawTextEntryText(Color(200, 200, 200), Color(230, 180, 60), Color(255, 255, 255))
        end

        local updateBtn = CreateSoulsButton(left, "UPDATE", function()
            -- Save Title if visible
            if titleEntry:IsVisible() then
                net.Start("gsouls_guild_announcement_title")
                    net.WriteString(titleEntry:GetValue())
                net.SendToServer()
            end
            -- Save Announcement if visible
            if annEntry:IsVisible() then
                net.Start("gsouls_guild_announcement")
                    net.WriteString(annEntry:GetValue())
                net.SendToServer()
            end
            
            titleEntry:SetVisible(false)
            annLabel:SetVisible(true)
            annEntry:SetVisible(false)
            annText:SetVisible(true)
        end, true)
        updateBtn:SetSize(140 * scale, 30 * scale)
        updateBtn:SetPos(left:GetWide() - 160 * scale, 117 * scale)
        updateBtn:SetVisible(false)

        annLabel.DoDoubleClick = function()
            annLabel:SetVisible(false)
            titleEntry:SetVisible(true)
            updateBtn:SetVisible(true)
            titleEntry:RequestFocus()
        end

        annText.DoDoubleClick = function()
            annText:SetVisible(false)
            annEntry:SetVisible(true)
            updateBtn:SetVisible(true)
            annEntry:RequestFocus()
        end
    else
        local annText = vgui.Create("DLabel", left)
        local wrapped = GSouls:WrapText(guild.announcement or "No announcement.", "SoulsStats", left:GetWide() - 40 * scale)
        annText:SetText(wrapped)
        annText:SetFont("SoulsStats")
        annText:SetTextColor(Color(200, 200, 200))
        annText:SetPos(25 * scale, 160 * scale)
        annText:SetSize(left:GetWide() - 50 * scale, 200 * scale)
        annText:SetContentAlignment(7)
        annText:SetAutoStretchVertical(true)
    end

    if guild.leader == LocalPlayer():SteamID64() then
        local leaveBtn = CreateSoulsButton(left, "LEAVE GUILD", function()
            GSouls:ShowConfirmation("LEAVE GUILD?", "As the Leader, leaving will DISBAND the guild and remove all members. Are you sure?", function()
                net.Start("gsouls_guild_leave")
                net.SendToServer()
            end)
        end)
        leaveBtn:SetSize(left:GetWide() - 60 * scale, 35 * scale)
        leaveBtn:SetPos(30 * scale, h - 70 * scale)
    else
        local leaveBtn = CreateSoulsButton(left, "LEAVE GUILD", function()
            GSouls:ShowConfirmation("LEAVE GUILD?", "Are you sure you want to leave " .. guild.name .. "?", function()
                net.Start("gsouls_guild_leave")
                net.SendToServer()
            end)
        end)
        leaveBtn:SetSize(left:GetWide() - 60 * scale, 35 * scale)
        leaveBtn:SetPos(30 * scale, h - 70 * scale)
    end

    -- Right: Members List
    local right = vgui.Create("DPanel", parent)
    right:SetSize(w * 0.48, h)
    right:SetPos(w * 0.52, 0)
    right.Paint = function(s, w, h)
        PaintSoulsFrame(s, w, h)
        draw.SimpleText("MEMBERS", "SoulsMenu", 20 * scale, 20 * scale, Color(230, 180, 60))
    end

    if guild.leader == LocalPlayer():SteamID64() then
        local inviteBtn = CreateSoulsButton(right, "INVITE PLAYERS", function()
            self:OpenPlayerInviteMenu()
        end, true)
        inviteBtn:SetSize(260 * scale, 35 * scale)
        inviteBtn:SetPos(right:GetWide() - 280 * scale, 15 * scale)
    end

    local scroll = vgui.Create("DScrollPanel", right)
    scroll:SetPos(10 * scale, 60 * scale)
    scroll:SetSize(right:GetWide() - 20 * scale, h - 80 * scale)

    local list = vgui.Create("DListLayout", scroll)
    list:Dock(FILL)

    for sid, data in pairs(guild.members) do
        local mPanel = list:Add("DPanel")
        mPanel:SetTall(45 * scale)
        mPanel:DockMargin(0, 0, 0, 5 * scale)
        mPanel.Paint = function(s, w, h)
            surface.SetDrawColor(255, 255, 255, 5)
            surface.DrawRect(0, 0, w, h)
            
            draw.SimpleText(data.name:upper(), "SoulsStats", 15 * scale, h/2, Color(255, 255, 255), TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
            
            -- If leader is looking at someone else, don't draw rank text where the kick button will be
            if guild.leader != LocalPlayer():SteamID64() or sid == LocalPlayer():SteamID64() then
                draw.SimpleText(data.rank:upper(), "SoulsCopyright", w - 15 * scale, h/2, Color(150, 130, 80), TEXT_ALIGN_RIGHT, TEXT_ALIGN_CENTER)
            end
        end

        -- Leader can kick members (but not themselves)
        if guild.leader == LocalPlayer():SteamID64() and sid != LocalPlayer():SteamID64() then
            local kickBtn = CreateSoulsButton(mPanel, "KICK", function()
                GSouls:ShowConfirmation("KICK PLAYER?", "Are you sure you want to kick " .. data.name .. " from the guild?", function()
                    net.Start("gsouls_guild_kick")
                        net.WriteString(sid)
                    net.SendToServer()
                end)
            end, true)
            kickBtn:SetSize(60 * scale, 25 * scale)
            kickBtn:SetPos(w * 0.48 - 75 * scale, 10 * scale) -- Align to right side of member panel
        end
    end
end

function GSouls:OpenPlayerInviteMenu()
    local scrW, scrH = ScrW(), ScrH()
    local scale = scrH / 1080
    
    local overlay = vgui.Create("DPanel")
    overlay:SetSize(scrW, scrH)
    overlay:SetAlpha(0)
    overlay:AlphaTo(255, 0.2, 0)
    overlay:MakePopup()
    overlay:SetZPos(100)
    
    function overlay:Paint(w, h)
        local alphaFrac = self:GetAlpha() / 255
        surface.SetDrawColor(0, 0, 0, 220 * alphaFrac)
        surface.DrawRect(0, 0, w, h)
    end

    local w, h = 400 * scale, 500 * scale
    local frame = vgui.Create("DFrame", overlay)
    frame:SetSize(w, h)
    frame:Center()
    frame:SetTitle("")
    frame:SetDraggable(false)
    frame:ShowCloseButton(false)
    
    frame.Paint = function(s, w, h)
        PaintSoulsFrame(s, w, h, s:GetAlpha())
        local alphaFrac = s:GetAlpha() / 255
        draw.SimpleText("INVITE PLAYERS", "SoulsMenu", 20 * scale, 20 * scale, Color(230, 180, 60, 255 * alphaFrac))
    end

    -- Allow F4 to close the menu
    frame.Think = function(s)
        if input.IsKeyDown(KEY_F4) then
            local curTime = CurTime()
            if (GSouls.LastGuildMenuToggle or 0) + 0.5 < curTime then
                GSouls.LastGuildMenuToggle = curTime
                LocalPlayer():EmitSound("gsouls/gsouls-return.mp3", 0, 100, 1)
                
                -- Close parent if open
                if IsValid(GSouls.GuildMenuFrame) then
                    GSouls.GuildMenuFrame:AlphaTo(0, 0.2, 0, function()
                        if IsValid(GSouls.GuildMenuFrame) then GSouls.GuildMenuFrame:Remove() end
                        GSouls.GuildMenuFrame = nil
                    end)
                end
                
                overlay:AlphaTo(0, 0.2, 0, function()
                    if IsValid(overlay) then overlay:Remove() end
                end)
            end
        end
    end

    local scroll = vgui.Create("DScrollPanel", frame)
    scroll:SetPos(10 * scale, 60 * scale)
    scroll:SetSize(w - 20 * scale, h - 130 * scale)

    local list = vgui.Create("DListLayout", scroll)
    list:Dock(FILL)

    local players = player.GetAll()
    local hasPlayers = false

    for _, p in ipairs(players) do
        if p == LocalPlayer() then continue end
        hasPlayers = true

        local pPanel = list:Add("DPanel")
        pPanel:SetTall(50 * scale)
        pPanel:DockMargin(0, 0, 0, 5 * scale)
        pPanel.Paint = function(s, w, h)
            surface.SetDrawColor(255, 255, 255, 5)
            surface.DrawRect(0, 0, w, h)
            draw.SimpleText(p:Nick():upper(), "SoulsStats", 10 * scale, h/2, Color(200, 200, 200), TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
        end

        local invBtn = CreateSoulsButton(pPanel, "INVITE", function()
            net.Start("gsouls_guild_invite")
                net.WriteEntity(p)
            net.SendToServer()
            LocalPlayer():ChatPrint("Sent invite to " .. p:Nick())
        end, true)
        invBtn:SetSize(80 * scale, 25 * scale)
        invBtn:SetPos(pPanel:GetWide() - 90 * scale, 12.5 * scale)
    end

    if not hasPlayers then
        local empty = vgui.Create("DLabel", frame)
        empty:SetText("NO PLAYERS ONLINE")
        empty:SetFont("SoulsStats")
        empty:SetTextColor(Color(80, 80, 80))
        empty:SizeToContents()
        empty:SetPos(w/2 - empty:GetWide()/2, h/2 - 20 * scale)
    end

    local closeBtn = CreateSoulsButton(frame, "BACK", function()
        overlay:AlphaTo(0, 0.2, 0, function()
            if IsValid(overlay) then overlay:Remove() end
        end)
    end)
    closeBtn:SetSize(w - 40 * scale, 40 * scale)
    closeBtn:SetPos(20 * scale, h - 60 * scale)
end
