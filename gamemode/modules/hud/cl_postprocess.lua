-- Post-processing and graphics initialization

-- Include GSouls Graphics Modules
include("postprocess/shader_lib.lua")
include("postprocess/fxaa.lua")
include("postprocess/phys_base_bloom.lua")
include("postprocess/pp_ssr.lua")
include("postprocess/ssao.lua")

-- Force-enable GSouls Graphics on first join
hook.Add("InitPostEntity", "GSouls_EnsureGraphics", function()
    -- We use a cookie to ensure we only force-set these once per version
    if cookie.GetNumber("gsouls_v2_graphics_init", 0) == 0 then
        -- Enable all high-end graphics by default
        RunConsoleCommand("r_fxaa", "1")
        RunConsoleCommand("pp_pbb", "1")
        RunConsoleCommand("r_ssr", "1")
        RunConsoleCommand("pp_ssao_plus", "1")
        
        -- Ensure engine settings are optimized
        RunConsoleCommand("mat_postprocess_enable", "1")
        RunConsoleCommand("mat_colorcorrection", "1")
        RunConsoleCommand("r_shaderlib", "1")
        RunConsoleCommand("r_shaderlib_depthbuffer", "1")
        
        cookie.Set("gsouls_v2_graphics_init", "1")
    end
end)
