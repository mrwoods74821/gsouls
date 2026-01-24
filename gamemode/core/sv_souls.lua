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
            local amount = 100 -- Default for now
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
