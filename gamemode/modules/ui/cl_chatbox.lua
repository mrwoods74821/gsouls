GSouls = GSouls or {}
GSouls.Chat = GSouls.Chat or {}

-- 1. Fonts
surface.CreateFont("SoulsChatText", {
    font = "OptimusPrinceps",
    size = ScreenScale(7),
    weight = 500,
    antialias = true,
})

surface.CreateFont("SoulsChatTab", {
    font = "OptimusPrinceps",
    size = ScreenScale(5),
    weight = 500,
    antialias = true,
})

surface.CreateFont("SoulsChatInput", {
    font = "OptimusPrinceps",
    size = ScreenScale(7),
    weight = 500,
    antialias = true,
})

-- 2. Variables
local CHAT_WIDTH = ScreenScale(180)
local CHAT_HEIGHT = ScreenScale(80)
local SIDEBAR_WIDTH = ScreenScale(35)

GSouls.Chat.Visible = false
GSouls.Chat.History = {}
GSouls.Chat.Channels = {
    { id = "global", name = "GLOBAL", color = Color(200, 200, 200) },
    { id = "local", name = "LOCAL", color = Color(100, 200, 100) },
    { id = "guild", name = "GUILD", color = Color(100, 150, 255) },
    { id = "command", name = "COMMAND", color = Color(230, 180, 60) },
}
GSouls.Chat.ActiveChannel = "global"

-- 3. UI Implementation
function GSouls.Chat:CreateUI()
    if IsValid(self.Frame) then return end

    local scrW, scrH = ScrW(), ScrH()
    local scale = scrH / 1080

    self.Frame = vgui.Create("EditablePanel")
    self.Frame:SetSize(CHAT_WIDTH, CHAT_HEIGHT)
    self.Frame:SetPos(0, scrH - CHAT_HEIGHT - ScreenScale(180))
    
    self.Frame:SetAlpha(0)
    
    function self.Frame:Paint(w, h)
        if not GSouls.Chat.Visible then return end
        
        -- Dark Inner Background
        surface.SetDrawColor(10, 10, 10, 220)
        surface.DrawRect(0, 0, w, h)
        
        -- Frame/Border (Stone-ish)
        surface.SetDrawColor(50, 50, 50, 255)
        surface.DrawOutlinedRect(0, 0, w, h, 2)
        
        -- Corner highlights
        local cornerSize = 10 * scale
        surface.SetDrawColor(80, 80, 80, 255)
        surface.DrawRect(0, 0, cornerSize, 2)
        surface.DrawRect(0, 0, 2, cornerSize)
        surface.DrawRect(w - cornerSize, 0, cornerSize, 2)
        surface.DrawRect(w - 2, 0, 2, cornerSize)
        surface.DrawRect(0, h - 2, cornerSize, 2)
        surface.DrawRect(0, h - cornerSize, 2, cornerSize)
        surface.DrawRect(w - cornerSize, h - 2, cornerSize, 2)
        surface.DrawRect(w - 2, h - cornerSize, 2, cornerSize)
    end

    -- Sidebar for Channels
    self.Sidebar = vgui.Create("DPanel", self.Frame)
    self.Sidebar:SetSize(SIDEBAR_WIDTH, CHAT_HEIGHT)
    self.Sidebar:Dock(LEFT)
    function self.Sidebar:Paint(w, h)
        if not GSouls.Chat.Visible then return end
        surface.SetDrawColor(20, 20, 20, 150)
        surface.DrawRect(0, 0, w, h)
        surface.SetDrawColor(50, 50, 50, 255)
        surface.DrawRect(w - 2, 0, 2, h)
    end

    self.ChannelButtons = {}
    for i, chan in ipairs(self.Channels) do
        local btn = vgui.Create("DButton", self.Sidebar)
        btn:SetText("")
        btn:Dock(TOP)
        btn:SetTall(CHAT_HEIGHT / #self.Channels)
        
        btn.Channel = chan.id
        btn.Color = chan.color
        btn.Name = chan.name

        function btn:Paint(w, h)
            if not GSouls.Chat.Visible then return end
            local isActive = GSouls.Chat.ActiveChannel == self.Channel
            local hovered = self:IsHovered()
            
            if isActive then
                surface.SetDrawColor(235, 120, 30, 40)
                surface.DrawRect(0, 0, w, h)
                surface.SetDrawColor(235, 120, 30, 200)
                surface.DrawRect(0, 0, 4, h)
            elseif hovered then
                surface.SetDrawColor(255, 255, 255, 5)
                surface.DrawRect(0, 0, w, h)
            end

            local textColor = isActive and Color(230, 180, 60) or Color(150, 150, 150)
            if hovered and not isActive then textColor = Color(200, 200, 200) end
            
            draw.SimpleText(self.Name, "SoulsChatTab", w/2, h/2, textColor, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        end

        function btn:OnCursorEntered()
            LocalPlayer():EmitSound("gsouls/gsouls-rollover.mp3", 0, 100, 0.4)
        end

        btn.DoClick = function(s)
            GSouls.Chat.ActiveChannel = s.Channel
            LocalPlayer():EmitSound("gsouls/gsouls-select.mp3", 0, 100, 0.5)
            self:FilterChat()
            
            -- Re-focus the input so Escape and typing still work
            if IsValid(self.Input) then
                self.Input:RequestFocus()
            end
        end
        
        self.ChannelButtons[chan.id] = btn
    end

    -- Chat Area
    self.ChatArea = vgui.Create("DPanel", self.Frame)
    self.ChatArea:Dock(FILL)
    function self.ChatArea:Paint(w, h) end

    -- Text History
    self.Scroll = vgui.Create("DScrollPanel", self.ChatArea)
    self.Scroll:Dock(FILL)
    self.Scroll:DockMargin(10, 10, 10, 5)

    local sbar = self.Scroll:GetVBar()
    function sbar:Paint(w, h) end
    function sbar.btnUp:Paint(w, h) end
    function sbar.btnDown:Paint(w, h) end
    function sbar.btnGrip:Paint(w, h)
        surface.SetDrawColor(100, 100, 100, 50)
        surface.DrawRect(w * 0.4, 0, w * 0.2, h)
    end

    self.TextList = vgui.Create("DListLayout", self.Scroll)
    self.TextList:Dock(TOP)
    self.TextList:SetWide(CHAT_WIDTH - SIDEBAR_WIDTH - 20)

    -- Input Area
    self.InputPanel = vgui.Create("DPanel", self.ChatArea)
    self.InputPanel:SetTall(ScreenScale(15))
    self.InputPanel:Dock(BOTTOM)
    self.InputPanel:DockMargin(10, 0, 10, 10)
    function self.InputPanel:Paint(w, h)
        if not GSouls.Chat.Visible then return end
        surface.SetDrawColor(0, 0, 0, 150)
        surface.DrawRect(0, 0, w, h)
        surface.SetDrawColor(50, 50, 50, 255)
        surface.DrawOutlinedRect(0, 0, w, h, 1)
    end

    self.Input = vgui.Create("DTextEntry", self.InputPanel)
    self.Input:Dock(FILL)
    self.Input:DockMargin(5, 0, 5, 0)
    self.Input:SetFont("SoulsChatInput")
    self.Input:SetDrawBackground(false)
    self.Input:SetTextColor(Color(230, 180, 60))
    self.Input:SetCursorColor(Color(230, 180, 60))
    self.Input:SetHistoryEnabled(true)
    self.Input:SetUpdateOnType(true)
    
    -- IMPORTANT: Prevent Enter from closing the panel automatically
    self.Input:SetEnterAllowed(true) 

    function self.Input:PaintOver(w, h)
        if not GSouls.Chat.Visible then self:SetText("") return end
    end

    self.Input.OnEnter = function(s)
        local text = s:GetText()
        if text and text ~= "" then
            -- Handle command restriction
            if text:sub(1,1) == "/" and GSouls.Chat.ActiveChannel ~= "command" then
                self:AddMessage({ Color(150, 150, 150), "Commands are only allowed in the Command section." }, "system")
                s:SetText("")
                return
            end

            net.Start("gsouls_chat_send")
                net.WriteString(text)
                net.WriteString(GSouls.Chat.ActiveChannel)
            net.SendToServer()
        end
        s:SetText("")
    end

    self.Input.OnKeyCodeTyped = function(s, code)
        if code == KEY_ENTER or code == KEY_PAD_ENTER then
            s:OnEnter()
            return true 
        elseif code == KEY_ESCAPE then
            self:Close()
            return true
        end
    end
end

function GSouls.Chat:AddMessage(parts, channel)
    channel = channel or "global"
    local timestamp = os.date("%H:%M")
    
    table.insert(self.History, { parts = parts, channel = channel, time = CurTime(), timestamp = timestamp })
    if #self.History > 100 then table.remove(self.History, 1) end

    if IsValid(self.Frame) then
        self:FilterChat()
        
        -- Show chat briefly if hidden
        if not self.Visible then
            self.Frame:Stop()
            self.Frame:AlphaTo(255, 0.2, 0)
            timer.Create("GSoulsChatFade", 10, 1, function()
                if IsValid(self.Frame) and not self.Visible then
                    self.Frame:AlphaTo(0, 1, 0)
                end
            end)
        end
    end
end

net.Receive("gsouls_chat_message", function()
    local ply = net.ReadEntity()
    local text = net.ReadString()
    local channel = net.ReadString()
    
    if IsValid(ply) then
        local color = team.GetColor(ply:Team())
        GSouls.Chat:AddMessage({ color, ply:Nick(), Color(255, 255, 255), ": " .. text }, channel)
    else
        -- System Message (ply is NULL)
        GSouls.Chat:AddMessage({ Color(150, 150, 150), text }, channel)
    end
end)

function GSouls.Chat:FilterChat()
    if not IsValid(self.TextList) then return end
    self.TextList:Clear()

    local chatWide = self.TextList:GetWide()
    if chatWide <= 0 then chatWide = CHAT_WIDTH - SIDEBAR_WIDTH - 20 end

    for _, msg in ipairs(self.History) do
        if self.ActiveChannel == "global" or msg.channel == self.ActiveChannel or msg.channel == "system" then
            local panel = self.TextList:Add("DPanel")
            panel:SetWide(chatWide)
            panel:SetPaintBackground(false)
            
            local markupStr = "<font=SoulsChatText>"
            
            -- Add Timestamp
            if msg.timestamp then
                markupStr = markupStr .. string.format("<color=150,150,150>[%s] </color>", msg.timestamp)
            end

            for _, p in ipairs(msg.parts) do
                if IsColor(p) then
                    markupStr = markupStr .. string.format("<color=%d,%d,%d,%d>", p.r, p.g, p.b, p.a)
                elseif isstring(p) or isnumber(p) then
                    local safeText = tostring(p):gsub("<", "&lt;"):gsub(">", "&gt;")
                    markupStr = markupStr .. safeText
                elseif IsValid(p) and p:IsPlayer() then
                    local col = team.GetColor(p:Team())
                    local safeNick = p:Nick():gsub("<", "&lt;"):gsub(">", "&gt;")
                    markupStr = markupStr .. string.format("<color=%d,%d,%d,%d>%s</color>", col.r, col.g, col.b, col.a, safeNick)
                end
            end
            markupStr = markupStr .. "</font>"
            
            local parsed = markup.Parse(markupStr, chatWide - 10)
            panel:SetTall(parsed:GetHeight() + 2)
            
            function panel:Paint(w, h)
                parsed:Draw(0, 0)
            end
        end
    end

    self.TextList:InvalidateLayout(true)
    
    timer.Simple(0.05, function()
        if IsValid(self.Scroll) then 
            local canvas = self.Scroll:GetCanvas()
            if IsValid(canvas) then
                self.Scroll:GetVBar():SetScroll(canvas:GetTall())
            end
        end
    end)
end

function GSouls.Chat:Open()
    if not IsValid(self.Frame) then self:CreateUI() end
    
    timer.Remove("GSoulsChatFade")
    self.Visible = true
    self.Frame:Stop()
    self.Frame:AlphaTo(255, 0.15, 0)
    self.Frame:SetMouseInputEnabled(true)
    self.Frame:SetKeyboardInputEnabled(true)
    self.Frame:MakePopup()
    
    -- Force focus on the input
    self.Input:SetEnabled(true)
    self.Input:RequestFocus()
    self.Input:SetText("") -- Clear any leftover text
    
    LocalPlayer():EmitSound("gsouls/gsouls-select.mp3", 0, 100, 0.5)
    hook.Run("StartChat")
end

function GSouls.Chat:Close()
    if not IsValid(self.Frame) or not self.Visible then return end
    
    self.Visible = false
    self.LastClosedTime = RealTime()
    self.Frame:Stop()
    self.Frame:AlphaTo(0, 0.15, 0, function()
        if IsValid(self.Frame) and not self.Visible then
            self.Frame:SetMouseInputEnabled(false)
            self.Frame:SetKeyboardInputEnabled(false)
            self.Frame:KillFocus()
        end
    end)
    
    LocalPlayer():EmitSound("gsouls/gsouls-return.mp3", 0, 100, 0.5)
    hook.Run("FinishChat")
end

-- 4. Overrides and Hooks
local oldChatAddText = chat.AddText
function chat.AddText(...)
    local args = {...}
    GSouls.Chat:AddMessage(args, "global")
    -- We still call the old one for console logging
    oldChatAddText(...)
end

hook.Add("PlayerBindPress", "GSouls_ChatBinds", function(ply, bind, pressed)
    if not pressed then return end

    if bind == "messagemode" then
        GSouls.Chat:Open()
        return true
    end
    
    if bind == "messagemode2" then
        GSouls.Chat.ActiveChannel = "local"
        GSouls.Chat:Open()
        return true
    end
end)

-- Prevent default chat from showing up at all
hook.Add("HUDShouldDraw", "GSouls_HideChat", function(name)
    if name == "CHudChat" then return false end
end)

-- Auto-create UI on load
timer.Simple(1, function()
    GSouls.Chat:CreateUI()
end)
