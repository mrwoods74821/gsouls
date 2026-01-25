-- Soul Gain Logic
function GM:OnNPCKilled(npc, attacker, inflictor)
    if IsValid(attacker) then
        local ply = nil
        if attacker:IsPlayer() then
            ply = attacker
        elseif attacker.GSoulsOwner and IsValid(attacker.GSoulsOwner) then
            ply = attacker.GSoulsOwner
        end

        if ply then
            local isBoss = GSouls:IsBoss(npc)
            local amount = isBoss and 1000 or 100 -- Default rewards
            
            -- Increment Kills
            if isBoss then
                local current = tonumber(ply:GetPData("GSoulsKillsBoss", 0))
                ply:SetPData("GSoulsKillsBoss", current + 1)
                ply:SetNWInt("GSoulsKillsBoss", current + 1)
            else
                local current = tonumber(ply:GetPData("GSoulsKillsNPC", 0))
                ply:SetPData("GSoulsKillsNPC", current + 1)
                ply:SetNWInt("GSoulsKillsNPC", current + 1)
            end

            local currentSouls = tonumber(ply:GetPData("GSoulsSouls", 0))
            local newSouls = currentSouls + amount
            
            ply:SetPData("GSoulsSouls", newSouls)
            ply:SetNWInt("GSoulsSouls", newSouls)
            
            net.Start("gsouls_gain_souls")
                net.WriteInt(amount, 32)
                net.WriteInt(newSouls, 32)
            net.Send(ply)
            
            print("[GSouls] Player " .. ply:Nick() .. " gained " .. amount .. " souls. Total: " .. newSouls)
        end
    end
end
