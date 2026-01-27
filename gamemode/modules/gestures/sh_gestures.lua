GSouls = GSouls or {}

-- Emote Definitions
GSouls.Gestures = {
    { id = "beckon", name = "Beckon", anim = "g_beckon" },
    { id = "bow", name = "Bow", anim = "g_bow" },
    { id = "facepalm", name = "Facepalm", anim = "g_facepalm" },
    { id = "hurrah", name = "Hurrah", anim = "g_hurrah" },
    { id = "joy", name = "Joy", anim = "g_joy" },
    { id = "pbow", name = "Proper Bow", anim = "g_pbow" },
    { id = "pdn", name = "Point Down", anim = "g_pdn" },
    { id = "pfwd", name = "Point", anim = "g_pfwd" },
    { id = "praise", name = "Praise", anim = "g_praise" },
    { id = "prostration", name = "Prostration", anim = "g_prostration" },
    { id = "pup", name = "Point Up", anim = "g_pup" },
    { id = "shrug", name = "Shrug", anim = "g_shrug" },
    { id = "wave", name = "Wave", anim = "g_wave" },
    { id = "wwii", name = "What", anim = "g_wwii" }
}

if SERVER then
    util.AddNetworkString("gsouls_play_gesture")

    net.Receive("gsouls_play_gesture", function(len, ply)
        local gestureID = net.ReadString()
        local gestureData
        
        for _, g in ipairs(GSouls.Gestures) do
            if g.id == gestureID then
                gestureData = g
                break
            end
        end

        if not gestureData then return end
        if not ply:Alive() or ply:GetNWBool("GSoulsInMenu", false) then return end

        local npc = ply.GSoulsNPC
        if IsValid(npc) and not npc:IsDead() then
            -- Play the animation on the NPC using DrGBase's coroutine system for stability
            npc:CallInCoroutine(function(s)
                s:PlaySequenceAndWait(gestureData.anim)
            end)
        end
    end)
end

if CLIENT then
    local wheelOpen = false
    local wheelPanel

    function GSouls:OpenGestureWheel()
        if IsValid(wheelPanel) then wheelPanel:Remove() end
        
        local scrW, scrH = ScrW(), ScrH()
        wheelPanel = vgui.Create("DButton")
        wheelPanel:SetSize(scrW, scrH)
        wheelPanel:SetText("")
        wheelPanel:SetDrawBackground(false)
        wheelPanel:MakePopup()
        wheelPanel:SetAlpha(0)
        wheelPanel:AlphaTo(255, 0.1, 0)
        
        local centerX, centerY = scrW / 2, scrH / 2
        local radius = math.min(scrW, scrH) * 0.35
        
        function wheelPanel:Paint(w, h)
            -- Blur background
            Derma_DrawBackgroundBlur(self, self.OpenedTime or CurTime())
        end

        wheelPanel.DoClick = function()
            wheelPanel:AlphaTo(0, 0.1, 0, function()
                if IsValid(wheelPanel) then wheelPanel:Remove() end
            end)
        end
        
        wheelPanel.OpenedTime = CurTime()

        local numGestures = #GSouls.Gestures
        local angleStep = 360 / numGestures
        
        for i, gesture in ipairs(GSouls.Gestures) do
            local angle = math.rad((i - 1) * angleStep - 90)
            local x = centerX + math.cos(angle) * radius
            local y = centerY + math.sin(angle) * radius
            
            local itemSize = 120 * (scrH / 1080)
            
            local item = vgui.Create("DButton", wheelPanel)
            item:SetSize(itemSize + 60, itemSize + 40) -- Increased width to prevent text clipping
            item:SetPos(x - (itemSize + 60) / 2, y - itemSize / 2)
            item:SetText("")
            
            local model = vgui.Create("DModelPanel", item)
            model:SetSize(itemSize, itemSize)
            model:SetPos(30, 0) -- Center model within the wider button
            
            -- Use the possessing NPC's model instead of playermodel
            local possessingNPC = LocalPlayer():GetNW2Entity("DrGBasePossessing")
            local modelPath = IsValid(possessingNPC) and possessingNPC:GetModel() or LocalPlayer():GetModel()
            
            model:SetModel(modelPath)
            model:SetFOV(40)
            model:SetCamPos(Vector(50, 0, 50))
            model:SetLookAt(Vector(0, 0, 40))
            model:SetMouseInputEnabled(false)
            
            local ent = model:GetEntity()
            if IsValid(ent) then
                local seq = ent:LookupSequence(gesture.anim)
                if seq != -1 then
                    ent:SetSequence(seq)
                    ent:SetCycle(0.5) -- Show mid-animation
                end
            end
            
            function item:Paint(w, h)
                local hovered = self:IsHovered()
                local alpha = hovered and 255 or 150
                
                -- Circle background
                surface.SetDrawColor(20, 20, 20, alpha)
                draw.NoTexture()
                
                -- Simple circle drawing replacement (since draw.Circle isn't standard)
                local poly = {}
                local res = 24
                local circleX, circleY = w/2, itemSize/2
                for i = 0, res do
                    local a = math.rad(i / res * 360)
                    table.insert(poly, { x = circleX + math.cos(a) * (itemSize/2), y = circleY + math.sin(a) * (itemSize/2) })
                end
                surface.DrawPoly(poly)
                
                if hovered then
                    surface.SetDrawColor(230, 180, 60, 100)
                    surface.DrawPoly(poly)
                end
                
                -- Draw text background for readability
                local textY = itemSize + 5
                surface.SetDrawColor(0, 0, 0, 200 * (alpha / 255))
                
                -- Calculate text size for better background scaling
                surface.SetFont("SoulsStats")
                local textStr = gesture.name:upper()
                local tw, th = surface.GetTextSize(textStr)
                tw = tw + 10 -- Padding
                th = th + 4
                
                surface.DrawRect(w/2 - tw/2, textY - 2, tw, th)

                draw.SimpleText(textStr, "SoulsStats", w/2, textY, hovered and Color(230, 180, 60) or Color(200, 200, 200), TEXT_ALIGN_CENTER, TEXT_ALIGN_TOP)
            end
            
            item.DoClick = function()
                net.Start("gsouls_play_gesture")
                    net.WriteString(gesture.id)
                net.SendToServer()
                
                wheelPanel:AlphaTo(0, 0.1, 0, function()
                    if IsValid(wheelPanel) then wheelPanel:Remove() end
                end)
            end
            
            function item:OnCursorEntered()
                LocalPlayer():EmitSound("gsouls/gsouls-rollover.mp3", 0, 100, 1)
                local ent = model:GetEntity()
                if IsValid(ent) then
                    ent:SetCycle(0)
                end
            end
            
            function model:LayoutEntity(ent)
                if item:IsHovered() then
                    ent:FrameAdvance(RealFrameTime())
                end
            end
        end
        
        -- Center Title (Removed)
    end

    -- Hook G key
    hook.Add("PlayerButtonDown", "GSouls_GestureMenu", function(ply, button)
        if IsFirstTimePredicted() and button == KEY_G then
            if IsValid(wheelPanel) then
                wheelPanel:Remove()
            else
                if not LocalPlayer():GetNWBool("GSoulsInMenu", false) and LocalPlayer():Alive() then
                    GSouls:OpenGestureWheel()
                end
            end
        end
    end)
end
