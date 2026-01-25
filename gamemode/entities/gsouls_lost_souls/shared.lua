AddCSLuaFile()

ENT = ENT or {}
ENT.Type = "anim"
ENT.Base = "base_anim"
ENT.PrintName = "Lost Souls"
ENT.Author = "dayflare"
ENT.Spawnable = false
ENT.AdminOnly = false

function ENT:SetupDataTables()
    self:NetworkVar("Int", 0, "Souls")
    self:NetworkVar("Entity", 0, "SoulOwner")
end

if SERVER then
    function ENT:Initialize()
        self:SetModel("models/props_junk/garbage_glassbottle003a.mdl") -- Placeholder model
        self:SetNoDraw(true) -- We'll draw it ourselves or use particles
        self:SetSolid(SOLID_BBOX)
        self:SetCollisionGroup(COLLISION_GROUP_WEAPON)
        self:SetTrigger(true)
        
        -- Set collision bounds for proximity check
        local size = 32
        self:SetCollisionBounds(Vector(-size, -size, -size), Vector(size, size, size))

        -- Drop to floor
        local tr = util.TraceLine({
            start = self:GetPos(),
            endpos = self:GetPos() - Vector(0, 0, 1000),
            filter = self,
            mask = MASK_SOLID_BRUSHONLY -- Only hit the world/brushes
        })
        if tr.Hit then
            self:SetPos(tr.HitPos)
            self:SetNWVector("GSouls_GroundPos", tr.HitPos)
        else
            self:SetNWVector("GSouls_GroundPos", self:GetPos())
        end
    end

    function ENT:Think()
        local owner = self:GetSoulOwner()
        if IsValid(owner) and owner:Alive() then
            local pos = owner:GetPos()
            if IsValid(owner.GSoulsNPC) then pos = owner.GSoulsNPC:GetPos() end
            
            local dist = self:GetPos():DistToSqr(pos)
            if dist < 10000 then -- Within ~100 units
                -- We could show a prompt here if we had a hint system
            end
        end
        self:NextThink(CurTime() + 0.1)
        return true
    end
end

if CLIENT then
    local soulMat = Material("gsouls/gsouls-soul.png", "mips smooth")
    local glowMat = Material("sprites/glow04_noz")

    function ENT:Draw()
        local owner = self:GetSoulOwner()
        if owner != LocalPlayer() then return end

        local curTime = CurTime()
        local groundPos = self:GetNWVector("GSouls_GroundPos", self:GetPos())
        local pos = groundPos + Vector(0, 0, math.sin(curTime * 2) * 5 + 10)
        
        -- Draw main soul icon
        render.SetMaterial(soulMat)
        render.DrawSprite(pos, 32, 32, Color(255, 255, 200, 200 + math.sin(curTime * 4) * 55))
        
        -- Draw glowing aura
        render.SetMaterial(glowMat)
        render.DrawSprite(pos, 64 + math.sin(curTime * 3) * 10, 64 + math.sin(curTime * 3) * 10, Color(255, 255, 150, 150))
        render.DrawSprite(pos, 32 + math.sin(curTime * 5) * 5, 32 + math.sin(curTime * 5) * 5, Color(255, 255, 200, 200))
    end

    -- Add some particle effects
    function ENT:Think()
        local owner = self:GetSoulOwner()
        if owner != LocalPlayer() then return end

        local groundPos = self:GetNWVector("GSouls_GroundPos", self:GetPos())

        if not self.Emitter then
            self.Emitter = ParticleEmitter(groundPos)
        end

        if math.random(1, 3) == 1 then
            local part = self.Emitter:Add("sprites/glow04_noz", groundPos + VectorRand() * 10)
            if part then
                part:SetVelocity(Vector(0, 0, 20) + VectorRand() * 5)
                part:SetDieTime(math.Rand(1, 2))
                part:SetStartAlpha(150)
                part:SetEndAlpha(0)
                part:SetStartSize(2)
                part:SetEndSize(0)
                part:SetColor(255, 255, 180)
                part:SetAirResistance(5)
                part:SetGravity(Vector(0, 0, 10))
            end
        end
    end

    function ENT:OnRemove()
        if self.Emitter then
            self.Emitter:Finish()
        end
    end
end
