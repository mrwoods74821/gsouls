-- Resource Registration (Server Only)
if not SERVER then return end

resource.AddFile("materials/gsouls/gsouls-title.png")
resource.AddFile("materials/gsouls/gsouls-button.png")
resource.AddFile("materials/gsouls/gsouls-death.png")
resource.AddFile("materials/gsouls/gsouls-soul.png")
resource.AddFile("sound/gsouls/gsouls-theme.mp3")
resource.AddFile("sound/gsouls/gsouls-death.wav")
resource.AddFile("sound/gsouls/gsouls-start.mp3")
resource.AddFile("sound/gsouls/gsouls-rollover.mp3")
resource.AddFile("sound/gsouls/gsouls-select.mp3")
resource.AddFile("sound/gsouls/gsouls-return.mp3")
resource.AddFile("sound/ginkleheim/eldenring/main/spawn.wav.mp3")
resource.AddFile("sound/ginkleheim/eldenring/main/levelup.wav.mp3")
resource.AddFile("sound/ginkleheim/eldenring/main/levellost.wav.mp3")
resource.AddFile("resource/fonts/OptimusPrinceps.ttf")
resource.AddFile("resource/fonts/OptimusPrincepsSemiBold.ttf")

-- Bonfire Assets
resource.AddFile("models/dwdarksouls/bonfireblend.mdl")
resource.AddFile("materials/models/dwdarksouls/bonfireblend/base color.vmt")
resource.AddFile("materials/models/dwdarksouls/bonfireblend/bonfiresword color.vmt")
resource.AddFile("materials/models/dwdarksouls/bonfireblend/detail color.vmt")
resource.AddFile("materials/models/dwdarksouls/bonfireblend/skeleton color.vmt")
resource.AddFile("materials/models/dwdarksouls/bonfireblend/base color.vtf")
resource.AddFile("materials/models/dwdarksouls/bonfireblend/base colortwo.vtf")
resource.AddFile("materials/models/dwdarksouls/bonfireblend/base normal.vtf")
resource.AddFile("materials/models/dwdarksouls/bonfireblend/base specular.vtf")
resource.AddFile("materials/models/dwdarksouls/bonfireblend/bonfiresword color.vtf")
resource.AddFile("materials/models/dwdarksouls/bonfireblend/bonfiresword normal.vtf")
resource.AddFile("materials/models/dwdarksouls/bonfireblend/bonfiresword specular.vtf")
resource.AddFile("materials/models/dwdarksouls/bonfireblend/detail color.vtf")
resource.AddFile("materials/models/dwdarksouls/bonfireblend/detail normal.vtf")
resource.AddFile("materials/models/dwdarksouls/bonfireblend/detail specular.vtf")
resource.AddFile("materials/models/dwdarksouls/bonfireblend/skeleton color.vtf")
resource.AddFile("materials/models/dwdarksouls/bonfireblend/skeleton normal.vtf")
resource.AddFile("materials/models/dwdarksouls/bonfireblend/skeleton specular.vtf")
resource.AddFile("sound/dwdarksouls/bonfire/bonfirewav.wav")
resource.AddFile("particles/dwdarksouls/fire_01.pcf")

-- Particle Systems Registration
if SERVER then
    game.AddParticles("particles/dwdarksouls/fire_01.pcf")
    game.AddParticles("particles/nito.pcf")
end

print("[GSouls] Resources Registered")