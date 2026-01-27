GSouls = GSouls or {}

-- Custom fonts for Souls aesthetic
surface.CreateFont("SoulsLogo", {
    font = "Adobe Garamond Pro",
    size = ScreenScale(40),
    weight = 500,
    antialias = true,
})

surface.CreateFont("SoulsHeader", {
    font = "Adobe Garamond Pro",
    size = ScreenScale(22),
    weight = 500,
    antialias = true,
})

surface.CreateFont("SoulsMenu", {
    font = "Adobe Garamond Pro",
    size = ScreenScale(14),
    weight = 500,
    antialias = true,
})

surface.CreateFont("SoulsCopyright", {
    font = "Adobe Garamond Pro",
    size = ScreenScale(6),
    weight = 400,
    antialias = true,
})

surface.CreateFont("SoulsStats", {
    font = "Adobe Garamond Pro",
    size = ScreenScale(10),
    weight = 500,
    antialias = true,
})

local titleMat = Material("gsouls/gsouls-title.png", "smooth")
local btnMat = Material("gsouls/gsouls-button.png", "smooth")
local glowMat = Material("sprites/glow04_noz") -- Standard GMod glow sprite
local menuMusic
local allowGModMenu = false

-- Realistic Ember Effect
local embers = {}
local function UpdateEmbers(w, h)
    local curTime = RealTime()
    
    -- Spawn new embers
    if #embers < 60 then
        table.insert(embers, {
            x = math.random(0, w),
            y = h + 10,
            size = math.Rand(1, 3),
            speed = math.Rand(20, 50),
            drift = math.Rand(-5, 5),
            sinOffset = math.random(0, 100),
            flickerOffset = math.Rand(0, math.pi * 2),
            life = math.Rand(5, 10),
            startTime = curTime,
            color = Color(255, math.random(80, 150), 30, 0)
        })
    end

    for i = #embers, 1, -1 do
        local p = embers[i]
        local age = curTime - p.startTime
        local ratio = age / p.life
        
        if ratio >= 1 then
            table.remove(embers, i)
            continue
        end

        -- Movement (Bottom to Top)
        p.y = p.y - p.speed * RealFrameTime()
        p.x = p.x + (p.drift + math.sin(curTime + p.sinOffset) * 10) * RealFrameTime()

        -- Fade in/out
        local alpha = 0
        if ratio < 0.2 then
            alpha = (ratio / 0.2) * 150
        elseif ratio > 0.7 then
            alpha = (1 - (ratio - 0.7) / 0.3) * 150
        else
            alpha = 150
        end

        -- Add flicker
        local flicker = math.sin(curTime * 15 + p.flickerOffset) * 30
        p.color.a = math.Clamp(alpha + flicker, 0, 255)
    end
end

local function CreateDSButton(parent, text, y, callback, silent)
    local btn = vgui.Create("DButton", parent)
    btn:SetText("") -- Clear default text
    
    local scrW, scrH = ScrW(), ScrH()
    local scale = scrH / 1080
    local btnW = math.min(scrW * 0.9, 450 * scale)
    local btnH = math.max(30, 40 * scale)
    
    btn:SetSize(btnW, btnH)
    btn:SetPos(scrW / 2 - btnW / 2, y)
    
    local color_normal = Color(150, 150, 150)
    local color_text_hover = Color(230, 180, 60) -- Classic Yellow
    local color_overlay_hover = Color(235, 120, 30) -- Deeper Orange
    
    function btn:Paint(w, h)
        local hovered = self:IsHovered()
        local text_color = hovered and color_text_hover or color_normal
        local text_str = text
        
        if hovered then
            -- Button Overlay Background
            surface.SetMaterial(btnMat)
            surface.SetDrawColor(color_overlay_hover.r, color_overlay_hover.g, color_overlay_hover.b, 120)
            
            -- Draw at ideal width to prevent squeezing on narrower buttons
            local idealW = math.max(w, 450 * scale)
            surface.DrawTexturedRect(w/2 - idealW/2, 0, idealW, h)

            -- Selection glow
            for i = 1, 3 do
                draw.SimpleText(text_str, "SoulsMenu", w/2, h/2, Color(text_color.r, text_color.g, text_color.b, 15 / i), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
            end
        end
        
        draw.SimpleText(text_str, "SoulsMenu", w/2, h/2, text_color, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    end
    
    function btn:OnCursorEntered()
        LocalPlayer():EmitSound("gsouls/gsouls-rollover.mp3", 0, 100, 1)
    end

    btn.DoClick = function(s)
        if not silent then
            LocalPlayer():EmitSound("gsouls/gsouls-select.mp3", 0, 100, 1)
        end
        if callback then callback(s) end
    end
    return btn
end

function GSouls:SetupMainBackground(panel)
    if not IsValid(panel) then return end
    
    -- Only set initial fade time once
    panel.FadeStartTime = panel.FadeStartTime or RealTime()
    panel.LogoAlphaMult = panel.LogoAlphaMult or 1
    
    function panel:Paint(w, h)
        local curTime = RealTime()
        local fadeDuration = GSouls.FadeDuration or 2.0
        local alpha = math.Clamp((curTime - self.FadeStartTime) / fadeDuration, 0, 1)

        -- Background
        surface.SetDrawColor(0, 0, 0, 255)
        surface.DrawRect(0, 0, w, h)

        -- Draw Embers
        UpdateEmbers(w, h)
        for _, p in ipairs(embers) do
            local pAlpha = p.color.a * alpha
            
            -- Core ember (slightly brighter)
            surface.SetDrawColor(p.color.r, p.color.g, p.color.b, pAlpha)
            draw.NoTexture()
            surface.DrawRect(p.x, p.y, p.size, p.size)
            
            -- Glow layer (using the sprite)
            surface.SetMaterial(glowMat)
            surface.SetDrawColor(p.color.r, p.color.g, p.color.b, pAlpha * 0.6)
            local glowSize = p.size * 6
            surface.DrawTexturedRect(p.x - glowSize/2, p.y - glowSize/2, glowSize, glowSize)
            
            -- Extra inner glow for intensity
            surface.SetDrawColor(255, 200, 100, pAlpha * 0.4)
            local innerGlow = p.size * 3
            surface.DrawTexturedRect(p.x - innerGlow/2, p.y - innerGlow/2, innerGlow, innerGlow)
        end
        
        local centerX, centerY = w / 2, h / 2
        
        -- Title Logo Image (Relative to 1563x260)
        local baseWidth = w * 0.8 -- 80% of screen width
        local aspectRatio = 260 / 1563
        local imgW, imgH = baseWidth, baseWidth * aspectRatio
        
        -- Logo Alpha (Handles fade in, stays visible during MAIN, fades via multiplier)
        local logoAlpha = 220 * alpha * (self.LogoAlphaMult or 1)
        
        if logoAlpha > 1 then
            surface.SetMaterial(titleMat)
            surface.SetDrawColor(255, 255, 255, logoAlpha)
            surface.DrawTexturedRect(centerX - imgW / 2, h * 0.35 - imgH / 2, imgW, imgH)
        end

        if GSouls.MenuState == "INITIAL" or GSouls.MenuState == "TRANSITION_TO_MAIN" then
            local promptAlpha = 255 -- Static text, no pulsing
            
            -- Smooth fade out when transitioning
            if GSouls.MenuState == "TRANSITION_TO_MAIN" and GSouls.TransitionStartTime then
                local transAlpha = math.Clamp(1 - (curTime - GSouls.TransitionStartTime) / 0.5, 0, 1)
                promptAlpha = promptAlpha * transAlpha
            end
            
            draw.SimpleText("PRESS ANY BUTTON", "SoulsMenu", centerX, h * 0.7, Color(200, 200, 200, promptAlpha * alpha), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        end

        -- Copyright Text
        local copyrightStr = "Dark Souls™, Demon's Souls™, Bloodborne™, Elden Ring™ are trademarks of FromSoftware, Inc. / BANDAI NAMCO / Sony | GSouls created by Dayflare © 2026"
        draw.SimpleText(copyrightStr, "SoulsCopyright", centerX, h - 20, Color(100, 100, 100, 150 * alpha), TEXT_ALIGN_CENTER, TEXT_ALIGN_BOTTOM)

        -- Version Number
        if GSouls.Version then
            draw.SimpleText("Gamemode ver. " .. GSouls.Version, "SoulsCopyright", 40, 40, Color(100, 100, 100, 100 * alpha), TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
        end

        -- Fade in from black overlay (only at start)
        if curTime < self.FadeStartTime + fadeDuration then
            local overlayAlpha = 255 * (1 - alpha)
            surface.SetDrawColor(0, 0, 0, overlayAlpha)
            surface.DrawRect(0, 0, w, h)
        end
    end
end

-- Helper functions for animations
function GSouls:FadeLogo(target, duration)
    if not IsValid(self.MainPanel) then return end
    local start = self.MainPanel.LogoAlphaMult or 0
    local startTime = RealTime()
    hook.Add("Think", "GSoulsLogoFade", function()
        if not IsValid(self.MainPanel) then hook.Remove("Think", "GSoulsLogoFade") return end
        local frac = math.Clamp((RealTime() - startTime) / duration, 0, 1)
        self.MainPanel.LogoAlphaMult = Lerp(frac, start, target)
        if frac >= 1 then hook.Remove("Think", "GSoulsLogoFade") end
    end)
end

function GSouls:FadeTitle(target, duration)
    if not IsValid(self.MainPanel) then return end
    local start = self.MainPanel.TitleAlphaMult or 0
    local startTime = RealTime()
    hook.Add("Think", "GSoulsTitleFade", function()
        if not IsValid(self.MainPanel) then hook.Remove("Think", "GSoulsTitleFade") return end
        local frac = math.Clamp((RealTime() - startTime) / duration, 0, 1)
        self.MainPanel.TitleAlphaMult = Lerp(frac, start, target)
        if frac >= 1 then hook.Remove("Think", "GSoulsTitleFade") end
    end)
end

function GSouls:OpenMainMenu(hasCharacter, charData)
    if IsValid(self.MainPanel) then self.MainPanel:Remove() end
    
    self.HasCharacter = hasCharacter -- Store the state
    self.CharacterData = charData -- Store the saved character info
    
    -- Only stopsound and restart music if not already playing correctly
    if not menuMusic or not menuMusic:IsValid() then
        RunConsoleCommand("stopsound")
        
        timer.Simple(0.1, function()
            if not IsValid(self.MainPanel) then return end
            
            sound.PlayFile("sound/gsouls/gsouls-theme.mp3", "noplay", function(station, errCode, errStr)
                if IsValid(station) then
                    menuMusic = station
                    menuMusic:EnableLooping(true)
                    menuMusic:Play()
                    menuMusic:SetVolume(0.35)
                else
                    print("Error playing menu music: " .. errStr)
                end
            end)
        end)
    end
    
    local scrW, scrH = ScrW(), ScrH()
    
    self.MainPanel = vgui.Create("DPanel")
    self.MainPanel:SetSize(scrW, scrH)
    self.MainPanel:MakePopup()
    self.MainPanel:RequestFocus()
    self.MainPanel.OpenedTime = CurTime()
    
    self.MenuState = "INITIAL"
    self.FadeStartTime = RealTime()
    self.FadeDuration = 2.0
    
    function self.MainPanel:OnRemove()
        if menuMusic and menuMusic:IsValid() then
            menuMusic:Stop()
            menuMusic = nil
        end
    end

    function self.MainPanel:OnKeyCodePressed(key)
        if GSouls.MenuState == "INITIAL" then
            GSouls.MenuState = "TRANSITION_TO_MAIN"
            GSouls.TransitionStartTime = RealTime()
            
            -- Play start sound
            LocalPlayer():EmitSound("gsouls/gsouls-start.mp3", 0, 100, 1)
            
            -- 1.5s total: 0.5s to fade out text + 1s delay
            timer.Simple(1.5, function()
                if IsValid(GSouls.MainPanel) then
                    GSouls.MenuState = "MAIN"
                    GSouls:SetupMainButtons()
                end
            end)
        end
    end

    function self.MainPanel:OnMousePressed(mouse)
        if GSouls.MenuState == "INITIAL" then
            GSouls.MenuState = "TRANSITION_TO_MAIN"
            GSouls.TransitionStartTime = RealTime()
            
            -- Play start sound
            LocalPlayer():EmitSound("gsouls/gsouls-start.mp3", 0, 100, 1)
            
            -- 1.5s total: 0.5s to fade out text + 1s delay
            timer.Simple(1.5, function()
                if IsValid(GSouls.MainPanel) then
                    GSouls.MenuState = "MAIN"
                    GSouls:SetupMainButtons()
                end
            end)
        end
    end
    
    self:SetupMainBackground(self.MainPanel)
    
    -- Initial state: buttons are not created yet
end

function GSouls:SetupMainButtons()
    if not IsValid(self.MainPanel) then return end
    
    local scrW, scrH = ScrW(), ScrH()
    local scale = scrH / 1080
    local startY = scrH * 0.62
    local spacing = 45 * scale
    
    local buttons = {}
    
    -- Check if the player is currently in-game (has a class assigned and NOT in initial join menu)
    local isPlaying = LocalPlayer():GetNWString("GSoulsClass", "") ~= "" and not LocalPlayer():GetNWBool("GSoulsInMenu", false)
    
    if isPlaying then
        -- While playing, show Continue instead of Load/New Game
        table.insert(buttons, { "Continue", function() 
            LocalPlayer():EmitSound("gsouls/gsouls-return.mp3", 0, 100, 1)
            self.MainPanel:AlphaTo(0, 0.2, 0, function()
                if IsValid(self.MainPanel) then
                    self.MainPanel:Remove()
                end
            end)
        end })
        
        -- Also allow loading while in-game
        if self.HasCharacter then
            table.insert(buttons, { "Load Game", function() self:OpenLoadGame() end })
        end
    elseif self.HasCharacter then
        -- On initial join with a save, show Load Game
        table.insert(buttons, { "Load Game", function() self:OpenLoadGame() end })
    else
        -- On initial join without a save, show New Game
        table.insert(buttons, { "New Game", function() self:OpenNewGame() end })
    end

    table.insert(buttons, { "System", function() self:OpenSystem() end })
    table.insert(buttons, { "Help", function() self:OpenHelp() end })
    table.insert(buttons, { "Disconnect", function() RunConsoleCommand("disconnect") end })
    
    for i, data in ipairs(buttons) do
        local btn = CreateDSButton(self.MainPanel, data[1], startY + spacing * (i-1), data[2])
        btn:SetAlpha(0)
        btn:AlphaTo(255, 0.5, 0) -- All buttons fade in at once
    end
end

function GSouls:OpenNewGame()
    -- Fade out current contents
    local children = self.MainPanel:GetChildren()
    for _, child in pairs(children) do
        child:AlphaTo(0, 0.3, 0, function()
            child:Remove()
        end)
    end
    
    -- Fade out logo
    if IsValid(self.MainPanel) then
        local start = self.MainPanel.LogoAlphaMult or 1
        local startTime = RealTime()
        hook.Add("Think", "GSoulsLogoFadeOut", function()
            if not IsValid(self.MainPanel) then hook.Remove("Think", "GSoulsLogoFadeOut") return end
            local frac = math.Clamp((RealTime() - startTime) / 0.3, 0, 1)
            self.MainPanel.LogoAlphaMult = Lerp(frac, start, 0)
            if frac >= 1 then hook.Remove("Think", "GSoulsLogoFadeOut") end
        end)
    end
    
    timer.Simple(0.4, function()
        if not IsValid(self.MainPanel) then return end
        
        self.MainPanel.TitleFadeStart = RealTime()
        self.MainPanel.TitleAlphaMult = 1

        function self.MainPanel:Paint(w, h)
            local curTime = RealTime()
            local alphaFade = math.Clamp((curTime - (self.TitleFadeStart or 0)) / 0.5, 0, 1) * (self.TitleAlphaMult or 1)

            -- Background
            surface.SetDrawColor(0, 0, 0, 255)
            surface.DrawRect(0, 0, w, h)
            
            -- Embers
            UpdateEmbers(w, h)
            for _, p in ipairs(embers) do
                local pAlpha = p.color.a * alphaFade
                surface.SetMaterial(glowMat)
                surface.SetDrawColor(p.color.r, p.color.g, p.color.b, pAlpha * 0.5)
                local glowSize = p.size * 6
                surface.DrawTexturedRect(p.x - glowSize/2, p.y - glowSize/2, glowSize, glowSize)
            end
            
            local alpha = alphaFade * 255
            draw.SimpleText("SELECT CHARACTER", "SoulsLogo", w/2, h * 0.05, Color(200, 200, 200, alpha), TEXT_ALIGN_CENTER, TEXT_ALIGN_TOP)
        end
        
        local all_classes = self:GetAllClasses()
        local classes = {}
        for _, class in ipairs(all_classes) do
            if class.Price == 0 then
                table.insert(classes, class)
            end
        end

        local scale = ScrH() / 1080
        local startY = ScrH() * 0.35
        local spacing = 45 * scale
        
        self.ClassButtons = {}
        for i, class in ipairs(classes) do
            local classBtn = CreateDSButton(self.MainPanel, class.Name, startY + (i-1) * spacing, function()
                self:ShowClassDetails(class)
                self.SelectedClassID = class.ID
            end)
            classBtn:SetAlpha(0)
            classBtn:AlphaTo(255, 0.5, 0)
            self.ClassButtons[class.ID] = classBtn
        end
        
        local backBtn = CreateDSButton(self.MainPanel, "Back", ScrH() - 80 * scale, function()
            -- Play return sound
            LocalPlayer():EmitSound("gsouls/gsouls-return.mp3", 0, 100, 1)

            -- Smoothly go back
            local currentChildren = self.MainPanel:GetChildren()
            for _, child in pairs(currentChildren) do
                child:AlphaTo(0, 0.3, 0, function() child:Remove() end)
            end

            -- Fade out title text
            self:FadeTitle(0, 0.3)

            timer.Simple(0.4, function()
                if IsValid(self.MainPanel) then
                    GSouls.MenuState = "MAIN"
                    
                    -- Fade logo back in
                    self:FadeLogo(1, 0.3)

                    GSouls:SetupMainBackground(self.MainPanel)
                    GSouls:SetupMainButtons()
                end
            end)
        end, true)
        backBtn:SetAlpha(0)
        backBtn:AlphaTo(255, 0.5, 0.1)
        
        -- Automatically show details of the first class
        if classes[1] then
            self:ShowClassDetails(classes[1])
            self.SelectedClassID = classes[1].ID
        end
    end)
end

function GSouls:OpenLoadGame()
    -- Fade out current contents
    local children = self.MainPanel:GetChildren()
    for _, child in pairs(children) do
        child:AlphaTo(0, 0.3, 0, function()
            child:Remove()
        end)
    end
    
    -- Fade out logo
    if IsValid(self.MainPanel) then
        local start = self.MainPanel.LogoAlphaMult or 1
        local startTime = RealTime()
        hook.Add("Think", "GSoulsLogoFadeOut", function()
            if not IsValid(self.MainPanel) then hook.Remove("Think", "GSoulsLogoFadeOut") return end
            local frac = math.Clamp((RealTime() - startTime) / 0.3, 0, 1)
            self.MainPanel.LogoAlphaMult = Lerp(frac, start, 0)
            if frac >= 1 then hook.Remove("Think", "GSoulsLogoFadeOut") end
        end)
    end
    
    timer.Simple(0.4, function()
        if not IsValid(self.MainPanel) then return end
        
        self.MainPanel.TitleFadeStart = RealTime()
        self.MainPanel.TitleAlphaMult = 1

        function self.MainPanel:Paint(w, h)
            local curTime = RealTime()
            local alphaFade = math.Clamp((curTime - (self.TitleFadeStart or 0)) / 0.5, 0, 1) * (self.TitleAlphaMult or 1)

            -- Background
            surface.SetDrawColor(0, 0, 0, 255)
            surface.DrawRect(0, 0, w, h)
            
            -- Embers
            UpdateEmbers(w, h)
            for _, p in ipairs(embers) do
                local pAlpha = p.color.a * alphaFade
                surface.SetMaterial(glowMat)
                surface.SetDrawColor(p.color.r, p.color.g, p.color.b, pAlpha * 0.5)
                local glowSize = p.size * 6
                surface.DrawTexturedRect(p.x - glowSize/2, p.y - glowSize/2, glowSize, glowSize)
            end
            
            local alpha = alphaFade * 255
            draw.SimpleText("LOAD CHARACTER", "SoulsLogo", w/2, h * 0.05, Color(200, 200, 200, alpha), TEXT_ALIGN_CENTER, TEXT_ALIGN_TOP)
        end
        
        local scale = ScrH() / 1080
        local backBtn = CreateDSButton(self.MainPanel, "Back", ScrH() - 80 * scale, function()
            -- Play return sound
            LocalPlayer():EmitSound("gsouls/gsouls-return.mp3", 0, 100, 1)

            -- Smoothly go back
            local currentChildren = self.MainPanel:GetChildren()
            for _, child in pairs(currentChildren) do
                child:AlphaTo(0, 0.3, 0, function() child:Remove() end)
            end

            -- Fade out title text
            self:FadeTitle(0, 0.3)

            timer.Simple(0.4, function()
                if IsValid(self.MainPanel) then
                    GSouls.MenuState = "MAIN"
                    
                    -- Fade logo back in
                    self:FadeLogo(1, 0.3)

                    GSouls:SetupMainBackground(self.MainPanel)
                    GSouls:SetupMainButtons()
                end
            end)
        end, true)
        backBtn:SetAlpha(0)
        backBtn:AlphaTo(255, 0.5, 0.1)
        
        -- Show details of the saved character
        if self.CharacterData then
            self:ShowLoadDetails(self.CharacterData)
        end
    end)
end

function GSouls:ShowLoadDetails(charData)
    local class = self:GetClass(charData.classID)
    if not class then return end

    local scrW, scrH = ScrW(), ScrH()
    local scale = scrH / 1080
    
    self.DetailsArea = vgui.Create("DPanel", self.MainPanel)
    self.DetailsArea:SetSize(scrW, scrH)
    self.DetailsArea:SetAlpha(0)
    self.DetailsArea:AlphaTo(255, 0.4, 0)
    self.DetailsArea:SetZPos(-1) -- Behind buttons
    
    function self.DetailsArea:Paint(w, h)
        surface.SetDrawColor(0, 0, 0, 0)
        surface.DrawRect(0, 0, w, h)
    end
    
    -- 3D Model View (Left Side)
    local mdlPanel = vgui.Create("DModelPanel", self.DetailsArea)
    mdlPanel:SetSize(scrW * 0.45, scrH * 0.85)
    mdlPanel:SetPos(scrW * 0.02, scrH * 0.1)
    mdlPanel:SetModel(class.Model)
    mdlPanel:SetFOV(35)
    mdlPanel:SetCamPos(Vector(140, 8, 38))
    mdlPanel:SetLookAt(Vector(0, 8, 34))
    
    mdlPanel:SetDirectionalLight(BOX_TOP, Color(255, 255, 255))
    mdlPanel:SetDirectionalLight(BOX_FRONT, Color(255, 220, 150))
    mdlPanel:SetAmbientLight(Color(80, 80, 80))
    
    function mdlPanel:LayoutEntity(ent)
        ent:SetSequence(ent:LookupSequence("idle") or 0)
        self:RunAnimation()
    end
    
    -- Stats Panel (Right Side)
    local statsPanel = vgui.Create("DPanel", self.DetailsArea)
    local statsW = math.min(scrW * 0.45, 450 * scale)
    local statsH = math.min(scrH * 0.8, 620 * scale)
    statsPanel:SetSize(statsW, statsH)
    statsPanel:SetPos(scrW - statsW - (scrW * 0.05), (scrH - statsH) / 2)
    
    function statsPanel:Paint(w, h)
        local alpha = self:GetParent():GetAlpha()
        local padding = 50 * scale
        
        surface.SetDrawColor(10, 10, 10, 220 * (alpha / 255))
        surface.DrawRect(0, 0, w, h)
        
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
        
        local currentY = 30 * scale
        draw.SimpleText(class.Name:upper(), "SoulsMenu", padding, currentY, Color(230, 180, 60, alpha))
        
        -- Get derived stats for accurate preview
        local stats = GSouls:GetDerivedStats(charData.attributes, class.NPCClass)

        currentY = currentY + 45 * scale
        -- Level and XP
        draw.SimpleText("LEVEL", "SoulsStats", padding + 15 * scale, currentY, Color(150, 150, 150, alpha))
        draw.SimpleText(charData.level, "SoulsStats", w - padding - 15 * scale, currentY, Color(230, 180, 60, alpha), TEXT_ALIGN_RIGHT)
        
        currentY = currentY + 25 * scale
        draw.SimpleText("HEALTH (HP)", "SoulsStats", padding + 15 * scale, currentY, Color(150, 150, 150, alpha))
        draw.SimpleText(stats.HP, "SoulsStats", w - padding - 15 * scale, currentY, Color(255, 100, 100, alpha), TEXT_ALIGN_RIGHT)

        currentY = currentY + 25 * scale
        draw.SimpleText("SOULS", "SoulsStats", padding + 15 * scale, currentY, Color(150, 150, 150, alpha))
        draw.SimpleText(string.Comma(charData.souls), "SoulsStats", w - padding - 15 * scale, currentY, Color(230, 180, 60, alpha), TEXT_ALIGN_RIGHT)

        currentY = currentY + 25 * scale
        draw.SimpleText("EXPERIENCE (XP)", "SoulsStats", padding + 15 * scale, currentY, Color(150, 150, 150, alpha))
        draw.SimpleText(string.Comma(charData.xp), "SoulsStats", w - padding - 15 * scale, currentY, Color(100, 200, 255, alpha), TEXT_ALIGN_RIGHT)
        
        -- Attributes Header
        currentY = currentY + 40 * scale
        surface.SetDrawColor(200, 160, 50, 80 * (alpha / 255))
        surface.DrawRect(padding, currentY, w - (padding * 2), 1)
        
        currentY = currentY + 20 * scale
        draw.SimpleText("ATTRIBUTES", "SoulsMenu", padding, currentY, Color(150, 150, 150, alpha))
        
        currentY = currentY + 40 * scale
        for _, attr in ipairs(GSouls.Attributes) do
            local val = charData.attributes[attr] or 10
            draw.SimpleText(attr:upper(), "SoulsStats", padding + 15 * scale, currentY, Color(180, 180, 180, alpha))
            draw.SimpleText(val, "SoulsStats", w - padding - 15 * scale, currentY, Color(230, 180, 60, alpha), TEXT_ALIGN_RIGHT)
            currentY = currentY + 24 * scale
        end
        
        -- Estus
        currentY = currentY + 30 * scale
        draw.SimpleText("ESTUS FLASKS", "SoulsStats", padding + 15 * scale, currentY, Color(100, 200, 255, alpha))
        draw.SimpleText(charData.estus, "SoulsStats", w - padding - 15 * scale, currentY, Color(100, 200, 255, alpha), TEXT_ALIGN_RIGHT)
    end

    -- Confirm Button
    local confirmBtn = CreateDSButton(self.MainPanel, "Journey Forth", scrH - 120 * scale, function()
        self.MainPanel:AlphaTo(0, 0.5, 0, function()
            self.MainPanel:Remove()
        end)
        
        net.Start("gsouls_load_game")
        net.SendToServer()
    end)
    confirmBtn:SetAlpha(0)
    confirmBtn:AlphaTo(255, 0.5, 0.05)

    -- Delete Button
    local deleteBtn = CreateDSButton(self.DetailsArea, "Delete Character", 0, function()
        GSouls:ShowConfirmation("DELETE CHARACTER?", "This action is permanent and cannot be undone. All progress will be lost.", function()
            net.Start("gsouls_delete_character")
            net.SendToServer()
        end)
    end)
    deleteBtn:SetSize(statsW, 40 * scale)
    deleteBtn:SetPos(scrW - statsW - (scrW * 0.05), (scrH - statsH) / 2 + statsH + 15 * scale)
    deleteBtn:SetAlpha(0)
    deleteBtn:AlphaTo(255, 0.5, 0.05)
    
    self.DetailsArea.OnRemove = function()
        if IsValid(confirmBtn) then confirmBtn:Remove() end
        if IsValid(deleteBtn) then deleteBtn:Remove() end
    end
end

function GSouls:OpenHelp()
    -- Fade out current contents
    local children = self.MainPanel:GetChildren()
    for _, child in pairs(children) do
        child:AlphaTo(0, 0.3, 0, function()
            child:Remove()
        end)
    end
    
    -- Fade out logo
    self:FadeLogo(0, 0.3)
    
    timer.Simple(0.4, function()
        if not IsValid(self.MainPanel) then return end
        
        self.MainPanel.TitleFadeStart = RealTime()
        self.MainPanel.TitleAlphaMult = 1

        function self.MainPanel:Paint(w, h)
            local curTime = RealTime()
            local alphaFade = math.Clamp((curTime - (self.TitleFadeStart or 0)) / 0.5, 0, 1) * (self.TitleAlphaMult or 1)

            -- Background
            surface.SetDrawColor(0, 0, 0, 255)
            surface.DrawRect(0, 0, w, h)
            
            -- Embers
            UpdateEmbers(w, h)
            for _, p in ipairs(embers) do
                local pAlpha = p.color.a * alphaFade
                surface.SetMaterial(glowMat)
                surface.SetDrawColor(p.color.r, p.color.g, p.color.b, pAlpha * 0.5)
                local glowSize = p.size * 6
                surface.DrawTexturedRect(p.x - glowSize/2, p.y - glowSize/2, glowSize, glowSize)
            end
            
            draw.SimpleText("GAMEPLAY GUIDE", "SoulsLogo", w/2, h * 0.05, Color(200, 200, 200, 255 * alphaFade), TEXT_ALIGN_CENTER, TEXT_ALIGN_TOP)
        end
        
        local scrW, scrH = ScrW(), ScrH()
        local scale = scrH / 1080
        
        -- Container Panel for standard Souls-like frame
        local container = vgui.Create("DPanel", self.MainPanel)
        container:SetSize(scrW * 0.6, scrH * 0.65)
        container:SetPos(scrW * 0.2, (scrH - (scrH * 0.65)) / 2 + 30 * scale)
        container:SetAlpha(0)
        container:AlphaTo(255, 0.5, 0)
        
        function container:Paint(w, h)
            local alpha = self:GetAlpha()
            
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

        -- Scroll Panel for comprehensive content
        local scroll = vgui.Create("DScrollPanel", container)
        scroll:Dock(FILL)
        scroll:DockMargin(30 * scale, 30 * scale, 30 * scale, 30 * scale)

        -- Style the scrollbar
        local sbar = scroll:GetVBar()
        function sbar:Paint(w, h) end
        function sbar.btnUp:Paint(w, h) end
        function sbar.btnDown:Paint(w, h) end
        function sbar.btnGrip:Paint(w, h)
            surface.SetDrawColor(100, 100, 100, 100)
            surface.DrawRect(w * 0.4, 0, w * 0.2, h)
        end

        local guide = {
            { "CONTROLS", "Mastering your character's movement is vital for survival:\n• F: Interact\n• CTRL: Lock On\n• M1: Attack\n• M2: Shield\n• Shift + M2: Parry\n• E: Kick\n• SPACEBAR: Dodge Roll & Jump\n• R: Quick Item\n• ALT: Alt Walk\n• F4: Guild Menu\n• G: Emotes Menu" },
            { "THE WORLD OF GSOULS", "The world is divided into three primary areas of varying difficulty. Each area contains various mini-bosses, main bosses, and unique dungeons. Main bosses are rotated every week. To unlock a dungeon, you must acquire a Dungeon Key, which can be acquired by defeating mini-bosses in the area." },
            { "GUILDS", "Players can create Guilds and invite others to join them. Guilds are a great way to connect with players more closely and coordinate strategies. Access the Guild Menu using F4." },
            { "TRADING", "Players can trade with each other for consumable items, rings, talismans, and even key items. This is a vital part of the economy and survival." },
            { "THE JOURNEY BEGINS", "Welcome to GSouls. Your adventure starts with choosing a Character Class. This is a foundational choice - each class starts with unique Attributes (Stats) and Starting Equipment. Choose a class that matches your preferred playstyle, whether it's the high-vitality Knight or the versatile Warrior. Note: This choice is permanent for your current character slot until you Prestige or delete them." },
            { "SOULS & EXPERIENCE (XP)", "Souls are the primary currency of GSouls, earned by defeating enemies. They are used to purchase items and equipment from merchants. Experience (XP) is a separate resource earned through combat and exploration, used specifically for leveling up your Attributes at a Bonfire. While you risk losing your current Soul count upon death, your earned XP is permanent." },
            { "THE BONFIRE: YOUR SANCTUARY", "Bonfires are rare safe havens scattered throughout the world. Resting at a Bonfire will fully restore your Health, Stamina, and Estus Flasks. While resting at a Bonfire, you are completely shielded from all damage. Unlike other lands, resting here will NOT cause defeated enemies to respawn. You must visit a Bonfire to access the Leveling Menu and increase your stats." },
            { "ATTRIBUTES & LEVELING", "There are several key attributes you can increase: \n• VITALITY: Increases your maximum Health.\n• ENDURANCE: Increases your maximum Stamina and equipment load.\n• STRENGTH & DEXTERITY: Required for using heavy or fast weapons and increases their damage.\n• ATTUNEMENT, INTELLIGENCE, & FAITH: Necessary for those who seek to master magic, miracles, and sorceries.\n• RESISTANCE: Increases your defense and resistance to status effects." },
            { "MASTERING COMBAT", "Combat is slow, tactical, and punishing. Button-mashing will lead to a swift death. \n• STAMINA: Every action (attacking, blocking, rolling) consumes Stamina. If it runs out, you are vulnerable.\n• DODGE ROLL: Your primary defensive tool. Rolling provides 'i-frames' (invincibility frames) where you cannot be hit.\n• PARRYING: Time your block perfectly against an enemy attack to stagger them, opening them up for a devastating 'Riposte' (critical hit). Note: Not all enemies can be parried, and each enemy reacts differently to your actions.\n• ATTACK COMBINATIONS: Master your weapon's flow. Sprinting while attacking triggers a unique 'Running Attack' with distinct range and speed. Additionally, holding M1 allows you to attack nonstop; while these continuous strikes deal slightly less damage, every second attack in the chain features a wider spread and longer range." },
            { "ESTUS FLASKS", "The Estus Flask is your primary source of healing. It has limited charges that only refill when you rest at a Bonfire. Use them sparingly during long treks between checkpoints." },
            { "WEAPON SYSTEM", "In GSouls, you do not start with a default inventory of Garry's Mod weapons. You must use the weapons provided by your class or find/buy new ones in the world. Different weapons have different 'movesets' - master the timing of your specific blade or shield." },
            { "DRGBASE INTEGRATION", "GSouls utilizes the DrGBase framework for its NPCs. This means enemies are smarter, more reactive, and capable of complex behaviors like blocking, dodging, and using special abilities. Every encounter requires focus." },
            { "JOLLY COOPERATION", "The world of GSouls is designed for cooperative play. You can team up with other players to tackle difficult areas or coordinate strategy for massive Boss Battles. Some bosses are nearly impossible to defeat alone." },
            { "ECONOMY & MICROTRANSACTIONS", "Souls are earned through gameplay, but certain special characters may be available via the Shop. We strive to keep the game balanced - victory cannot be bought, only earned through skill." },
            { "PRESTIGE SYSTEM", "Once you reach a sufficiently high level, you may choose to Prestige. This resets your character's level and attributes to their starting values but grants permanent, powerful upgrades that persist through death - such as increased Estus capacity." }
        }

        for _, section in ipairs(guide) do
            local header = scroll:Add("DLabel")
            header:SetText(section[1])
            header:SetFont("SoulsMenu")
            header:SetTextColor(Color(200, 160, 50))
            header:Dock(TOP)
            header:DockMargin(0, 0, 0, 5 * scale)
            header:SizeToContents()

            local desc = scroll:Add("DLabel")
            local wrapped = GSouls:WrapText(section[2], "SoulsStats", (scrW * 0.6) - 80 * scale)
            desc:SetText(wrapped)
            desc:SetFont("SoulsStats")
            desc:SetTextColor(Color(200, 200, 200))
            desc:SetAutoStretchVertical(true)
            desc:Dock(TOP)
            desc:DockMargin(10 * scale, 0, 0, 25 * scale)
            desc:SizeToContents()
        end
        
        local backBtn = CreateDSButton(self.MainPanel, "Back", scrH - 100 * scale, function()
            -- Play return sound
            LocalPlayer():EmitSound("gsouls/gsouls-return.mp3", 0, 100, 1)

            local currentChildren = self.MainPanel:GetChildren()
            for _, child in pairs(currentChildren) do
                child:AlphaTo(0, 0.3, 0, function() child:Remove() end)
            end

            -- Fade out title text
            self:FadeTitle(0, 0.3)

            timer.Simple(0.4, function()
                if IsValid(self.MainPanel) then
                    GSouls.MenuState = "MAIN"

                    -- Fade logo back in
                    self:FadeLogo(1, 0.3)

                    GSouls:SetupMainBackground(self.MainPanel)
                    GSouls:SetupMainButtons()
                end
            end)
        end, true)
        backBtn:SetAlpha(0)
        backBtn:AlphaTo(255, 0.5, 0)
    end)
end

function GSouls:OpenSystem()
    -- Fade out current contents
    local children = self.MainPanel:GetChildren()
    for _, child in pairs(children) do
        child:AlphaTo(0, 0.3, 0, function()
            child:Remove()
        end)
    end
    
    -- Fade out logo
    self:FadeLogo(0, 0.3)
    
    timer.Simple(0.4, function()
        if not IsValid(self.MainPanel) then return end
        
        self.MainPanel.TitleFadeStart = RealTime()
        self.MainPanel.TitleAlphaMult = 1

        function self.MainPanel:Paint(w, h)
            local curTime = RealTime()
            local alphaFade = math.Clamp((curTime - (self.TitleFadeStart or 0)) / 0.5, 0, 1) * (self.TitleAlphaMult or 1)

            -- Background
            surface.SetDrawColor(0, 0, 0, 255)
            surface.DrawRect(0, 0, w, h)
            
            -- Embers
            UpdateEmbers(w, h)
            for _, p in ipairs(embers) do
                local pAlpha = p.color.a * alphaFade
                surface.SetMaterial(glowMat)
                surface.SetDrawColor(p.color.r, p.color.g, p.color.b, pAlpha * 0.5)
                local glowSize = p.size * 6
                surface.DrawTexturedRect(p.x - glowSize/2, p.y - glowSize/2, glowSize, glowSize)
            end
        end

        local scrW, scrH = ScrW(), ScrH()
        local scale = scrH / 1080
        local frameW, frameH = scrW * 0.7, scrH * 0.65
        local frameX, frameY = (scrW - frameW) / 2, (scrH - frameH) / 2 + 40 * scale -- Lowered container

        -- Header Logic
        local header = vgui.Create("DPanel", self.MainPanel)
        header:SetSize(frameW, 60 * scale)
        header:SetPos(frameX, frameY - 80 * scale) -- Increased gap to 30px
        header:SetAlpha(0)
        header:AlphaTo(255, 0.5, 0)

        function header:Paint(w, h)
            local alpha = self:GetAlpha() / 255
            draw.SimpleText("SYSTEM SETTINGS", "SoulsHeader", 0, 0, Color(220, 220, 220, 255 * alpha), TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
        end

        -- Main Settings Frame
        local container = vgui.Create("DPanel", self.MainPanel)
        container:SetSize(frameW, frameH)
        container:SetPos(frameX, frameY)
        container:SetAlpha(0)
        container:AlphaTo(255, 0.5, 0.1)

        function container:Paint(w, h)
            local alpha = self:GetAlpha() / 255
            
            -- Background
            surface.SetDrawColor(10, 10, 10, 220 * alpha)
            surface.DrawRect(0, 0, w, h)
            
            -- Frame
            surface.SetDrawColor(50, 50, 50, 255 * alpha)
            surface.DrawOutlinedRect(0, 0, w, h, 2)
            
            -- Corner highlights
            surface.SetDrawColor(80, 80, 80, 255 * alpha)
            surface.DrawRect(0, 0, 15, 2)
            surface.DrawRect(0, 0, 2, 15)
            surface.DrawRect(w - 15, 0, 15, 2)
            surface.DrawRect(w - 2, 0, 2, 15)
            surface.DrawRect(0, h - 2, 15, 2)
            surface.DrawRect(0, h - 15, 2, 15)
            surface.DrawRect(w - 15, h - 2, 15, 2)
            surface.DrawRect(w - 2, h - 15, 2, 15)
            
            -- Scrollbar area background line
            surface.SetDrawColor(30, 30, 30, 100 * alpha)
            for i = 0, h, 40 * scale do
                surface.DrawRect(0, i, w, 1)
            end
        end

        -- Scroll Panel for Settings
        local scroll = vgui.Create("DScrollPanel", container)
        scroll:Dock(FILL)
        scroll:DockMargin(40 * scale, 40 * scale, 40 * scale, 60 * scale)

        -- Styling Scrollbar
        local sbar = scroll:GetVBar()
        function sbar:Paint(w, h) end
        function sbar.btnUp:Paint(w, h) end
        function sbar.btnDown:Paint(w, h) end
        function sbar.btnGrip:Paint(w, h)
            surface.SetDrawColor(100, 100, 100, 100)
            surface.DrawRect(w * 0.4, 0, w * 0.2, h)
        end

        local settings = {
            { cat = "AUDIO", items = {
                { name = "Music Volume", convar = "gsouls_music_volume", type = "slider" },
                { name = "SFX Volume", convar = "gsouls_sfx_volume", type = "slider" },
            }},
            { cat = "VIDEO", items = {
                { name = "Draw Shadows", convar = "r_shadows", type = "toggle" },
                { name = "Anti-Aliasing", convar = "r_fxaa", type = "toggle" },
                { name = "Bloom Effect", convar = "pp_pbb", type = "toggle" },
                { name = "Screen Space Reflections", convar = "r_ssr", type = "toggle" },
                { name = "Ambient Occlusion", convar = "pp_ssao_plus", type = "toggle" },
            }},
            { cat = "GAMEPLAY", items = {
                { name = "Screen Shake", convar = "gsouls_camshake", type = "toggle" },
                { name = "Tutorial Prompts", convar = "gsouls_show_tutorials", type = "toggle" },
            }},
            { cat = "SYSTEM", items = {
                { name = "Garry's Mod Settings", type = "button", btnText = "OPEN OPTIONS", callback = function() 
                    allowGModMenu = true
                    gui.ActivateGameUI()
                    RunConsoleCommand("gamemenucommand", "OpenOptionsDialog")
                end },
            }}
        }

        for _, group in ipairs(settings) do
            local catLabel = scroll:Add("DLabel")
            catLabel:SetText(group.cat)
            catLabel:SetFont("SoulsMenu")
            catLabel:SetTextColor(Color(120, 120, 120))
            catLabel:Dock(TOP)
            catLabel:DockMargin(0, 30 * scale, 0, 15 * scale) -- Increased margin
            catLabel:SizeToContents()

            for _, item in ipairs(group.items) do
                local row = scroll:Add("DPanel")
                row:SetTall(45 * scale) -- Increased from 40
                row:Dock(TOP)
                row:DockPadding(25 * scale, 0, 25 * scale, 0)
                
                function row:Paint(w, h)
                    local hovered = self:IsHovered() or self:HasHierarchicalFocus()
                    if hovered then
                        surface.SetDrawColor(235, 120, 30, 40)
                        surface.DrawRect(0, 0, w, h)
                        
                        -- Selection border
                        surface.SetDrawColor(235, 120, 30, 100)
                        surface.DrawRect(0, 0, 4, h)
                    end
                end

                function row:OnCursorEntered()
                    LocalPlayer():EmitSound("gsouls/gsouls-rollover.mp3", 0, 100, 1)
                end

                local label = vgui.Create("DLabel", row)
                label:SetText(item.name)
                label:SetFont("SoulsStats")
                label:SetTextColor(Color(200, 200, 200))
                label:Dock(LEFT)
                label:SizeToContents()

                if item.type == "slider" then
                    -- Dedicated value label (Created first to be on far right)
                    local valLabel = vgui.Create("DLabel", row)
                    valLabel:SetFont("SoulsStats")
                    valLabel:SetTextColor(Color(150, 150, 150))
                    valLabel:Dock(RIGHT)
                    valLabel:SetWide(60 * scale)
                    valLabel:SetContentAlignment(6) -- Middle Right
                    valLabel:SetText("0.50")

                    local slider = vgui.Create("DNumSlider", row)
                    slider:SetWide(250 * scale)
                    slider:Dock(RIGHT)
                    slider:SetText("")
                    slider:SetMin(item.min or 0)
                    slider:SetMax(item.max or 1)
                    slider:SetDecimals(2)
                    slider:SetConVar(item.convar)
                    
                    -- Hide default elements aggressively
                    slider.Label:SetVisible(false)
                    slider.Label:SetWide(0)
                    slider.TextArea:SetVisible(false)
                    slider.TextArea:SetWide(0)
                    
                    -- Sync logic
                    function slider:OnValueChanged(val)
                        valLabel:SetText(string.format("%.2f", val))
                    end

                    function slider.Slider:OnMousePressed(mousecode)
                        self.BaseClass.OnMousePressed(self, mousecode)
                        LocalPlayer():EmitSound("gsouls/gsouls-select.mp3", 0, 100, 1)
                    end
                    
                    -- Hover logic
                    function row:Think()
                        local hovered = self:IsHovered() or slider:IsHovered()
                        local col = hovered and Color(230, 180, 60) or Color(150, 150, 150)
                        valLabel:SetTextColor(col)
                    end

                    -- Force initial value
                    local cv = GetConVar(item.convar)
                    local val = cv and cv:GetFloat() or 0.5
                    slider:SetValue(val)
                    valLabel:SetText(string.format("%.2f", val))

                    -- Slider Bar
                    function slider.Slider:Paint(w, h)
                        surface.SetDrawColor(50, 50, 50, 255)
                        surface.DrawRect(0, h/2 - 1, w, 2)
                    end
                    
                    -- Slider Knob
                    function slider.Slider.Knob:Paint(w, h)
                        surface.SetDrawColor(230, 180, 60, 255)
                        surface.DrawRect(w/2 - 2, 0, 4, h)
                    end
                elseif item.type == "toggle" then
                    local toggle = vgui.Create("DCheckBox", row)
                    toggle:SetSize(24 * scale, 24 * scale)
                    toggle:Dock(RIGHT)
                    toggle:DockMargin(0, 8 * scale, 0, 8 * scale)
                    
                    function toggle:Paint(w, h)
                        surface.SetDrawColor(50, 50, 50, 255)
                        surface.DrawOutlinedRect(0, 0, w, h, 2)
                        
                        if self:GetChecked() then
                            surface.SetDrawColor(230, 180, 60, 255)
                            surface.DrawRect(4, 4, w - 8, h - 8)
                        end
                    end

                    -- Force initial value from ConVar without triggering sound
                    local cv = GetConVar(item.convar)
                    if cv then
                        toggle:SetChecked(cv:GetBool())
                    end

                    -- Now add the change sound after initial state is set
                    function toggle:OnChange(val)
                        LocalPlayer():EmitSound("gsouls/gsouls-select.mp3", 0, 100, 1)
                        RunConsoleCommand(item.convar, val and "1" or "0")
                    end
                elseif item.type == "button" then
                    local sbtn = CreateDSButton(row, item.btnText or "OPEN", 7 * scale, item.callback)
                    sbtn:SetSize(300 * scale, 30 * scale)
                    sbtn:Dock(RIGHT)
                end
            end
        end

        -- Footer Buttons (OK / Defaults)
        local footer = vgui.Create("DPanel", container)
        footer:SetSize(frameW, 80 * scale) -- Increased from 60
        footer:Dock(BOTTOM)
        footer:SetPaintBackground(false)

        local applyBtn = CreateDSButton(footer, "APPLY", 20 * scale, function() -- Adjusted y from 15 to 20
            -- Play return sound
            LocalPlayer():EmitSound("gsouls/gsouls-return.mp3", 0, 100, 1)
            
            -- Smoothly go back
            local currentChildren = self.MainPanel:GetChildren()
            for _, child in pairs(currentChildren) do
                child:AlphaTo(0, 0.3, 0, function() child:Remove() end)
            end

            -- Fade out title text
            self:FadeTitle(0, 0.3)

            timer.Simple(0.4, function()
                if IsValid(self.MainPanel) then
                    GSouls.MenuState = "MAIN"
                    
                    -- Fade logo back in
                    self:FadeLogo(1, 0.3)

                    GSouls:SetupMainBackground(self.MainPanel)
                    GSouls:SetupMainButtons()
                end
            end)
        end, true)
        applyBtn:SetSize(300 * scale, 40 * scale)
        applyBtn:SetPos(frameW/2 - 310 * scale, 20 * scale)
        
        local defBtn = CreateDSButton(footer, "DEFAULTS", 20 * scale, function()
            for _, group in ipairs(settings) do
                for _, item in ipairs(group.items) do
                    if item.convar then
                        local cv = GetConVar(item.convar)
                        if cv then 
                            RunConsoleCommand(item.convar, cv:GetDefault())
                        end
                    end
                end
            end
            
            -- Refresh the menu to show reverted values
            self:OpenSystem()
        end)
        defBtn:SetSize(300 * scale, 40 * scale)
        defBtn:SetPos(frameW/2 + 10 * scale, 20 * scale)

        function self.MainPanel:OnKeyCodePressed(key)
            if key == KEY_Q then
                okBtn:DoClick()
            end
        end
    end)
end

function GSouls:ShowClassDetails(class)
    if IsValid(self.DetailsArea) then 
        self.DetailsArea:AlphaTo(0, 0.2, 0, function()
            self.DetailsArea:Remove()
            self:CreateDetailsPanel(class)
        end)
    else
        self:CreateDetailsPanel(class)
    end
end

function GSouls:CreateDetailsPanel(class)
    local scrW, scrH = ScrW(), ScrH()
    local scale = scrH / 1080
    
    self.DetailsArea = vgui.Create("DPanel", self.MainPanel)
    self.DetailsArea:SetSize(scrW, scrH)
    self.DetailsArea:SetAlpha(0)
    self.DetailsArea:AlphaTo(255, 0.4, 0)
    self.DetailsArea:SetZPos(-1) -- Behind buttons
    
    function self.DetailsArea:Paint(w, h)
        -- Semi-transparent background for stats area
        surface.SetDrawColor(0, 0, 0, 0) -- Invisible background, we just draw content
        surface.DrawRect(0, 0, w, h)
    end
    
    -- 3D Model View (Left Side)
    local mdlPanel = vgui.Create("DModelPanel", self.DetailsArea)
    mdlPanel:SetSize(scrW * 0.45, scrH * 0.85)
    mdlPanel:SetPos(scrW * 0.02, scrH * 0.1)
    mdlPanel:SetModel(class.Model)
    mdlPanel:SetFOV(35)
    mdlPanel:SetCamPos(Vector(140, 8, 38)) -- Moved Y from 15 to 8 to shift model right
    mdlPanel:SetLookAt(Vector(0, 8, 34)) -- Adjusted focal point
    
    -- Dramatic Lighting
    mdlPanel:SetDirectionalLight(BOX_TOP, Color(255, 255, 255))
    mdlPanel:SetDirectionalLight(BOX_FRONT, Color(255, 220, 150))
    mdlPanel:SetAmbientLight(Color(80, 80, 80)) -- Slight reduction for better drama
    
    function mdlPanel:LayoutEntity(ent)
        ent:SetSequence(ent:LookupSequence("idle") or 0)
        self:RunAnimation()
    end
    
    -- Stats Panel (Right Side)
    local statsPanel = vgui.Create("DPanel", self.DetailsArea)
    local statsW = math.min(scrW * 0.45, 450 * scale)
    local statsH = math.min(scrH * 0.8, 620 * scale)
    statsPanel:SetSize(statsW, statsH)
    statsPanel:SetPos(scrW - statsW - (scrW * 0.05), (scrH - statsH) / 2)
    
    function statsPanel:Paint(w, h)
        local alpha = self:GetParent():GetAlpha()
        local padding = 50 * scale -- Reduced padding (60 -> 50)
        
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

        -- Content
        local currentY = 30 * scale -- Reduced start (40 -> 30)
        draw.SimpleText(class.Name:upper(), "SoulsMenu", padding, currentY, Color(230, 180, 60, alpha))
        
        currentY = currentY + 40 * scale -- Reduced gap (45 -> 40)
        local wrappedDesc = GSouls:WrapText(class.Description, "SoulsStats", w - (padding * 2))
        draw.DrawText(wrappedDesc, "SoulsStats", padding, currentY, Color(200, 200, 200, alpha), TEXT_ALIGN_LEFT)
        
        -- Get text height for spacing
        surface.SetFont("SoulsStats")
        local _, lineH = surface.GetTextSize("A")
        local descLines = table.Count(string.Explode("\n", wrappedDesc))
        local descHeight = descLines * lineH
        
        -- Stats Header
        currentY = currentY + descHeight + 25 * scale -- Reduced gap (30 -> 25)
        surface.SetDrawColor(200, 160, 50, 80 * (alpha / 255))
        surface.DrawRect(padding, currentY, w - (padding * 2), 1)
        
        currentY = currentY + 20 * scale -- Reduced gap (25 -> 20)
        draw.SimpleText("ATTRIBUTES", "SoulsMenu", padding, currentY, Color(150, 150, 150, alpha))
        
        currentY = currentY + 35 * scale -- Reduced gap (45 -> 35)
        -- Individual Stats
        for _, attr in ipairs(GSouls.Attributes) do
            local val = class.Stats[attr] or 10
            draw.SimpleText(attr:upper(), "SoulsStats", padding + 15 * scale, currentY, Color(180, 180, 180, alpha))
            draw.SimpleText(val, "SoulsStats", w - padding - 15 * scale, currentY, Color(230, 180, 60, alpha), TEXT_ALIGN_RIGHT)
            currentY = currentY + 24 * scale -- Reduced stat gap (28 -> 24)
        end
        
        -- Estus
        currentY = currentY + 25 * scale -- Reduced gap (35 -> 25)
        draw.SimpleText("STARTING ESTUS", "SoulsStats", padding + 15 * scale, currentY, Color(100, 200, 255, alpha))
        draw.SimpleText(class.StartingFlasks, "SoulsStats", w - padding - 15 * scale, currentY, Color(100, 200, 255, alpha), TEXT_ALIGN_RIGHT)
    end

    -- Confirm Button (Bottom Center-ish)
    local confirmBtn = CreateDSButton(self.MainPanel, "Select " .. class.Name, scrH - 120 * scale, function()
        GSouls:ShowConfirmation("ARE YOU SURE?", "You cannot change your starting character unless you delete your character entirely.", function()
            print("Character Selected: " .. class.Name)
            self.MainPanel:AlphaTo(0, 0.5, 0, function()
                self.MainPanel:Remove()
            end)
            
            net.Start("gsouls_select_class")
                net.WriteString(class.ID)
            net.SendToServer()
        end)
    end)
    confirmBtn:SetAlpha(0)
    confirmBtn:AlphaTo(255, 0.5, 0.05)
    
    -- We need to handle removing buttons when switching classes
    self.DetailsArea.OnRemove = function()
        if IsValid(confirmBtn) then confirmBtn:Remove() end
    end
end

function GSouls:ShowConfirmation(title, message, onYes, onNo)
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
    
    local boxW, boxH = math.min(scrW * 0.9, 500 * scale), math.min(scrH * 0.9, 320 * scale)
    local box = vgui.Create("DPanel", overlay)
    box:SetSize(boxW, boxH)
    box:Center()
    
    function box:Paint(w, h)
        local alpha = self:GetParent():GetAlpha()
        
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
        
        draw.SimpleText(title, "SoulsMenu", w/2, 35 * scale, Color(230, 180, 60, alpha), TEXT_ALIGN_CENTER)
    end
    
    local content = vgui.Create("DLabel", box)
    local wrapped = GSouls:WrapText(message, "SoulsStats", boxW - 80 * scale)
    content:SetText(wrapped)
    content:SetFont("SoulsStats")
    content:SetSize(boxW - 80 * scale, boxH - 140 * scale)
    content:SetPos(40 * scale, 75 * scale)
    content:SetContentAlignment(5) -- Center
    content:SetTextColor(Color(200, 200, 200))

    local btnYes = CreateDSButton(box, "YES", boxH - 85 * scale, function()
        overlay:AlphaTo(0, 0.2, 0, function()
            overlay:Remove()
            if onYes then onYes() end
        end)
    end)
    btnYes:SetSize(boxW * 0.35, 40 * scale)
    btnYes:SetPos(boxW * 0.1, boxH - 85 * scale)
    
    local btnNo = CreateDSButton(box, "NO", boxH - 85 * scale, function()
        overlay:AlphaTo(0, 0.2, 0, function()
            overlay:Remove()
            if onNo then onNo() end
        end)
    end)
    btnNo:SetSize(boxW * 0.35, 40 * scale)
    btnNo:SetPos(boxW * 0.55, boxH - 85 * scale)
end

-- Helper for text wrapping (pixel-based)
function GSouls:WrapText(text, font, maxWidth)
    surface.SetFont(font)
    local words = string.Explode(" ", text)
    local lines = {}
    local currentLine = ""

    for _, word in ipairs(words) do
        local testLine = currentLine == "" and word or currentLine .. " " .. word
        local w, _ = surface.GetTextSize(testLine)

        if w > maxWidth then
            if currentLine ~= "" then
                table.insert(lines, currentLine)
            end
            currentLine = word
        else
            currentLine = testLine
        end
    end

    if currentLine ~= "" then
        table.insert(lines, currentLine)
    end

    return table.concat(lines, "\n")
end

-- Command to test UI
concommand.Add("gsouls_menu", function()
    GSouls:OpenMainMenu()
end)

-- 1. Override Escape Menu
-- We use PreRender to aggressively block the GMod menu and handle our logic
local lastMenuRequest = 0
hook.Add("PreRender", "GSouls_MenuOverride", function()
    if gui.IsGameUIVisible() then
        if allowGModMenu then
            -- Temporarily allow the menu for the Settings dialog
            timer.Create("GSoulsResetGModMenu", 0.5, 1, function() allowGModMenu = false end)
            return
        end

        -- Hide default GMod menu immediately to prevent flashes
        gui.HideGameUI()
        
        -- Debounce logic: prevent processing multiple times per frame or in rapid succession
        if RealTime() < lastMenuRequest + 0.2 then return end
        lastMenuRequest = RealTime()

        -- 1. Priority: Close the chatbox if it's open
        -- We check the logical flag AND a small grace period after closing
        local wasChatJustClosed = GSouls.Chat and GSouls.Chat.LastClosedTime and GSouls.Chat.LastClosedTime > RealTime() - 0.1
        
        if GSouls.Chat and (GSouls.Chat.Visible or wasChatJustClosed) then
            if GSouls.Chat.Visible then
                GSouls.Chat:Close()
            end
            return
        end

        -- 2. Priority: If other custom UIs are open, just block the default menu and let them handle it
        -- This prevents the Main Menu from opening while in a Bonfire, Level Up, or Tab Menu
        if IsValid(GSouls.BonfirePanel) or IsValid(GSouls.LevelUpPanel) or IsValid(GSouls.TabMenu) then
            return
        end

        -- 3. Priority: If our main menu is already open, just block the default menu
        if IsValid(GSouls.MainPanel) then
            return
        end

        -- 3. Priority: Open our custom main menu
        net.Start("gsouls_request_menu")
        net.SendToServer()
    end
end)

-- Remove the old PlayerBindPress hook as PreRender is more reliable for blocking
hook.Remove("PlayerBindPress", "GSouls_MenuOverride")
