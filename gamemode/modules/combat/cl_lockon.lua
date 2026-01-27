GSouls = GSouls or {}

local LOCKON_MAX_DISTANCE = 1000
local LOCKON_DELAY = 0.5
local LOCKON_FOV = 70 -- Degrees

GSouls.LockOnTarget = nil
GSouls.LastLockOnToggle = 0
local glowMat = Material("sprites/glow04_noz")

-- Find all valid targets in range
local function GetPotentialTargets()
    local ply = LocalPlayer()
    if not IsValid(ply) then return {} end
    
    local pos = ply:GetPos()
    local targets = {}
    local possessing = ply:GetNW2Entity("DrGBasePossessing")

    -- Use ents.GetAll() to find all potential targets
    for _, ent in ipairs(ents.GetAll()) do
        if not IsValid(ent) or ent == ply or ent == possessing then continue end
        
        -- Check if it's an NPC, Nextbot, or in our NPC database
        local isTarget = ent:IsNPC() or ent:IsNextBot() or ent.IsDrGNextbot
        
        -- Fallback: check class name against database if not explicitly an NPC entity
        if not isTarget and GSouls.NPCDB and GSouls.NPCDB[ent:GetClass()] then
            isTarget = true
        end
        
        if not isTarget then continue end
        
        -- Health check: must be alive
        local hp = ent:Health()
        local maxHP = ent:GetMaxHealth()
        if maxHP > 0 and hp <= 0 then continue end
        if ent.IsDrGNextbot and (ent:IsDead() or ent:GetNWBool("DrGBaseDead")) then continue end

        local dist = pos:Distance(ent:GetPos())
        if dist > LOCKON_MAX_DISTANCE then continue end

        -- Check visibility (aim for the chest/center)
        local targetPos = ent:WorldSpaceCenter()
        local trace = util.TraceLine({
            start = ply:EyePos(),
            endpos = targetPos,
            filter = {ply, possessing},
            mask = MASK_SHOT
        })

        -- If trace hit nothing or the target entity, it's visible
        if trace.Fraction == 1 or trace.Entity == ent then
            local relDir = (targetPos - ply:EyePos()):GetNormalized()
            local dot = ply:GetForward():Dot(relDir)
            
            table.insert(targets, {
                ent = ent,
                dist = dist,
                dot = dot
            })
        end
    end

    return targets
end

-- Find the best target based on proximity and facing direction
local function FindBestTarget()
    local targets = GetPotentialTargets()
    if #targets == 0 then return nil end

    local bestTarget = nil
    local bestScore = -1

    local fovCos = math.cos(math.rad(LOCKON_FOV / 2))

    for _, t in ipairs(targets) do
        -- Score based on how much the player is facing the target (DOT) and distance
        -- Only prioritize if within FOV, otherwise fall back to distance
        if t.dot >= fovCos then
            local score = t.dot * (1 - (t.dist / LOCKON_MAX_DISTANCE))
            if score > bestScore then
                bestScore = score
                bestTarget = t.ent
            end
        end
    end

    -- If no target in FOV, pick the closest one overall
    if not bestTarget then
        local minDist = LOCKON_MAX_DISTANCE + 1
        for _, t in ipairs(targets) do
            if t.dist < minDist then
                minDist = t.dist
                bestTarget = t.ent
            end
        end
    end

    return bestTarget
end

-- Send target to server for DrGBase integration
local function SyncLockOnToServer(target)
    net.Start("gsouls_lockon_target")
        net.WriteEntity(target)
    net.SendToServer()
end

function GSouls:ToggleLockOn()
    local ply = LocalPlayer()
    if not IsValid(ply) then return end
    
    -- Only allow lock-on if possessing a DrGBase NPC
    if not isfunction(ply.DrG_IsPossessing) or not ply:DrG_IsPossessing() then return end
    
    -- Don't allow lock-on in menus
    if ply:GetNWBool("GSoulsInMenu", false) or gui.IsGameUIVisible() or gui.IsConsoleVisible() then return end

    local curTime = CurTime()
    if (GSouls.LastLockOnToggle or 0) + LOCKON_DELAY > curTime then return end
    GSouls.LastLockOnToggle = curTime

    if IsValid(GSouls.LockOnTarget) then
        -- Unlock
        GSouls.LockOnTarget = nil
        SyncLockOnToServer(nil)
        ply:EmitSound("gsouls/gsouls-rollover.mp3", 60, 110, 0.5)
    else
        -- Lock on
        local target = FindBestTarget()
        if IsValid(target) then
            GSouls.LockOnTarget = target
            SyncLockOnToServer(target)
            ply:EmitSound("gsouls/gsouls-select.mp3", 65, 120, 0.5)
        else
            -- No target found
            ply:EmitSound("gsouls/gsouls-rollover.mp3", 40, 80, 0.3)
        end
    end
end

-- Switching targets with scroll wheel
local function SwitchTarget(direction)
    if not IsValid(GSouls.LockOnTarget) then return end

    local targets = GetPotentialTargets()
    if #targets <= 1 then return end

    -- Sort targets by their horizontal angle relative to the player's view
    local ply = LocalPlayer()
    local eyeAng = ply:EyeAngles()
    
    for _, t in ipairs(targets) do
        local relPos = t.ent:GetPos() - ply:GetPos()
        local ang = relPos:Angle()
        local diff = math.NormalizeAngle(ang.y - eyeAng.y)
        t.angleDiff = diff
    end

    table.sort(targets, function(a, b)
        return a.angleDiff < b.angleDiff
    end)

    -- Find current index
    local currentIndex = 1
    for i, t in ipairs(targets) do
        if t.ent == GSouls.LockOnTarget then
            currentIndex = i
            break
        end
    end

    -- Pick next/prev
    local nextIndex = currentIndex + direction
    if nextIndex > #targets then nextIndex = 1 end
    if nextIndex < 1 then nextIndex = #targets end

    local newTarget = targets[nextIndex].ent
    if newTarget != GSouls.LockOnTarget then
        GSouls.LockOnTarget = newTarget
        SyncLockOnToServer(newTarget)
        LocalPlayer():EmitSound("gsouls/gsouls-rollover.mp3", 50, 130, 0.3)
    end
end

-- Hook for CTRL and Scroll Wheel
hook.Add("PlayerBindPress", "GSouls_LockOn_Controls", function(ply, bind, pressed)
    if not pressed then return end

    -- Check for CTRL via bind
    if bind == "+duck" then
        GSouls:ToggleLockOn()
        return true -- Always block +duck so it doesn't trigger DrGBase
    end
    
    if IsValid(GSouls.LockOnTarget) then
        if bind == "invnext" then
            SwitchTarget(1)
            return true
        elseif bind == "invprev" then
            SwitchTarget(-1)
            return true
        end
    end
end)

-- Backup for KEY_LCONTROL directly
hook.Add("PlayerButtonDown", "GSouls_LockOn_Key", function(ply, button)
    if button == KEY_LCONTROL or button == KEY_RCONTROL then
        GSouls:ToggleLockOn()
    end
end)

-- Block CTRL/ALT from being sent to DrGBase NPCs
hook.Add("CreateMove", "GSouls_BlockPossessionButtons", function(cmd)
    local ply = LocalPlayer()
    if not IsValid(ply) or not isfunction(ply.DrG_IsPossessing) then return end
    
    if ply:DrG_IsPossessing() then
        local buttons = cmd:GetButtons()
        -- Strip IN_DUCK (CTRL) and IN_ZOOM (ALT)
        local mask = bit.bor(IN_DUCK, IN_ZOOM)
        if bit.band(buttons, mask) != 0 then
            cmd:SetButtons(bit.band(buttons, bit.bnot(mask)))
        end
    end
end)

-- Rendering the lock-on icon
hook.Add("PostDrawTranslucentRenderables", "GSouls_LockOn_Render", function()
    local target = GSouls.LockOnTarget
    if not IsValid(target) then return end

    local ply = LocalPlayer()
    if not IsValid(ply) then return end

    -- Draw the glowing red circle
    local pos = target:WorldSpaceCenter()
    
    -- Try to get a middle-ish bone for accuracy, otherwise use center
    local bone = target:LookupBone("ValveBiped.Bip01_Spine2") or target:LookupBone("ValveBiped.Bip01_Spine1") or target:LookupBone("ValveBiped.Bip01_Pelvis")
    if bone then
        local bPos, bAng = target:GetBonePosition(bone)
        if bPos then pos = bPos end
    end

    local size = 25
    local color = Color(255, 20, 20, 200)

    -- Use IgnoreZ to ensure it's seen "through" the NPC's model
    cam.IgnoreZ(true)
        render.SetMaterial(glowMat)
        render.DrawSprite(pos, size, size, color)
        
        -- Inner bright dot
        render.DrawSprite(pos, size * 0.15, size * 0.15, Color(255, 255, 255, 255))
    cam.IgnoreZ(false)
end)

-- Auto-unlock or auto-retarget
hook.Add("Think", "GSouls_LockOn_Logic", function()
    local ply = LocalPlayer()
    if not IsValid(ply) then return end
    
    local possessing = ply:GetNW2Entity("DrGBasePossessing")
    
    -- Case 1: Stop possessing -> clear lockon
    if not IsValid(possessing) then
        if IsValid(GSouls.LockOnTarget) then
            GSouls.LockOnTarget = nil
            SyncLockOnToServer(nil)
        end
        return
    end

    -- Case 2: Check target validity
    local target = GSouls.LockOnTarget
    if IsValid(target) then
        local isDead = target:Health() <= 0
        if not isDead and target.IsDrGNextbot and (target:IsDead() or target:GetNWBool("DrGBaseDead")) then
            isDead = true
        end

        local dist = ply:GetPos():Distance(target:GetPos())
        local isTooFar = dist > LOCKON_MAX_DISTANCE + 100
        
        if isDead or isTooFar then
            -- Attempt automatic re-lock if they died (not if they just went out of range)
            if isDead then
                local nextTarget = FindBestTarget()
                -- Ensure we don't pick the same dead target
                if IsValid(nextTarget) and nextTarget != target then
                    GSouls.LockOnTarget = nextTarget
                    SyncLockOnToServer(nextTarget)
                    ply:EmitSound("gsouls/gsouls-rollover.mp3", 50, 130, 0.3)
                else
                    GSouls.LockOnTarget = nil
                    SyncLockOnToServer(nil)
                end
            else
                -- Too far, just unlock
                GSouls.LockOnTarget = nil
                SyncLockOnToServer(nil)
            end
        end
    end
end)
