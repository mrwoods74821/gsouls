AddCSLuaFile()

ENT.Type = "anim"
ENT.Base = "base_anim"
ENT.PrintName = "Bonfire"
ENT.Category = "GSouls"
ENT.Author = "dayflare (base by Darkwraith & Rainchu)"
ENT.Spawnable = true
ENT.AdminOnly = false

-- Constants
ENT.MaxBurnTime = 29
ENT.ParticleOne = "fire_small_02"
ENT.ParticleTwo = "embers_medium_03"
ENT.ParticleThree = "burning_gib_01b"

-- Register particles at the top level so both Server and Client know they exist
game.AddParticles("particles/dwdarksouls/fire_01.pcf")
PrecacheParticleSystem(ENT.ParticleOne)
PrecacheParticleSystem(ENT.ParticleTwo)
PrecacheParticleSystem(ENT.ParticleThree)

function ENT:SetupDataTables()
    self:NetworkVar("Float", 0, "BurnTime")
    self:NetworkVar("String", 0, "ParticleAction")
    self:NetworkVar("Bool", 0, "IsLit")
end

if SERVER then
    function ENT:Initialize()
        self:SetModel("models/dwdarksouls/bonfireblend.mdl")
        self:PhysicsInit(SOLID_VPHYSICS)
        self:SetMoveType(MOVETYPE_VPHYSICS)
        self:SetSolid(SOLID_VPHYSICS)
        self:SetUseType(SIMPLE_USE)
        
        local phys = self:GetPhysicsObject()
        if IsValid(phys) then
            phys:Wake()
            phys:EnableMotion(false) -- Keep it stationary
        end

        self:SetIsLit(false)
    end

    function ENT:Light(ply)
        if self:GetIsLit() then return end

        self:SetIsLit(true)
        self:SetBurnTime(self.MaxBurnTime)
        self:SetParticleAction("Create")
        self:EmitSound("dwdarksouls/bonfire/bonfirewav.wav", 75, 100, 1, CHAN_STREAM)
        
        -- Grant XP for lighting the bonfire (only once per entity spawn)
        if IsValid(ply) and GSouls.GrantXP and not self.AlreadyGaveXP then
            GSouls:GrantXP(ply, GSouls.XPRewards.Bonfire, "Lighting a bonfire")
            self.AlreadyGaveXP = true

            -- Trigger "BONFIRE LIT" UI for the player who lit it
            net.Start("gsouls_bonfire_lit")
            net.Send(ply)
        end
    end

    function ENT:Rest(ply)
        if not IsValid(ply) or not ply:IsPlayer() then return end
        
        -- Restore Vitals
        local maxHP = ply:GetMaxHealth()
        ply:SetHealth(maxHP)
        
        local classID = ply:GetNWString("GSoulsClass", "")
        local classData = GSouls:GetClass(classID)
        local maxEstus = (classData and classData.StartingFlasks) or 2
        
        -- Check for upgraded max flasks (if implemented)
        local totalMax = tonumber(ply:GetPData("GSoulsMaxEstus", maxEstus))
        
        ply:SetNWInt("GSoulsEstus", totalMax)
        ply:SetPData("GSoulsEstus", totalMax)

        -- Handle NPC restoration if possessing
        if IsValid(ply.GSoulsNPC) then
            ply.GSoulsNPC:SetHealth(ply.GSoulsNPC:GetMaxHealth())
            -- Sync Estus count to NPC
            if isfunction(ply.GSoulsNPC.SetNumEST) then
                ply.GSoulsNPC:SetNumEST(totalMax)
            end
        end

        -- Trigger Resting State on Player
        if ply.GSouls_StartResting then
            ply:GSouls_StartResting(self)
        end
    end

    function ENT:Think()
        if self:GetIsLit() then
            local last = self.LastThink or CurTime()
            local dt = CurTime() - last
            
            -- Check if anyone is resting at this bonfire
            local anyoneResting = false
            for _, ply in ipairs(player.GetAll()) do
                if ply:GetNWEntity("GSoulsRestingAt") == self then
                    anyoneResting = true
                    break
                end
            end

            if anyoneResting then
                -- Keep the fire burning while someone is using it
                self:SetBurnTime(self.MaxBurnTime)
                self.IdleTime = 0
            else
                -- Start counting down if nobody is resting
                self.IdleTime = (self.IdleTime or 0) + dt
                if self.IdleTime >= 300 then
                    self:Extinguish()
                end
            end
        end
        self.LastThink = CurTime()
        self:NextThink(CurTime() + 0.1)
        return true
    end

    function ENT:Extinguish()
        self:SetIsLit(false)
        self:SetParticleAction("Destroy")
        self:SetBurnTime(0)
        self.IdleTime = 0
    end

    function ENT:OnRemove()
        timer.Remove("GSouls_Bonfire_Particles_" .. self:EntIndex())
    end
    
    function ENT:SpawnFunction(ply, tr)
        if not tr.Hit then return end
        local ent = ents.Create("gsouls_bonfire")
        ent:SetPos(tr.HitPos)
        ent:Spawn()
        ent:Activate()
        return ent
    end
end

if CLIENT then
    function ENT:Draw()
        self:DrawModel()
    end

    function ENT:Think()
        if self:GetIsLit() and self:GetBurnTime() > 0 then
            local light = DynamicLight(self:EntIndex())
            if light then
                light.Pos = self:LocalToWorld(Vector(0, 0, 10))
                light.r = 160
                light.g = 60
                light.b = 25
                light.Brightness = 0.01
                light.Size = 500
                light.DieTime = CurTime() + FrameTime() * 2
                light.Style = 6
            end
        end

        local action = self:GetParticleAction()
        if action == "Create" then
            ParticleEffectAttach(self.ParticleOne, PATTACH_ABSORIGIN_FOLLOW, self, 0)
            ParticleEffectAttach(self.ParticleTwo, PATTACH_ABSORIGIN_FOLLOW, self, 0)
            ParticleEffectAttach(self.ParticleThree, PATTACH_ABSORIGIN_FOLLOW, self, 0)
            self:SetParticleAction("")
        elseif action == "Destroy" then
            self:StopParticles()
            self:SetParticleAction("")
        end
    end
end
