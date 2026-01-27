GSouls = GSouls or {}

-- Custom fonts for Tab Menu
surface.CreateFont("SoulsTabTitle", {
    font = "Adobe Garamond Pro",
    size = ScreenScale(20),
    weight = 500,
    antialias = true,
})

surface.CreateFont("SoulsTabHeader", {
    font = "Adobe Garamond Pro",
    size = ScreenScale(14),
    weight = 500,
    antialias = true,
})

surface.CreateFont("SoulsTabStatLabel", {
    font = "Adobe Garamond Pro",
    size = ScreenScale(10),
    weight = 500,
    antialias = true,
})

surface.CreateFont("SoulsTabStatVal", {
    font = "Adobe Garamond Pro",
    size = ScreenScale(10),
    weight = 500,
    antialias = true,
})

surface.CreateFont("SoulsTabSmall", {
    font = "Adobe Garamond Pro",
    size = ScreenScale(7),
    weight = 400,
    antialias = true,
})

GSouls.TabMenu = nil
local currentTab = "inventory"
local _nextToggle = 0

-- Assets
local btnMat = Material("gsouls/gsouls-button.png", "smooth")
local itemMat = Material("gsouls/gsouls-item.png", "smooth")
local goldCol = Color(230, 180, 60)
local silverCol = Color(150, 150, 150)
local hoverCol = Color(235, 120, 30)
local lineCol = Color(60, 60, 60, 255)

local function CreateTabMenu()
    if IsValid(GSouls.TabMenu) then GSouls.TabMenu:Remove() end

    local scrW, scrH = ScrW(), ScrH()
    local scale = scrH / 1080
    
    GSouls.TabMenu = vgui.Create("DFrame")
    GSouls.TabMenu:SetSize(scrW * 0.85, scrH * 0.85)
    GSouls.TabMenu:Center()
    GSouls.TabMenu:SetTitle("")
    GSouls.TabMenu:ShowCloseButton(false)
    GSouls.TabMenu:SetDraggable(false)
    GSouls.TabMenu:MakePopup()
    
    -- Fade In
    GSouls.TabMenu:SetAlpha(0)
    GSouls.TabMenu:AlphaTo(255, 0.2, 0)
    
    GSouls.TabMenu._NextTabPress = CurTime() + 0.5
    
    function GSouls.TabMenu:Paint(w, h)
        surface.SetDrawColor(5, 5, 5, 250)
        surface.DrawRect(0, 0, w, h)
        surface.SetDrawColor(20, 20, 20, 255)
        surface.DrawRect(0, 0, w, 60 * scale)
        surface.SetDrawColor(15, 15, 15, 200)
        surface.DrawRect(0, 60 * scale, w, h - 60 * scale)
        surface.SetDrawColor(lineCol)
        surface.DrawRect(0, 60 * scale, w, 2)
        surface.DrawRect(0, h - 50 * scale, w, 2)
        surface.SetDrawColor(80, 80, 80, 255)
        local cs = 20 * scale
        surface.DrawRect(0, 0, cs, 2)
        surface.DrawRect(0, 0, 2, cs)
        surface.DrawRect(w - cs, 0, cs, 2)
        surface.DrawRect(w - 2, 0, 2, cs)
        surface.DrawRect(0, h - cs, 2, cs)
        surface.DrawRect(0, h - 2, cs, 2)
        surface.DrawRect(w - 2, h - cs, 2, cs)
        surface.DrawRect(w - cs, h - 2, cs, 2)
        surface.SetDrawColor(30, 30, 30, 40)
        for i = 0, h, 40 * scale do
            surface.DrawRect(0, i, w, 1)
        end
        local title = "INVENTORY"
        if currentTab == "status" then title = "PLAYER STATUS"
        elseif currentTab == "scoreboard" then title = "WORLD STATUS" end
        draw.SimpleText(title, "SoulsTabTitle", 40 * scale, 30 * scale, silverCol, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
    end

    local mainContent = vgui.Create("DPanel", GSouls.TabMenu)
    mainContent:SetPos(0, 62 * scale)
    mainContent:SetSize(GSouls.TabMenu:GetWide(), GSouls.TabMenu:GetTall() - 112 * scale)
    mainContent:SetPaintBackground(false)
    GSouls.TabMenu.Content = mainContent

    local footer = vgui.Create("DPanel", GSouls.TabMenu)
    footer:SetPos(0, GSouls.TabMenu:GetTall() - 50 * scale)
    footer:SetSize(GSouls.TabMenu:GetWide(), 50 * scale)
    footer:SetPaintBackground(false)

    local function CreateTabButton(text, tabId)
        local btn = vgui.Create("DButton", footer)
        btn:SetText("")
        btn:Dock(LEFT)
        btn:SetWide(200 * scale)
        btn:DockMargin(40 * scale, 5 * scale, 0, 5 * scale)
        function btn:Paint(w, h)
            local isActive = currentTab == tabId
            local hovered = self:IsHovered()
            local col = (isActive or hovered) and goldCol or silverCol
            if isActive or hovered then
                surface.SetMaterial(btnMat)
                surface.SetDrawColor(hoverCol.r, hoverCol.g, hoverCol.b, isActive and 180 or 100)
                local idealW = math.max(w, 350 * scale)
                surface.DrawTexturedRect(w/2 - idealW/2, 0, idealW, h)
                for i = 1, 2 do
                    draw.SimpleText(text:upper(), "SoulsTabSmall", w/2, h/2, Color(col.r, col.g, col.b, 20 / i), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
                end
            end
            draw.SimpleText(text:upper(), "SoulsTabSmall", w/2, h/2, col, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        end
        function btn:OnCursorEntered() LocalPlayer():EmitSound("gsouls/gsouls-rollover.mp3", 0, 100, 1) end
        btn.DoClick = function()
            if currentTab == tabId then return end
            currentTab = tabId
            LocalPlayer():EmitSound("gsouls/gsouls-select.mp3", 0, 100, 1)
            GSouls.TabMenu:SwitchTab(tabId)
        end
        return btn
    end

    CreateTabButton("Inventory", "inventory")
    CreateTabButton("Status", "status")
    CreateTabButton("Scoreboard", "scoreboard")

    local hint = vgui.Create("DLabel", footer)
    hint:SetText("CLOSE: TAB")
    hint:SetFont("SoulsTabSmall")
    hint:SetTextColor(Color(100, 100, 100))
    hint:Dock(RIGHT)
    hint:DockMargin(0, 0, 40 * scale, 0)
    hint:SizeToContents()

    function GSouls.TabMenu:SwitchTab(tabId)
        self.Content:Clear()
        if tabId == "inventory" then GSouls:CreateInventoryView(self.Content)
        elseif tabId == "status" then GSouls:CreateStatusView(self.Content)
        elseif tabId == "scoreboard" then GSouls:CreateScoreboardView(self.Content) end
    end
    GSouls.TabMenu:SwitchTab(currentTab)
end

function GSouls:CreateInventoryView(parent)
    local scrW, scrH = ScrW(), ScrH()
    local scale = scrH / 1080
    
    local contentSplit = vgui.Create("DPanel", parent)
    contentSplit:Dock(FILL)
    contentSplit:DockMargin(40 * scale, 10 * scale, 40 * scale, 10 * scale)
    contentSplit:SetPaintBackground(false)

    local statusArea = vgui.Create("DPanel", contentSplit)
    statusArea:Dock(RIGHT)
    statusArea:SetWide(parent:GetWide() * 0.38)
    statusArea:DockMargin(30 * scale, 0, 0, 0)
    
    function statusArea:Paint(w, h)
        local alpha = parent:GetParent():GetAlpha() / 255
        surface.SetDrawColor(8, 8, 8, 250 * alpha)
        surface.DrawRect(0, 0, w, h)
        surface.SetDrawColor(45, 45, 45, 255 * alpha)
        surface.DrawOutlinedRect(0, 0, w, h, 1)
        local cs = 15 * scale
        surface.SetDrawColor(70, 70, 70, 255 * alpha)
        surface.DrawRect(0, 0, cs, 2)
        surface.DrawRect(0, 0, 2, cs)
        surface.DrawRect(w - cs, 0, cs, 2)
        surface.DrawRect(w - 2, 0, 2, cs)
        surface.DrawRect(0, h - 2, cs, 2)
        surface.DrawRect(0, h - cs, 2, cs)
        surface.DrawRect(w - cs, h - 2, cs, 2)
        surface.DrawRect(w - 2, h - cs, 2, cs)
    end

    local statsScroll = vgui.Create("DScrollPanel", statusArea)
    statsScroll:Dock(FILL)
    statsScroll:DockMargin(10 * scale, 10 * scale, 10 * scale, 10 * scale)
    local sbar = statsScroll:GetVBar()
    function sbar:Paint() end
    function sbar.btnUp:Paint() end
    function sbar.btnDown:Paint() end
    function sbar.btnGrip:Paint() end

    local function CreateSectionHeader(p, text)
        local header = p:Add("DPanel")
        header:Dock(TOP)
        header:SetTall(40 * scale)
        header:DockMargin(0, 5 * scale, 0, 5 * scale)
        function header:Paint(w, h)
            draw.SimpleText(text:upper(), "SoulsTabHeader", 15 * scale, h/2, goldCol, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
            surface.SetDrawColor(goldCol.r, goldCol.g, goldCol.b, 50)
            surface.DrawRect(15 * scale, h - 2, w - 30 * scale, 1)
        end
    end

    local function CreateStatRow(p, label, value, color)
        local row = p:Add("DPanel")
        row:Dock(TOP)
        row:SetTall(24 * scale)
        row:SetPaintBackground(false)
        local lbl = vgui.Create("DLabel", row)
        lbl:SetText(label)
        lbl:SetFont("SoulsTabStatLabel")
        lbl:SetTextColor(silverCol)
        lbl:Dock(LEFT)
        lbl:SizeToContents()
        lbl:DockMargin(25 * scale, 0, 0, 0)
        local val = vgui.Create("DLabel", row)
        val:SetText(tostring(value))
        val:SetFont("SoulsTabStatVal")
        val:SetTextColor(color or goldCol)
        val:Dock(RIGHT)
        val:DockMargin(0, 0, 25 * scale, 0)
        val:SizeToContents()
    end

    local classID = LocalPlayer():GetNWString("GSoulsClass", "")
    local classData = GSouls:GetClass(classID)
    local stats = GSouls:GetPlayerStats(LocalPlayer())
    local currentStamina = LocalPlayer():GetNW2Float("GSouls_Stamina", stats.Stamina)
    if IsValid(LocalPlayer():GetNW2Entity("DrGBasePossessing")) then
        currentStamina = LocalPlayer():GetNW2Entity("DrGBasePossessing"):GetNW2Float("Stamina", currentStamina)
    end

    CreateSectionHeader(statsScroll, "Player")
    CreateStatRow(statsScroll, "Level", LocalPlayer():GetNWInt("GSoulsLevel", 1))
    CreateStatRow(statsScroll, "Souls", string.Comma(LocalPlayer():GetNWInt("GSoulsSouls", 0)))
    CreateStatRow(statsScroll, "Class", classData and classData.Name or "None")
    CreateStatRow(statsScroll, "Experience", string.Comma(LocalPlayer():GetNWInt("GSoulsXP", 0)))
    CreateSectionHeader(statsScroll, "Vitals")
    CreateStatRow(statsScroll, "Health (HP)", LocalPlayer():Health() .. " / " .. LocalPlayer():GetMaxHealth(), Color(255, 80, 80))
    CreateStatRow(statsScroll, "Stamina", math.floor(currentStamina) .. " / " .. stats.Stamina, Color(80, 255, 80))
    CreateStatRow(statsScroll, "Estus Flasks", LocalPlayer():GetNWInt("GSoulsEstus", 2), Color(100, 200, 255))
    CreateSectionHeader(statsScroll, "Attributes")
    for _, attr in ipairs(GSouls.Attributes) do CreateStatRow(statsScroll, attr, LocalPlayer():GetNWInt("GSoulsAttr_" .. attr, 10)) end

    local leftArea = vgui.Create("DPanel", contentSplit)
    leftArea:Dock(FILL)
    leftArea:SetPaintBackground(false)

    local infoPanel = vgui.Create("DPanel", leftArea)
    infoPanel:Dock(BOTTOM)
    infoPanel:SetTall(80 * scale)
    infoPanel:SetPaintBackground(false)

    local itemNameLabel = vgui.Create("DLabel", infoPanel)
    itemNameLabel:SetText("EQUIPMENT")
    itemNameLabel:SetFont("SoulsTabHeader")
    itemNameLabel:SetTextColor(silverCol)
    itemNameLabel:Dock(TOP)
    itemNameLabel:SetTall(35 * scale)
    itemNameLabel:DockMargin(0, 5 * scale, 0, 0)

    local itemTypeLabel = vgui.Create("DLabel", infoPanel)
    itemTypeLabel:SetText("SELECT AN ITEM SLOT")
    itemTypeLabel:SetFont("SoulsTabSmall")
    itemTypeLabel:SetTextColor(Color(100, 100, 100))
    itemTypeLabel:Dock(TOP)
    itemTypeLabel:SetTall(20 * scale)
    itemTypeLabel:DockMargin(0, 2 * scale, 0, 0)

    local function CreateEquipSlot(p, name, x, y, w, h, category)
        local slot = vgui.Create("DPanel", p)
        slot:SetSize(w, h)
        slot:SetPos(x, y)
        function slot:Paint(w, h)
            local hovered = self:IsHovered()
            local alpha = parent:GetParent():GetAlpha() / 255
            if hovered then
                surface.SetDrawColor(180, 60, 40, 100 * alpha)
                surface.DrawRect(0, 0, w, h)
                surface.SetDrawColor(180, 60, 40, 255 * alpha)
                surface.DrawOutlinedRect(0, 0, w, h, 2)
            else
                surface.SetDrawColor(12, 12, 12, 230 * alpha)
                surface.DrawRect(0, 0, w, h)
                surface.SetDrawColor(40, 40, 40, 200 * alpha)
                surface.DrawOutlinedRect(0, 0, w, h, 1)
            end
            surface.SetDrawColor(255, 255, 255, 180 * alpha)
            surface.SetMaterial(itemMat)
            surface.DrawTexturedRect(0, 0, w, h)
        end
        slot.OnCursorEntered = function()
            LocalPlayer():EmitSound("gsouls/gsouls-rollover.mp3", 0, 100, 1)
            itemNameLabel:SetText("EMPTY " .. category:upper())
            itemTypeLabel:SetText(category:upper())
            itemNameLabel:SetTextColor(Color(220, 220, 220))
        end
        slot.OnCursorExited = function()
            itemNameLabel:SetText("EQUIPMENT")
            itemTypeLabel:SetText("SELECT AN ITEM SLOT")
            itemNameLabel:SetTextColor(silverCol)
        end
        return slot
    end

    local slotSizeW = 93 * scale
    local slotSizeH = 110 * scale
    local spacing = 8 * scale
    local itemRows = 4
    local itemCols = 8
    
    local gridContainer = vgui.Create("DPanel", leftArea)
    gridContainer:Dock(FILL)
    gridContainer:SetPaintBackground(false)

    local supportArea = vgui.Create("DScrollPanel", gridContainer)
    supportArea:Dock(FILL)
    supportArea:SetPaintBackground(false)

    local sbar = supportArea:GetVBar()
    function sbar:Paint() end
    function sbar.btnUp:Paint() end
    function sbar.btnDown:Paint() end
    function sbar.btnGrip:Paint() end

    -- Row 1: Estus + 3 Quick Items
    local row1Y = 20 * scale
    CreateEquipSlot(supportArea, "ESTUS", 0, row1Y, slotSizeW, slotSizeH, "Quick Item")
    for i = 1, 3 do
        CreateEquipSlot(supportArea, "QUICK ITEM " .. i, i * (slotSizeW + spacing), row1Y, slotSizeW, slotSizeH, "Quick Item")
    end

    -- Divider 1
    local hDiv1 = vgui.Create("DPanel", supportArea)
    hDiv1:SetSize(slotSizeW * itemCols + spacing * (itemCols - 1), 2)
    hDiv1:SetPos(0, row1Y + slotSizeH + 10 * scale)
    function hDiv1:Paint(w, h) surface.SetDrawColor(lineCol) surface.DrawRect(0, 0, w, h) end

    -- Row 2: Items (4 rows of 9)
    local itemYBase = row1Y + slotSizeH + 20 * scale
    for r = 0, itemRows - 1 do
        local rowY = itemYBase + r * (slotSizeH + spacing)
        for c = 1, itemCols do
            local itemIndex = r * itemCols + c
            CreateEquipSlot(supportArea, "ITEM " .. itemIndex, (c-1) * (slotSizeW + spacing), rowY, slotSizeW, slotSizeH, "Item")
        end
    end

    -- Divider 2
    local itemsTotalHeight = itemRows * slotSizeH + (itemRows - 1) * spacing
    local hDiv2 = vgui.Create("DPanel", supportArea)
    hDiv2:SetSize(slotSizeW * itemCols + spacing * (itemCols - 1), 2)
    hDiv2:SetPos(0, itemYBase + itemsTotalHeight + 10 * scale)
    function hDiv2:Paint(w, h) surface.SetDrawColor(lineCol) surface.DrawRect(0, 0, w, h) end

    -- Row 3: Rings & Talismans
    local ringY = itemYBase + itemsTotalHeight + 20 * scale
    for i = 1, 2 do
        CreateEquipSlot(supportArea, "RING " .. i, (i - 1) * (slotSizeW + spacing), ringY, slotSizeW, slotSizeH, "Ring")
    end
    for i = 1, 2 do
        CreateEquipSlot(supportArea, "TALISMAN " .. i, (i + 1) * (slotSizeW + spacing), ringY, slotSizeW, slotSizeH, "Talisman")
    end

    -- Divider 3
    local hDiv3 = vgui.Create("DPanel", supportArea)
    hDiv3:SetSize(slotSizeW * itemCols + spacing * (itemCols - 1), 2)
    hDiv3:SetPos(0, ringY + slotSizeH + 10 * scale)
    function hDiv3:Paint(w, h) surface.SetDrawColor(lineCol) surface.DrawRect(0, 0, w, h) end

    -- Row 4: Key Items
    local keyY = ringY + slotSizeH + 20 * scale
    for i = 1, itemCols do
        CreateEquipSlot(supportArea, "KEY ITEM " .. i, (i - 1) * (slotSizeW + spacing), keyY, slotSizeW, slotSizeH, "Key Item")
    end
end

function GSouls:CreateStatusView(parent)
    local scrW, scrH = ScrW(), ScrH()
    local scale = scrH / 1080
    local contentSplit = vgui.Create("DPanel", parent)
    contentSplit:Dock(FILL)
    contentSplit:DockMargin(40 * scale, 20 * scale, 40 * scale, 20 * scale)
    contentSplit:SetPaintBackground(false)
    local statsArea = vgui.Create("DScrollPanel", contentSplit)
    statsArea:SetWide(parent:GetWide() * 0.45)
    statsArea:Dock(LEFT)
    local sbar = statsArea:GetVBar()
    function sbar:Paint() end
    function sbar.btnUp:Paint() end
    function sbar.btnDown:Paint() end
    function sbar.btnGrip:Paint() end
    local function CreateSectionHeader(p, text)
        local header = p:Add("DPanel")
        header:Dock(TOP)
        header:SetTall(40 * scale)
        header:DockMargin(0, 10 * scale, 0, 5 * scale)
        function header:Paint(w, h)
            draw.SimpleText(text:upper(), "SoulsTabHeader", 0, h/2, goldCol, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
            surface.SetDrawColor(goldCol.r, goldCol.g, goldCol.b, 50)
            surface.DrawRect(0, h - 2, w * 0.9, 1)
        end
    end
    local function CreateStatRow(p, label, value, color)
        local row = p:Add("DPanel")
        row:Dock(TOP)
        row:SetTall(28 * scale)
        row:SetPaintBackground(false)
        local lbl = vgui.Create("DLabel", row)
        lbl:SetText(label)
        lbl:SetFont("SoulsTabStatLabel")
        lbl:SetTextColor(silverCol)
        lbl:Dock(LEFT)
        lbl:DockMargin(10 * scale, 0, 0, 0)
        lbl:SizeToContents()
        local val = vgui.Create("DLabel", row)
        val:SetText(tostring(value))
        val:SetFont("SoulsTabStatVal")
        val:SetTextColor(color or goldCol)
        val:Dock(RIGHT)
        val:DockMargin(0, 0, 30 * scale, 0)
        val:SizeToContents()
    end
    local classID = LocalPlayer():GetNWString("GSoulsClass", "")
    local classData = GSouls:GetClass(classID)
    local stats = GSouls:GetPlayerStats(LocalPlayer())
    local currentStamina = LocalPlayer():GetNW2Float("GSouls_Stamina", stats.Stamina)
    if IsValid(LocalPlayer():GetNW2Entity("DrGBasePossessing")) then
        currentStamina = LocalPlayer():GetNW2Entity("DrGBasePossessing"):GetNW2Float("Stamina", currentStamina)
    end

    CreateSectionHeader(statsArea, "Player Info")
    CreateStatRow(statsArea, "Level", LocalPlayer():GetNWInt("GSoulsLevel", 1))
    CreateStatRow(statsArea, "Class", classData and classData.Name or "None")
    CreateStatRow(statsArea, "Experience (XP)", string.Comma(LocalPlayer():GetNWInt("GSoulsXP", 0)))
    CreateSectionHeader(statsArea, "Vitals")
    CreateStatRow(statsArea, "Health (HP)", LocalPlayer():Health() .. " / " .. LocalPlayer():GetMaxHealth(), Color(255, 80, 80))
    CreateStatRow(statsArea, "Stamina", math.floor(currentStamina) .. " / " .. stats.Stamina, Color(80, 255, 80))
    CreateSectionHeader(statsArea, "World Statistics")
    CreateStatRow(statsArea, "Lesser Kills", LocalPlayer():GetNWInt("GSoulsKillsLesser", 0))
    CreateStatRow(statsArea, "Lesser Deaths", LocalPlayer():GetNWInt("GSoulsDeathsLesser", 0), Color(200, 50, 50))
    CreateStatRow(statsArea, "Greater Kills", LocalPlayer():GetNWInt("GSoulsKillsGreater", 0))
    CreateStatRow(statsArea, "Greater Deaths", LocalPlayer():GetNWInt("GSoulsDeathsGreater", 0), Color(200, 50, 50))
    CreateStatRow(statsArea, "Mini Boss Kills", LocalPlayer():GetNWInt("GSoulsKillsMiniBoss", 0))
    CreateStatRow(statsArea, "Mini Boss Deaths", LocalPlayer():GetNWInt("GSoulsDeathsMiniBoss", 0), Color(200, 50, 50))
    CreateStatRow(statsArea, "Boss Kills", LocalPlayer():GetNWInt("GSoulsKillsBoss", 0), Color(255, 100, 100))
    CreateStatRow(statsArea, "Boss Deaths", LocalPlayer():GetNWInt("GSoulsDeathsBoss", 0), Color(200, 50, 50))
    CreateStatRow(statsArea, "Lord Kills", LocalPlayer():GetNWInt("GSoulsKillsLord", 0), Color(255, 50, 255))
    CreateStatRow(statsArea, "Lord Deaths", LocalPlayer():GetNWInt("GSoulsDeathsLord", 0), Color(200, 50, 50))
    CreateStatRow(statsArea, "Player Kills", LocalPlayer():GetNWInt("GSoulsKillsPlayer", 0), Color(100, 200, 255))
    CreateStatRow(statsArea, "Player Deaths", LocalPlayer():GetNWInt("GSoulsDeathsPlayer", 0), Color(200, 50, 50))
    CreateStatRow(statsArea, "Total Souls Lost", string.Comma(LocalPlayer():GetNWInt("GSoulsSoulsLost", 0)), Color(200, 100, 255))
    local modelArea = vgui.Create("DModelPanel", contentSplit)
    modelArea:Dock(FILL)
    modelArea:DockMargin(20 * scale, 0, 0, 0)
    modelArea:SetModel(classData and classData.Model or LocalPlayer():GetModel())
    modelArea:SetFOV(40)
    modelArea:SetCamPos(Vector(140, 0, 38))
    modelArea:SetLookAt(Vector(0, 0, 32))
    modelArea:SetDirectionalLight(BOX_TOP, Color(200, 200, 200))
    modelArea:SetDirectionalLight(BOX_FRONT, Color(255, 230, 180))
    modelArea:SetAmbientLight(Color(20, 20, 20))
    function modelArea:LayoutEntity(ent) ent:SetSequence(ent:LookupSequence("idle") or 0) self:RunAnimation() end
end

function GSouls:CreateScoreboardView(parent)
    local scrW, scrH = ScrW(), ScrH()
    local scale = scrH / 1080
    local scoreContainer = vgui.Create("DPanel", parent)
    scoreContainer:Dock(FILL)
    scoreContainer:DockMargin(60 * scale, 20 * scale, 60 * scale, 20 * scale)
    scoreContainer:SetPaintBackground(false)
    local scoreHeader = scoreContainer:Add("DPanel")
    scoreHeader:Dock(TOP)
    scoreHeader:SetTall(50 * scale)
    function scoreHeader:Paint(w, h)
        surface.SetDrawColor(20, 20, 20, 255)
        surface.DrawRect(0, 0, w, h)
        surface.SetDrawColor(lineCol)
        surface.DrawRect(0, h-2, w, 2)
        local font = "SoulsTabSmall"
        draw.SimpleText("PLAYER", font, 20 * scale, h/2, goldCol, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
        draw.SimpleText("CHARACTER", font, w * 0.33, h/2, goldCol, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
        draw.SimpleText("LEVEL", font, w * 0.7, h/2, goldCol, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        draw.SimpleText("STATUS", font, w - 20 * scale, h/2, goldCol, TEXT_ALIGN_RIGHT, TEXT_ALIGN_CENTER)
    end
    local scoreScroll = vgui.Create("DScrollPanel", scoreContainer)
    scoreScroll:Dock(FILL)

    -- Force a layout refresh on the container to ensure width is calculated
    scoreContainer:InvalidateLayout(true)

    local players = player.GetAll()
    table.sort(players, function(a, b) return a:GetNWInt("GSoulsLevel", 1) > b:GetNWInt("GSoulsLevel", 1) end)
    
    for _, ply in ipairs(players) do
        local row = scoreScroll:Add("DPanel")
        row:Dock(TOP)
        row:SetTall(55 * scale)
        row:DockMargin(0, 5 * scale, 0, 0)
        
        local isMe = ply == LocalPlayer()
        function row:Paint(w, h)
            surface.SetDrawColor(isMe and 30 or 15, isMe and 25 or 15, isMe and 20 or 15, 255)
            surface.DrawRect(0, 0, w, h)
            if isMe then
                surface.SetDrawColor(goldCol.r, goldCol.g, goldCol.b, 20)
                surface.DrawRect(0, 0, w, h)
                surface.SetDrawColor(goldCol.r, goldCol.g, goldCol.b, 100)
                surface.DrawRect(0, 0, 4, h)
            end
        end

        local name = vgui.Create("DLabel", row)
        name:SetText(ply:Nick())
        name:SetFont("SoulsTabStatLabel")
        name:SetTextColor(isMe and goldCol or silverCol)
        name:SetContentAlignment(4)
        
        local class = vgui.Create("DLabel", row)
        local plyClass = ply:GetNWString("GSoulsClass", "None")
        local plyClassData = GSouls:GetClass(plyClass)
        class:SetText(plyClassData and plyClassData.Name or "Unknown")
        class:SetFont("SoulsTabSmall")
        class:SetTextColor(silverCol)
        class:SetContentAlignment(4)

        local lvl = vgui.Create("DLabel", row)
        lvl:SetText(tostring(ply:GetNWInt("GSoulsLevel", 1)))
        lvl:SetFont("SoulsTabStatVal")
        lvl:SetTextColor(goldCol)
        lvl:SetContentAlignment(5)

        local statusText = "ALIVE"
        local statusColor = Color(100, 255, 100)
        if not ply:Alive() then 
            statusText = "DEAD" 
            statusColor = Color(255, 50, 50)
        elseif ply:GetNWBool("GSoulsInCombat", false) then 
            statusText = "IN COMBAT" 
            statusColor = Color(255, 150, 50) 
        end

        local status = vgui.Create("DLabel", row)
        status:SetText(statusText)
        status:SetFont("SoulsTabSmall")
        status:SetTextColor(statusColor)
        status:SetContentAlignment(6)

        -- Use PerformLayout to handle the positioning once the row has a width
        function row:PerformLayout(w, h)
            name:SetPos(20 * scale, 0)
            name:SetSize(w * 0.3, h)

            class:SetPos(w * 0.33, 0)
            class:SetSize(w * 0.3, h)

            lvl:SetPos(w * 0.7 - (30 * scale), 0)
            lvl:SetSize(60 * scale, h)

            status:SetPos(w - (status:GetWide() + 20 * scale), 0)
            status:SetSize(status:GetWide(), h)
        end
    end
end

local function ToggleTabMenu()
    if CurTime() < _nextToggle then return end
    _nextToggle = CurTime() + 0.5
    if IsValid(GSouls.TabMenu) and GSouls.TabMenu:IsVisible() then
        local menu = GSouls.TabMenu
        menu:AlphaTo(0, 0.15, 0, function()
            if IsValid(menu) then menu:Remove() end
        end)
        LocalPlayer():EmitSound("gsouls/gsouls-return.mp3", 0, 100, 1)
    else
        CreateTabMenu()
        LocalPlayer():EmitSound("gsouls/gsouls-select.mp3", 0, 100, 1)
    end
end

hook.Add("ScoreboardShow", "GSouls_TabMenu_Open", function() ToggleTabMenu() return true end)
hook.Add("ScoreboardHide", "GSouls_TabMenu_Close", function() return true end)
hook.Add("OnPlayerChat", "GSouls_TabMenu_ChatFix", function() end)
hook.Add("Think", "GSouls_TabMenu_InputFix", function()
    if IsValid(GSouls.TabMenu) and GSouls.TabMenu:IsVisible() then
        if input.IsKeyDown(KEY_TAB) then
            if CurTime() > (GSouls.TabMenu._NextTabPress or 0) then
                local menu = GSouls.TabMenu
                menu:AlphaTo(0, 0.15, 0, function()
                    if IsValid(menu) then menu:Remove() end
                end)
                LocalPlayer():EmitSound("gsouls/gsouls-return.mp3", 0, 100, 1)
                _nextToggle = CurTime() + 0.5
            end
        end
    end
end)
