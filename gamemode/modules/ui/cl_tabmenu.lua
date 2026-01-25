GSouls = GSouls or {}

-- Custom fonts for Tab Menu
surface.CreateFont("SoulsTabTitle", {
    font = "OptimusPrinceps",
    size = ScreenScale(20),
    weight = 500,
    antialias = true,
})

surface.CreateFont("SoulsTabHeader", {
    font = "OptimusPrinceps",
    size = ScreenScale(14),
    weight = 500,
    antialias = true,
})

surface.CreateFont("SoulsTabStatLabel", {
    font = "OptimusPrinceps",
    size = ScreenScale(10),
    weight = 500,
    antialias = true,
})

surface.CreateFont("SoulsTabStatVal", {
    font = "OptimusPrinceps",
    size = ScreenScale(10),
    weight = 500,
    antialias = true,
})

surface.CreateFont("SoulsTabSmall", {
    font = "OptimusPrinceps",
    size = ScreenScale(8),
    weight = 400,
    antialias = true,
})

local tabMenu = nil
local showScoreboard = false
local _nextToggle = 0

local function CreateTabMenu()
    if IsValid(tabMenu) then tabMenu:Remove() end

    local scrW, scrH = ScrW(), ScrH()
    local scale = scrH / 1080
    
    tabMenu = vgui.Create("DFrame")
    tabMenu:SetSize(scrW * 0.85, scrH * 0.75)
    tabMenu:Center()
    tabMenu:SetTitle("")
    tabMenu:ShowCloseButton(false)
    tabMenu:SetDraggable(false)
    tabMenu:MakePopup()
    
    -- Prevent immediate closing
    tabMenu._NextTabPress = CurTime() + 0.5
    
    -- Reset state
    showScoreboard = false

    local bgMat = Material("vgui/gradient-u")
    local btnMat = Material("gsouls/gsouls-button.png", "smooth")
    local lineCol = Color(60, 60, 60, 255)
    local goldCol = Color(230, 180, 60)
    local silverCol = Color(150, 150, 150)
    local hoverCol = Color(235, 120, 30)

    function tabMenu:Paint(w, h)
        -- Main dark background
        surface.SetDrawColor(5, 5, 5, 250)
        surface.DrawRect(0, 0, w, h)
        
        -- Top bar background
        surface.SetDrawColor(20, 20, 20, 255)
        surface.DrawRect(0, 0, w, 60 * scale)
        
        -- Subtle gradient for depth
        surface.SetMaterial(bgMat)
        surface.SetDrawColor(15, 15, 15, 200)
        surface.DrawTexturedRect(0, 60 * scale, w, h - 60 * scale)

        -- Top border line
        surface.SetDrawColor(lineCol)
        surface.DrawRect(0, 60 * scale, w, 2)
        
        -- Bottom border line
        surface.DrawRect(0, h - 40 * scale, w, 2)

        -- Corner accents (Souls style)
        surface.SetDrawColor(80, 80, 80, 255)
        local cs = 20 * scale
        -- Top left
        surface.DrawRect(0, 0, cs, 2)
        surface.DrawRect(0, 0, 2, cs)
        -- Top right
        surface.DrawRect(w - cs, 0, cs, 2)
        surface.DrawRect(w - 2, 0, 2, cs)
        -- Bottom left
        surface.DrawRect(0, h - cs, 2, cs)
        surface.DrawRect(0, h - 2, cs, 2)
        -- Bottom right
        surface.DrawRect(w - 2, h - cs, 2, cs)
        surface.DrawRect(w - cs, h - 2, cs, 2)

        -- Background lines
        surface.SetDrawColor(30, 30, 30, 40)
        for i = 0, h, 40 * scale do
            surface.DrawRect(0, i, w, 1)
        end

        -- Header text
        draw.SimpleText("PLAYER STATUS", "SoulsTabTitle", 40 * scale, 30 * scale, silverCol, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
    end

    local mainContent = vgui.Create("DPanel", tabMenu)
    mainContent:SetPos(0, 62 * scale)
    mainContent:SetSize(tabMenu:GetWide(), tabMenu:GetTall() - 102 * scale)
    mainContent:SetPaintBackground(false)

    -- Sub-container for layout
    local contentSplit = vgui.Create("DPanel", mainContent)
    contentSplit:Dock(FILL)
    contentSplit:DockMargin(40 * scale, 20 * scale, 40 * scale, 20 * scale)
    contentSplit:SetPaintBackground(false)

    -- Left Side: Stats (Using reference image structure)
    local statsArea = vgui.Create("DScrollPanel", contentSplit)
    statsArea:SetWide(tabMenu:GetWide() * 0.4) -- Use tabMenu width for more reliable calculation
    statsArea:Dock(LEFT)
    
    -- Hide scrollbar but keep functionality
    local sbar = statsArea:GetVBar()
    function sbar:Paint() end
    function sbar.btnUp:Paint() end
    function sbar.btnDown:Paint() end
    function sbar.btnGrip:Paint() end

    local function CreateSectionHeader(parent, text)
        local header = parent:Add("DPanel")
        header:Dock(TOP)
        header:SetTall(40 * scale)
        header:DockMargin(0, 10 * scale, 0, 5 * scale)
        
        function header:Paint(w, h)
            draw.SimpleText(text:upper(), "SoulsTabHeader", 0, h/2, goldCol, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
            surface.SetDrawColor(goldCol.r, goldCol.g, goldCol.b, 50)
            surface.DrawRect(0, h - 2, w * 0.9, 1) -- Wider line
        end
        return header
    end

    local function CreateStatRow(parent, label, value, color)
        local row = parent:Add("DPanel")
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
        val:DockMargin(0, 0, 30 * scale, 0) -- More margin to prevent overlap
        val:SizeToContents()
        
        return row
    end

    local classID = LocalPlayer():GetNWString("GSoulsClass", "")
    local classData = GSouls:GetClass(classID)

    -- 1. Player State
    CreateSectionHeader(statsArea, "Player")
    CreateStatRow(statsArea, "Level", LocalPlayer():GetNWInt("GSoulsLevel", 1))
    CreateStatRow(statsArea, "Class", classData and classData.Name or "None")
    CreateStatRow(statsArea, "Current Souls", string.Comma(LocalPlayer():GetNWInt("GSoulsSouls", 0)))
    CreateStatRow(statsArea, "Current XP", string.Comma(LocalPlayer():GetNWInt("GSoulsXP", 0)))

    -- 2. Vitals
    CreateSectionHeader(statsArea, "Vitals")
    local maxHP = LocalPlayer():GetMaxHealth()
    local curHP = LocalPlayer():Health()
    CreateStatRow(statsArea, "Health (HP)", curHP .. " / " .. maxHP, Color(255, 80, 80))
    
    local endurance = (classData and classData.Stats and classData.Stats.Endurance) or 10
    local maxStamina = endurance * 10
    CreateStatRow(statsArea, "Stamina", maxStamina, Color(80, 255, 80))
    CreateStatRow(statsArea, "Estus Flasks", LocalPlayer():GetNWInt("GSoulsEstus", 1), Color(100, 200, 255))

    -- 3. Attributes
    CreateSectionHeader(statsArea, "Attributes")
    if classData and classData.Stats then
        -- Sort stats to be consistent
        local sortedStats = {}
        for k, v in pairs(classData.Stats) do table.insert(sortedStats, { name = k, val = v }) end
        table.sort(sortedStats, function(a, b) return a.name < b.name end)

        for _, stat in ipairs(sortedStats) do
            CreateStatRow(statsArea, stat.name, stat.val)
        end
    end

    -- 4. Combat Statistics
    CreateSectionHeader(statsArea, "Combat Statistics")
    
    local lesserKills = LocalPlayer():GetNWInt("GSoulsKillsLesser", 0)
    local greaterKills = LocalPlayer():GetNWInt("GSoulsKillsGreater", 0)
    local miniBossKills = LocalPlayer():GetNWInt("GSoulsKillsMiniBoss", 0)
    local bossKills = LocalPlayer():GetNWInt("GSoulsKillsBoss", 0)
    local playerKills = LocalPlayer():GetNWInt("GSoulsKillsPlayer", 0)
    
    local lesserDeaths = LocalPlayer():GetNWInt("GSoulsDeathsLesser", 0)
    local greaterDeaths = LocalPlayer():GetNWInt("GSoulsDeathsGreater", 0)
    local miniBossDeaths = LocalPlayer():GetNWInt("GSoulsDeathsMiniBoss", 0)
    local bossDeaths = LocalPlayer():GetNWInt("GSoulsDeathsBoss", 0)
    local playerDeaths = LocalPlayer():GetNWInt("GSoulsDeathsPlayer", 0)
    
    local soulsLostTotal = LocalPlayer():GetNWInt("GSoulsSoulsLost", 0)
    
    CreateStatRow(statsArea, "Total Souls Lost", string.Comma(soulsLostTotal), Color(200, 100, 255))
    
    -- Kills
    CreateStatRow(statsArea, "Lesser Kills", lesserKills)
    CreateStatRow(statsArea, "Greater Kills", greaterKills, Color(255, 200, 100))
    CreateStatRow(statsArea, "Mini Boss Kills", miniBossKills, Color(255, 150, 80))
    CreateStatRow(statsArea, "Boss Kills", bossKills, Color(255, 100, 100))
    CreateStatRow(statsArea, "Player Kills", playerKills, Color(255, 50, 50))
    
    -- Deaths
    CreateStatRow(statsArea, "Deaths to Lesser", lesserDeaths)
    CreateStatRow(statsArea, "Deaths to Greater", greaterDeaths, Color(255, 200, 100))
    CreateStatRow(statsArea, "Deaths to Mini Boss", miniBossDeaths, Color(255, 150, 80))
    CreateStatRow(statsArea, "Deaths to Boss", bossDeaths, Color(255, 100, 100))
    CreateStatRow(statsArea, "Deaths to Players", playerDeaths, Color(255, 50, 50))

    -- Right Side: 3D Model View (Adjusted for better framing)
    local modelArea = vgui.Create("DModelPanel", contentSplit)
    modelArea:Dock(FILL)
    modelArea:DockMargin(20 * scale, 0, 0, 0)
    
    if classData then
        modelArea:SetModel(classData.Model or "models/player/kleiner.mdl")
    else
        modelArea:SetModel(LocalPlayer():GetModel())
    end
    
    modelArea:SetFOV(42)
    modelArea:SetCamPos(Vector(135, 0, 38)) -- Moved closer (150 -> 130) for a slightly larger model
    modelArea:SetLookAt(Vector(0, 0, 32))
    
    -- High-contrast lighting for Souls look
    modelArea:SetDirectionalLight(BOX_TOP, Color(200, 200, 200))
    modelArea:SetDirectionalLight(BOX_FRONT, Color(255, 230, 180)) -- Warm front light
    modelArea:SetDirectionalLight(BOX_RIGHT, Color(50, 50, 150)) -- Blue rim light
    modelArea:SetAmbientLight(Color(20, 20, 20))

    function modelArea:LayoutEntity(ent)
        ent:SetSequence(ent:LookupSequence("idle") or 0)
        self:RunAnimation()
    end

    -- Footer: Hints and Scoreboard Button
    local footer = vgui.Create("DPanel", tabMenu)
    footer:SetPos(0, tabMenu:GetTall() - 40 * scale)
    footer:SetSize(tabMenu:GetWide(), 40 * scale)
    footer:SetPaintBackground(false)

    local function CreateTabButton(text, callback)
        local btn = vgui.Create("DButton", footer)
        btn:SetText("")
        btn:Dock(LEFT)
        btn:SetWide(260 * scale)
        btn:DockMargin(40 * scale, 5 * scale, 0, 5 * scale)
        
        function btn:Paint(w, h)
            local hovered = self:IsHovered()
            local col = hovered and goldCol or silverCol
            
            if hovered then
                surface.SetMaterial(btnMat)
                surface.SetDrawColor(hoverCol.r, hoverCol.g, hoverCol.b, 120)
                
                -- Draw button material (standardizing width to match main menu look)
                local idealW = math.max(w, 450 * scale)
                surface.DrawTexturedRect(w/2 - idealW/2, 0, idealW, h)

                -- Selection glow
                for i = 1, 3 do
                    draw.SimpleText(text:upper(), "SoulsTabSmall", w/2, h/2, Color(col.r, col.g, col.b, 15 / i), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
                end
            end
            
            draw.SimpleText(text:upper(), "SoulsTabSmall", w/2, h/2, col, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        end
        
        function btn:OnCursorEntered()
            LocalPlayer():EmitSound("gsouls/gsouls-rollover.mp3", 0, 100, 1)
        end
        
        btn.DoClick = function()
            LocalPlayer():EmitSound("gsouls/gsouls-select.mp3", 0, 100, 1)
            callback()
        end
        return btn
    end

    local scoreBtn
    scoreBtn = CreateTabButton("View Scoreboard", function()
        showScoreboard = not showScoreboard
        if showScoreboard then
            mainContent:SetVisible(false)
            tabMenu.Scoreboard:SetVisible(true)
            tabMenu:RefreshScoreboard()
            scoreBtn._Text = "Back to Status"
        else
            mainContent:SetVisible(true)
            tabMenu.Scoreboard:SetVisible(false)
            scoreBtn._Text = "View Scoreboard"
        end
    end)
    scoreBtn._Text = "View Scoreboard"
    
    function scoreBtn:Paint(w, h)
        local hovered = self:IsHovered()
        local col = hovered and goldCol or silverCol
        local text = self._Text:upper()
        
        if hovered then
            surface.SetMaterial(btnMat)
            surface.SetDrawColor(hoverCol.r, hoverCol.g, hoverCol.b, 120)
            
            local idealW = math.max(w, 450 * scale)
            surface.DrawTexturedRect(w/2 - idealW/2, 0, idealW, h)

            for i = 1, 3 do
                draw.SimpleText(text, "SoulsTabSmall", w/2, h/2, Color(col.r, col.g, col.b, 15 / i), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
            end
        end
        
        draw.SimpleText(text, "SoulsTabSmall", w/2, h/2, col, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    end

    -- Hint Text (Souls style)
    local hint = vgui.Create("DLabel", footer)
    hint:SetText("CLOSE: TAB")
    hint:SetFont("SoulsTabSmall")
    hint:SetTextColor(Color(100, 100, 100))
    hint:Dock(RIGHT)
    hint:DockMargin(0, 0, 40 * scale, 0)
    hint:SizeToContents()

    -- Scoreboard Area
    local scoreboard = vgui.Create("DPanel", tabMenu)
    scoreboard:SetPos(0, 62 * scale)
    scoreboard:SetSize(tabMenu:GetWide(), tabMenu:GetTall() - 102 * scale)
    scoreboard:SetPaintBackground(false)
    scoreboard:SetVisible(false)
    tabMenu.Scoreboard = scoreboard

    local scoreContainer = vgui.Create("DPanel", scoreboard)
    scoreContainer:Dock(FILL)
    scoreContainer:DockMargin(60 * scale, 20 * scale, 60 * scale, 20 * scale)
    scoreContainer:SetPaintBackground(false)
    scoreContainer:InvalidateParent(true) -- Force layout to get correct width immediately

    local scoreHeader = scoreContainer:Add("DPanel")
    scoreHeader:Dock(TOP)
    scoreHeader:SetTall(50 * scale)
    function scoreHeader:Paint(w, h)
        surface.SetDrawColor(20, 20, 20, 255)
        surface.DrawRect(0, 0, w, h)
        
        -- Background lines for the header area too? Maybe just for the container.
        
        surface.SetDrawColor(lineCol)
        surface.DrawRect(0, h-2, w, 2)
        
        local font = "SoulsTabSmall"
        local col = goldCol
        draw.SimpleText("PLAYER", font, 20 * scale, h/2, col, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
        draw.SimpleText("CHARACTER", font, w * 0.35, h/2, col, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
        draw.SimpleText("LEVEL", font, w * 0.7, h/2, col, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        draw.SimpleText("STATUS", font, w - 20 * scale, h/2, col, TEXT_ALIGN_RIGHT, TEXT_ALIGN_CENTER)
    end

    function scoreContainer:Paint(w, h)
        surface.SetDrawColor(30, 30, 30, 40)
        for i = 0, h, 40 * scale do
            surface.DrawRect(0, i, w, 1)
        end
    end

    local scoreScroll = vgui.Create("DScrollPanel", scoreContainer)
    scoreScroll:Dock(FILL)

    function tabMenu:RefreshScoreboard()
        scoreScroll:Clear()
        local players = player.GetAll()
        table.sort(players, function(a, b) return a:GetNWInt("GSoulsLevel", 1) > b:GetNWInt("GSoulsLevel", 1) end)

        for _, ply in ipairs(players) do
            local row = scoreScroll:Add("DPanel")
            row:Dock(TOP)
            row:SetTall(55 * scale)
            row:DockMargin(0, 5 * scale, 0, 0)
            
            function row:Paint(w, h)
                local isMe = ply == LocalPlayer()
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
            name:SetTextColor(ply == LocalPlayer() and goldCol or silverCol)
            name:SetPos(20 * scale, 0)
            name:SetTall(row:GetTall())
            name:SetWide(scoreContainer:GetWide() * 0.3)
            
            local class = vgui.Create("DLabel", row)
            local plyClass = ply:GetNWString("GSoulsClass", "None")
            local plyClassData = GSouls:GetClass(plyClass)
            class:SetText(plyClassData and plyClassData.Name or "Unknown")
            class:SetFont("SoulsTabSmall")
            class:SetTextColor(silverCol)
            class:SetPos(scoreContainer:GetWide() * 0.35, 0)
            class:SetTall(row:GetTall())
            class:SetWide(scoreContainer:GetWide() * 0.3)
            class:SetContentAlignment(4)
            
            local lvl = vgui.Create("DLabel", row)
            lvl:SetText(tostring(ply:GetNWInt("GSoulsLevel", 1)))
            lvl:SetFont("SoulsTabStatVal")
            lvl:SetTextColor(goldCol)
            local lvlWide = scoreContainer:GetWide() * 0.1
            lvl:SetWide(lvlWide)
            lvl:SetPos(scoreContainer:GetWide() * 0.7 - lvlWide/2, 0)
            lvl:SetTall(row:GetTall())
            lvl:SetContentAlignment(5)

            local status = vgui.Create("DLabel", row)
            local statusText = "ALIVE"
            local statusColor = Color(100, 255, 100)
            
            if not ply:Alive() then
                statusText = "DEAD"
                statusColor = Color(255, 50, 50)
            elseif ply:GetNWBool("GSoulsInCombat", false) then
                statusText = "IN COMBAT"
                statusColor = Color(255, 150, 50)
            end
            
            status:SetText(statusText)
            status:SetFont("SoulsTabSmall")
            status:SetTextColor(statusColor)
            status:Dock(RIGHT)
            status:DockMargin(0, 0, 20 * scale, 0)
            status:SizeToContents()
        end
    end
end

-- Toggle logic for Tab
local function ToggleTabMenu()
    if CurTime() < _nextToggle then return end
    _nextToggle = CurTime() + 0.5

    if IsValid(tabMenu) and tabMenu:IsVisible() then
        tabMenu:Remove()
        LocalPlayer():EmitSound("gsouls/gsouls-return.mp3", 0, 100, 1)
    else
        CreateTabMenu()
        LocalPlayer():EmitSound("gsouls/gsouls-select.mp3", 0, 100, 1)
    end
end

-- Overriding ScoreboardShow to use our custom toggle menu
hook.Add("ScoreboardShow", "GSouls_TabMenu_Open", function()
    ToggleTabMenu()
    return true -- Block default scoreboard
end)

-- Block ScoreboardHide so it doesn't close on release
hook.Add("ScoreboardHide", "GSouls_TabMenu_Close", function()
    return true
end)

-- Global input hook to catch Tab even when focus is on the menu
hook.Add("OnPlayerChat", "GSouls_TabMenu_ChatFix", function()
    -- Prevent opening scoreboard while typing
end)

hook.Add("Think", "GSouls_TabMenu_InputFix", function()
    if IsValid(tabMenu) and tabMenu:IsVisible() then
        if input.IsKeyDown(KEY_TAB) then
            -- We use a debounce timer to prevent rapid toggling
            if CurTime() > (tabMenu._NextTabPress or 0) then
                tabMenu:Remove()
                LocalPlayer():EmitSound("gsouls/gsouls-return.mp3", 0, 100, 1)
                _nextToggle = CurTime() + 0.5 -- Sync the global cooldown
            end
        end
    end
end)
