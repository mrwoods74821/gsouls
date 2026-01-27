-- Server-side Lock-On synchronization for DrGBase integration

net.Receive("gsouls_lockon_target", function(len, ply)
    local target = net.ReadEntity()
    
    -- Safety check: is the player possessing a DrGBase NPC?
    local possessing = ply:GetNW2Entity("DrGBasePossessing")
    if IsValid(possessing) and possessing.IsDrGNextbot then
        -- Use DrGBase's internal lock-on method to sync AI/Camera
        if isfunction(possessing.PossessionLockOn) then
            if IsValid(target) then
                possessing:PossessionLockOn(target)
                -- Also set a networked variable for others to see if needed
                possessing:SetNW2Entity("GSoulsLockOnTarget", target)
            else
                possessing:PossessionLockOn(NULL)
                possessing:SetNW2Entity("GSoulsLockOnTarget", NULL)
            end
        end
    end
end)
