GSouls = GSouls or {}

-- NPC Type Constants
GSOULS_TYPE_LESSER = 1
GSOULS_TYPE_GREATER = 2
GSOULS_TYPE_MINIBOSS = 3
GSOULS_TYPE_BOSS = 4
GSOULS_TYPE_PLAYER = 5

-- NPC Database
-- Mapping NPC class names to their respective types
GSouls.NPCDB = {
    ["drg_roach_ds1_basilisk"] = GSOULS_TYPE_LESSER,
    ["drg_roach_ds1_butcher"] = GSOULS_TYPE_LESSER,
    ["drg_roach_ds1_hcrag"] = GSOULS_TYPE_LESSER,
    ["drg_roach_ds1_hcrystal"] = GSOULS_TYPE_LESSER,
    ["drg_roach_ds1_d_foliage"] = GSOULS_TYPE_LESSER,
    ["drg_roach_ds1_hengorged"] = GSOULS_TYPE_LESSER,
    ["drg_roach_ds1_h"] = GSOULS_TYPE_LESSER,
    ["drg_roach_ds1_hmerchant"] = GSOULS_TYPE_LESSER,
    ["drg_roach_ds1_hthief"] = GSOULS_TYPE_LESSER,
    ["drg_roach_ds1_hghoul"] = GSOULS_TYPE_LESSER,
    ["drg_roach_ds1_rat_large"] = GSOULS_TYPE_LESSER,
    ["drg_roach_ds1_mimic"] = GSOULS_TYPE_LESSER,
    ["drg_roach_ds1_pguardian"] = GSOULS_TYPE_LESSER,
    ["drg_roach_ds1_rat"] = GSOULS_TYPE_LESSER,
    ["drg_roach_ds1_vmaggot"] = GSOULS_TYPE_LESSER,
    ["drg_roach_ds1_wisp"] = GSOULS_TYPE_LESSER,
    ["drg_ginkleheim_ds1_serpentmage2"] = GSOULS_TYPE_LESSER,
    ["drg_ginkleheim_ds1_serpentman2"] = GSOULS_TYPE_LESSER,
    ["ds1_ginkleheim_zipy_stonedemon"] = GSOULS_TYPE_LESSER,

    -- Greater Enemies
    ["drg_roach_ds1_capra"] = GSOULS_TYPE_GREATER,
    ["drg_roach_ds1_chaoseater"] = GSOULS_TYPE_GREATER,
    ["drg_roach_ds1_g_skeleton"] = GSOULS_TYPE_GREATER,
    ["drg_roach_ds1_massofsouls"] = GSOULS_TYPE_GREATER,
    ["drg_roach_des_oh"] = GSOULS_TYPE_GREATER,
    ["drg_roach_des_penetrator"] = GSOULS_TYPE_GREATER,
    ["ds1_zipy_drake"] = GSOULS_TYPE_GREATER,

    -- Mini Bosses
    ["drg_roach_ds1_waifu"] = GSOULS_TYPE_MINIBOSS,
    ["drg_roach_ds1_jareel"] = GSOULS_TYPE_MINIBOSS,
    ["drg_roach_ds1_quelaag"] = GSOULS_TYPE_MINIBOSS,
    ["drg_roach_ds1_straydemon"] = GSOULS_TYPE_MINIBOSS,
    ["drg_roach_ds1_taurusdemon"] = GSOULS_TYPE_MINIBOSS,
    ["drg_roach_des_fka"] = GSOULS_TYPE_MINIBOSS,
    ["drg_roach_des_tk"] = GSOULS_TYPE_MINIBOSS,
    ["drg_roach_er_blacknifeasn"] = GSOULS_TYPE_MINIBOSS,
    ["ds1_zipy_aslyum_scenic"] = GSOULS_TYPE_MINIBOSS,
    ["drg_ginkleheim_ds1_clumsyfuck2scene1"] = GSOULS_TYPE_MINIBOSS,

    -- Bosses
    ["npc_drg_vordtest_normal_zn"] = GSOULS_TYPE_BOSS,
    ["drg_val_er_malenia"] = GSOULS_TYPE_BOSS,
    ["darksouls3_zipy_cvalor_darathim"] = GSOULS_TYPE_BOSS,
    ["darksouls3_zipy_cvalor_scourgeofman"] = GSOULS_TYPE_BOSS,
    ["darksouls1_zipy_artorias"] = GSOULS_TYPE_BOSS,
    ["ds3_zipy_dragonslayer"] = GSOULS_TYPE_BOSS,
    ["bloodborne_zipy_lawrence"] = GSOULS_TYPE_BOSS,
    ["darksouls3_zipy_soulofcinder"] = GSOULS_TYPE_BOSS,
    ["darksouls3_zipy_yhorm"] = GSOULS_TYPE_BOSS,
    ["ds3_zipy_sulyvan_beast_scenic1"] = GSOULS_TYPE_BOSS,
    ["ds1_zipy_undeaddragon_scenic1"] = GSOULS_TYPE_BOSS,
    ["drg_roach_ds1_gwyn"] = GSOULS_TYPE_BOSS,
    ["drg_roach_doa_sunlord"] = GSOULS_TYPE_BOSS,

    -- Players (NPC base classes used for possession)
    ["drg_roach_ds1_plr_valorknight"] = GSOULS_TYPE_PLAYER,
    ["drg_roach_ds1_plr_vk_inarius"] = GSOULS_TYPE_PLAYER,
    ["drg_roach_ds1_plr_alexia"] = GSOULS_TYPE_PLAYER,
    ["drg_roach_ds1_plr_havel"] = GSOULS_TYPE_PLAYER,
    ["drg_roach_ds1_plr_crystalgeneral"] = GSOULS_TYPE_PLAYER,
    ["drg_roach_ds1_plr_ezra"] = GSOULS_TYPE_PLAYER,
    ["drg_roach_ds1_plr_giantdad"] = GSOULS_TYPE_PLAYER,
    ["drg_roach_ds1_plr_tarkus"] = GSOULS_TYPE_PLAYER,
    ["drg_roach_ds1_plr_kirk"] = GSOULS_TYPE_PLAYER,
    ["drg_roach_ds1_plr_valorknight3"] = GSOULS_TYPE_PLAYER,
    ["drg_roach_ds1_plr_lautrec"] = GSOULS_TYPE_PLAYER,
    ["drg_roach_ds1_playerbase"] = GSOULS_TYPE_PLAYER,
    ["drg_roach_ds1_plr_mathew"] = GSOULS_TYPE_PLAYER,
    ["drg_roach_ds1_plr_oscar"] = GSOULS_TYPE_PLAYER,
    ["drg_roach_ds1_plr_leeroy"] = GSOULS_TYPE_PLAYER,
    ["drg_roach_ds1_plr_quelana"] = GSOULS_TYPE_PLAYER,
    ["drg_roach_ds1_plr_roach"] = GSOULS_TYPE_PLAYER,
    ["drg_roach_ds1_plr_siegmeyer"] = GSOULS_TYPE_PLAYER,
    ["drg_roach_ds1_plr_solaire"] = GSOULS_TYPE_PLAYER,
    ["drg_roach_ds1_plr_valorknight2"] = GSOULS_TYPE_PLAYER,
}

-- Utility function to get entity type
function GSouls:GetEntityType(ent)
    if not IsValid(ent) then return nil end
    
    -- Check if it's a player
    if ent:IsPlayer() then return GSOULS_TYPE_PLAYER end
    
    -- Check if it's a possessed NPC (controlled by a player)
    if ent.GSoulsOwner and IsValid(ent.GSoulsOwner) then
        return GSOULS_TYPE_PLAYER
    end
    
    -- Check class name in database
    local class = ent:GetClass()
    if GSouls.NPCDB[class] then
        return GSouls.NPCDB[class]
    end
    
    -- Fallback to existing boss detection logic
    if GSouls:IsBoss(ent) then
        return GSOULS_TYPE_BOSS
    end
    
    -- Default to Lesser Enemy if it's an NPC or NextBot but not in DB
    if ent:IsNPC() or ent:IsNextBot() then
        return GSOULS_TYPE_LESSER
    end
    
    return nil
end
