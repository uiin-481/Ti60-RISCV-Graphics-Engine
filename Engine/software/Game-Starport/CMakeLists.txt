cmake_minimum_required(VERSION 3.20)
project(starport_framework VERSION 0.2.0 LANGUAGES C)
set(CMAKE_C_STANDARD 11)
set(CMAKE_C_STANDARD_REQUIRED ON)
set(CMAKE_C_EXTENSIONS OFF)
if(MSVC)
    add_compile_options(/utf-8)
endif()

add_library(sp_render STATIC
    src/render/assets.c
    src/render/command_list.c
    src/render/sw_renderer.c)
target_include_directories(sp_render PUBLIC ${CMAKE_CURRENT_SOURCE_DIR}/include)

add_library(sp_game STATIC src/core/game.c src/core/demo_console.c)
target_include_directories(sp_game PUBLIC ${CMAKE_CURRENT_SOURCE_DIR}/include)
# 主机测试校验网格位置副本与实体位置一致（板端构建不定义）。
target_compile_definitions(sp_game PRIVATE SP_GRID_POSITION_CHECK)

add_library(sp_game_view STATIC src/view/game_view.c src/view/camera.c src/view/assets_config.c src/view/runtime.c)
target_include_directories(sp_game_view PUBLIC ${CMAKE_CURRENT_SOURCE_DIR}/include)
target_link_libraries(sp_game_view PUBLIC sp_game sp_render)
if(MSVC)
    target_compile_options(sp_render PRIVATE /W4)
    target_compile_options(sp_game PRIVATE /W4)
    target_compile_options(sp_game_view PRIVATE /W4)
else()
    target_compile_options(sp_render PRIVATE -Wall -Wextra -Wpedantic -Wconversion)
    target_compile_options(sp_game PRIVATE -Wall -Wextra -Wpedantic -Wconversion)
    target_compile_options(sp_game_view PRIVATE -Wall -Wextra -Wpedantic -Wconversion)
endif()

add_executable(sp_v4_damage_view_tests tests/test_v4_damage_view.c)
target_link_libraries(sp_v4_damage_view_tests PRIVATE sp_game_view)
add_executable(sp_v4_progression_tests tests/test_v4_progression.c)
target_include_directories(sp_v4_progression_tests PRIVATE ${CMAKE_CURRENT_SOURCE_DIR}/include)
add_executable(sp_world_camera_tests tests/test_world_camera.c)
target_link_libraries(sp_world_camera_tests PRIVATE sp_game_view)
add_executable(sp_offscreen_spawn_tests tests/test_offscreen_spawn.c)
target_link_libraries(sp_offscreen_spawn_tests PRIVATE sp_game_view)
add_executable(sp_render_tests tests/test_render.c)
target_link_libraries(sp_render_tests PRIVATE sp_render)
add_executable(sp_console_hotkeys_tests tests/test_console_hotkeys.c)
target_include_directories(sp_console_hotkeys_tests PRIVATE ${CMAKE_CURRENT_SOURCE_DIR}/platform/pc)
add_executable(sp_demo_console_tests tests/test_demo_console.c)
target_link_libraries(sp_demo_console_tests PRIVATE sp_game)
add_executable(sp_weapon_modes_tests tests/test_weapon_modes.c)
target_link_libraries(sp_weapon_modes_tests PRIVATE sp_game)
add_executable(sp_demo_mode_tests tests/test_demo_mode.c)
target_link_libraries(sp_demo_mode_tests PRIVATE sp_game)
add_executable(sp_console_upgrades_tests tests/test_console_upgrades.c)
target_link_libraries(sp_console_upgrades_tests PRIVATE sp_game)
add_executable(sp_game_tests tests/test_game.c)
target_link_libraries(sp_game_tests PRIVATE sp_game)
add_executable(sp_game_view_tests tests/test_game_view.c)
add_executable(sp_title_animation_tests tests/test_title_animation.c)
target_link_libraries(sp_title_animation_tests PRIVATE sp_game_view)
target_link_libraries(sp_game_view_tests PRIVATE sp_game_view)
add_executable(sp_player_animation_tests tests/test_player_animation.c)
target_link_libraries(sp_player_animation_tests PRIVATE sp_game_view)
add_executable(sp_player_low_hp_key_tests tests/test_player_low_hp_key.c)
target_include_directories(sp_player_low_hp_key_tests PRIVATE ${CMAKE_CURRENT_SOURCE_DIR}/include)
target_link_libraries(sp_player_low_hp_key_tests PRIVATE sp_game sp_render)
add_executable(sp_enemy_behavior_tests tests/test_enemy_behavior.c)
add_executable(sp_enemy_collision_tests tests/test_enemy_collision.c)
target_include_directories(sp_enemy_collision_tests PRIVATE ${CMAKE_CURRENT_SOURCE_DIR}/include)
if(MSVC)
    target_compile_options(sp_enemy_collision_tests PRIVATE /W4)
else()
    target_compile_options(sp_enemy_collision_tests PRIVATE -Wall -Wextra -Wpedantic -Wconversion)
endif()
add_executable(sp_armored_laser_tests tests/test_armored_laser.c)
add_executable(sp_armored_ray_budget_tests tests/test_armored_ray_budget.c)
target_include_directories(sp_armored_ray_budget_tests PRIVATE ${CMAKE_CURRENT_SOURCE_DIR}/include)
target_link_libraries(sp_armored_ray_budget_tests PRIVATE sp_game sp_render)
target_include_directories(sp_armored_laser_tests PRIVATE ${CMAKE_CURRENT_SOURCE_DIR}/include)
target_include_directories(sp_enemy_behavior_tests PRIVATE ${CMAKE_CURRENT_SOURCE_DIR}/include)
add_executable(sp_enemy_sprites_tests tests/test_enemy_sprites.c)
target_include_directories(sp_enemy_sprites_tests PRIVATE ${CMAKE_CURRENT_SOURCE_DIR}/include)
target_link_libraries(sp_enemy_sprites_tests PRIVATE sp_game sp_render)
add_executable(sp_enemy_feedback_view_tests tests/test_enemy_feedback_view.c)
target_include_directories(sp_enemy_feedback_view_tests PRIVATE ${CMAKE_CURRENT_SOURCE_DIR}/include)
target_link_libraries(sp_enemy_feedback_view_tests PRIVATE sp_game sp_render)
add_executable(sp_attack_fx_tests tests/test_attack_fx.c)
target_include_directories(sp_attack_fx_tests PRIVATE ${CMAKE_CURRENT_SOURCE_DIR}/include)
target_link_libraries(sp_attack_fx_tests PRIVATE sp_game sp_render)
add_executable(sp_hitstop_tests tests/test_hitstop.c)
add_executable(sp_burst_skill_tests tests/test_burst_skill.c)
target_include_directories(sp_burst_skill_tests PRIVATE ${CMAKE_CURRENT_SOURCE_DIR}/include)
target_include_directories(sp_hitstop_tests PRIVATE ${CMAKE_CURRENT_SOURCE_DIR}/include)
add_executable(sp_header_check tests/header_check.c)
target_include_directories(sp_header_check PRIVATE ${CMAKE_CURRENT_SOURCE_DIR}/include)
if(MSVC)
    target_compile_options(sp_burst_skill_tests PRIVATE /W4)
    target_compile_options(sp_demo_console_tests PRIVATE /W4)
    target_compile_options(sp_console_upgrades_tests PRIVATE /W4)
    target_compile_options(sp_header_check PRIVATE /W4)
    target_compile_options(sp_player_low_hp_key_tests PRIVATE /W4)
    target_compile_options(sp_enemy_sprites_tests PRIVATE /W4)
    target_compile_options(sp_enemy_behavior_tests PRIVATE /W4)
    target_compile_options(sp_enemy_feedback_view_tests PRIVATE /W4)
    target_compile_options(sp_attack_fx_tests PRIVATE /W4)
else()
    target_compile_options(sp_burst_skill_tests PRIVATE -Wall -Wextra -Wpedantic -Wconversion)
    target_compile_options(sp_demo_console_tests PRIVATE -Wall -Wextra -Wpedantic -Wconversion)
    target_compile_options(sp_console_upgrades_tests PRIVATE -Wall -Wextra -Wpedantic -Wconversion)
    target_compile_options(sp_header_check PRIVATE -Wall -Wextra -Wpedantic -Wconversion)
    target_compile_options(sp_player_low_hp_key_tests PRIVATE -Wall -Wextra -Wpedantic -Wconversion)
    target_compile_options(sp_enemy_sprites_tests PRIVATE -Wall -Wextra -Wpedantic -Wconversion)
    target_compile_options(sp_enemy_behavior_tests PRIVATE -Wall -Wextra -Wpedantic -Wconversion)
    target_compile_options(sp_enemy_feedback_view_tests PRIVATE -Wall -Wextra -Wpedantic -Wconversion)
    target_compile_options(sp_attack_fx_tests PRIVATE -Wall -Wextra -Wpedantic -Wconversion)
endif()
add_executable(sp_v7d_boundary_upgrade_tests tests/test_v7d_boundary_upgrade.c)
target_include_directories(sp_v7d_boundary_upgrade_tests PRIVATE ${CMAKE_CURRENT_SOURCE_DIR}/include)
target_link_libraries(sp_v7d_boundary_upgrade_tests PRIVATE sp_render)
enable_testing()
add_executable(sp_riscv_memory_tests tests/test_riscv_memory.c)
target_include_directories(sp_riscv_memory_tests PRIVATE ${CMAKE_CURRENT_SOURCE_DIR}/include)
add_test(NAME riscv_memory_contract COMMAND sp_riscv_memory_tests)
add_test(NAME v4_damage_view_contract COMMAND sp_v4_damage_view_tests)
add_test(NAME v4_progression_contract COMMAND sp_v4_progression_tests)
add_test(NAME world_camera_contract COMMAND sp_world_camera_tests)
add_test(NAME enemies_spawn_offscreen COMMAND sp_offscreen_spawn_tests)
add_test(NAME render_contract COMMAND sp_render_tests)
add_test(NAME game_contract COMMAND sp_game_tests)
add_executable(sp_regeneration_tests tests/test_regeneration.c)
target_include_directories(sp_regeneration_tests PRIVATE ${CMAKE_CURRENT_SOURCE_DIR}/include)
add_test(NAME player_regeneration COMMAND sp_regeneration_tests)
add_executable(sp_shoulder_controls_tests tests/test_shoulder_controls.c)
target_include_directories(sp_shoulder_controls_tests PRIVATE ${CMAKE_CURRENT_SOURCE_DIR}/include)
add_test(NAME shoulder_controls COMMAND sp_shoulder_controls_tests)
add_test(NAME demo_console_contract COMMAND sp_demo_console_tests)
add_test(NAME weapon_modes_contract COMMAND sp_weapon_modes_tests)
add_test(NAME demo_mode_contract COMMAND sp_demo_mode_tests)
add_test(NAME console_upgrades_contract COMMAND sp_console_upgrades_tests)
add_test(NAME console_hotkeys_contract COMMAND sp_console_hotkeys_tests)
add_test(NAME game_view_contract COMMAND sp_game_view_tests)
add_test(NAME title_animation_contract COMMAND sp_title_animation_tests)
add_test(NAME player_animation_contract COMMAND sp_player_animation_tests)
add_test(NAME player_low_hp_key_contract COMMAND sp_player_low_hp_key_tests)
add_test(NAME enemy_behavior_contract COMMAND sp_enemy_behavior_tests)
add_test(NAME enemy_collision_behavior COMMAND sp_enemy_collision_tests)
# 无限地图核心：整步平移、网格归属、坐标有界、Boss 牵引与双实例可复现。
add_executable(sp_infinite_core_tests tests/test_infinite_core.c)
target_include_directories(sp_infinite_core_tests PRIVATE ${CMAKE_CURRENT_SOURCE_DIR}/include)
target_compile_definitions(sp_infinite_core_tests PRIVATE SP_GRID_POSITION_CHECK)
add_test(NAME infinite_map_core COMMAND sp_infinite_core_tests)
add_test(NAME armored_laser_contract COMMAND sp_armored_laser_tests)
add_test(NAME v7d_boundary_upgrade_contract COMMAND sp_v7d_boundary_upgrade_tests)
add_test(NAME armored_ray_budget_contract COMMAND sp_armored_ray_budget_tests)
add_test(NAME enemy_sprites_contract COMMAND sp_enemy_sprites_tests)
add_test(NAME enemy_feedback_view_contract COMMAND sp_enemy_feedback_view_tests)
add_test(NAME attack_fx_sprite_contract COMMAND sp_attack_fx_tests)
add_test(NAME hitstop_controller COMMAND sp_hitstop_tests)
add_test(NAME burst_skill_contract COMMAND sp_burst_skill_tests)
add_test(NAME public_headers COMMAND sp_header_check)

# Optional asset pipeline regression: ordinary builds still work without
# Python/Pillow because generated RGB565 headers are checked into the project.
find_package(Python3 COMPONENTS Interpreter REQUIRED)
add_test(NAME enemy_collision_exact_geometry
    COMMAND "${Python3_EXECUTABLE}" "${CMAKE_CURRENT_SOURCE_DIR}/tests/test_enemy_collision_math.py"
            "$<TARGET_FILE:sp_enemy_collision_tests>")
file(GLOB SP_ASSET_HEADERS CONFIGURE_DEPENDS "${CMAKE_CURRENT_SOURCE_DIR}/platform/pc/*.h")
add_custom_command(OUTPUT "${CMAKE_CURRENT_BINARY_DIR}/starport.spak"
    COMMAND "${Python3_EXECUTABLE}" "${CMAKE_CURRENT_SOURCE_DIR}/tools/build_asset_pack.py"
            --output "${CMAKE_CURRENT_BINARY_DIR}/starport.spak"
    DEPENDS ${SP_ASSET_HEADERS} tools/build_asset_pack.py include/sp/pixel_font.h
    VERBATIM)
add_custom_target(starport_assets ALL DEPENDS "${CMAKE_CURRENT_BINARY_DIR}/starport.spak")
add_executable(sp_port_tests tests/test_port.c)
target_link_libraries(sp_port_tests PRIVATE sp_game_view)
add_dependencies(sp_port_tests starport_assets)
add_test(NAME starport_production_port COMMAND sp_port_tests "${CMAKE_CURRENT_BINARY_DIR}/starport.spak")
add_executable(sp_runtime_cadence_tests tests/test_runtime_cadence.c)
target_link_libraries(sp_runtime_cadence_tests PRIVATE sp_game_view)
add_test(NAME runtime_render_cadence COMMAND sp_runtime_cadence_tests)
add_executable(sp_feedback_tests tests/test_feedback.c)
target_link_libraries(sp_feedback_tests PRIVATE sp_game_view)
add_test(NAME game_feedback_events COMMAND sp_feedback_tests)
add_executable(sp_rect_transport_tests tests/test_rect_transport.c ../drivers/starport_commands.c)
target_include_directories(sp_rect_transport_tests PRIVATE ../include)
target_link_libraries(sp_rect_transport_tests PRIVATE sp_game_view)
add_dependencies(sp_rect_transport_tests starport_assets)
add_test(NAME rectangle_list_transport COMMAND sp_rect_transport_tests "${CMAKE_CURRENT_BINARY_DIR}/starport.spak")
# 无限地图画面：真实资源包、平移后画面连续、地板全覆盖、往返一致与板端编码对照。
add_executable(sp_infinite_map_tests tests/test_infinite_map.c ../drivers/starport_commands.c)
target_include_directories(sp_infinite_map_tests PRIVATE ../include)
target_link_libraries(sp_infinite_map_tests PRIVATE sp_game_view)
add_dependencies(sp_infinite_map_tests starport_assets)
add_test(NAME infinite_map_view COMMAND sp_infinite_map_tests "${CMAKE_CURRENT_BINARY_DIR}/starport.spak")
# 静态 HUD 层：预渲染静态部分 + 动态部分与逐条绘制整帧逐像素一致。
add_executable(sp_hud_static_tests tests/test_hud_static.c)
target_link_libraries(sp_hud_static_tests PRIVATE sp_game_view)
add_dependencies(sp_hud_static_tests starport_assets)
add_test(NAME hud_static_layer COMMAND sp_hud_static_tests "${CMAKE_CURRENT_BINARY_DIR}/starport.spak")
add_executable(sp_board_frame tools/render_board_frame.c)
target_link_libraries(sp_board_frame PRIVATE sp_render)
if(Python3_Interpreter_FOUND)
    # Standard-library-only release packaging contract. Keep it runnable even
    # when Pillow is not installed on the build host.
    add_test(NAME windows_publish_assets_contract
             COMMAND "${Python3_EXECUTABLE}"
                     "${CMAKE_CURRENT_SOURCE_DIR}/tests/test_publish_asset_contract.py")
    execute_process(
        COMMAND "${Python3_EXECUTABLE}" -c "import PIL"
        RESULT_VARIABLE SP_PILLOW_STATUS
        OUTPUT_QUIET ERROR_QUIET)
    if(SP_PILLOW_STATUS EQUAL 0)
        add_test(NAME sprite_png_converters_contract
                 COMMAND "${Python3_EXECUTABLE}"
                         "${CMAKE_CURRENT_SOURCE_DIR}/tests/test_sprite_converters.py")
        add_test(NAME title_art_contract
                 COMMAND "${Python3_EXECUTABLE}"
                         "${CMAKE_CURRENT_SOURCE_DIR}/tests/test_title_art.py")
        add_test(NAME armored_ray_art_contract
                 COMMAND "${Python3_EXECUTABLE}"
                         "${CMAKE_CURRENT_SOURCE_DIR}/tests/test_armored_ray_art.py")
        add_test(NAME rgb565_asset_manifest_contract
                 COMMAND "${Python3_EXECUTABLE}"
                         "${CMAKE_CURRENT_SOURCE_DIR}/tests/test_asset_manifest.py")
    endif()
endif()

if(WIN32)
    add_executable(starport_game WIN32 platform/pc/win32_main.c)
    add_dependencies(starport_game starport_assets)
    add_custom_command(TARGET starport_game POST_BUILD
        COMMAND ${CMAKE_COMMAND} -E copy_if_different "${CMAKE_CURRENT_BINARY_DIR}/starport.spak"
                "$<TARGET_FILE_DIR:starport_game>/starport.spak")
    target_link_libraries(starport_game PRIVATE sp_game_view user32 gdi32)
    if(MSVC)
        target_compile_options(starport_game PRIVATE /W4)
    else()
        target_compile_options(starport_game PRIVATE -Wall -Wextra -Wpedantic -Wconversion)
    endif()
endif()

# This intentionally does NOT declare fake game, SDL or FPGA executable targets.
# Those implementations are milestones described in docs/architecture.

add_executable(sp_stealth_enemy_tests tests/test_stealth_enemy.c)
target_include_directories(sp_stealth_enemy_tests PRIVATE ${CMAKE_CURRENT_SOURCE_DIR}/include)
add_test(NAME stealth_enemy_contract COMMAND sp_stealth_enemy_tests)

# Native V7J pixel UI layout and actual RGB565 rendering regression.
add_executable(sp_v7j_ui_tests tests/test_v7j_ui.c)
target_include_directories(sp_v7j_ui_tests PRIVATE ${CMAKE_CURRENT_SOURCE_DIR}/include)
target_link_libraries(sp_v7j_ui_tests PRIVATE sp_render)
add_test(NAME v7j_native_ui_contract COMMAND sp_v7j_ui_tests)

# V7K normal-play weapon evolution; build-only by default on Windows releases.
add_executable(sp_v7k_evolution_tests tests/test_v7k_evolution.c)
target_include_directories(sp_v7k_evolution_tests PRIVATE ${CMAKE_CURRENT_SOURCE_DIR}/include)
add_test(NAME v7k_weapon_evolution_contract COMMAND sp_v7k_evolution_tests)

add_executable(sp_v7k_ui_tests tests/test_v7k_ui.c)
target_include_directories(sp_v7k_ui_tests PRIVATE ${CMAKE_CURRENT_SOURCE_DIR}/include ${CMAKE_CURRENT_SOURCE_DIR}/platform/pc)
target_link_libraries(sp_v7k_ui_tests PRIVATE sp_render)
add_test(NAME v7k_ui_atlas_contract COMMAND sp_v7k_ui_tests)
foreach(ui_test sp_v7j_ui_tests sp_v7k_ui_tests)
    add_dependencies(${ui_test} starport_assets)
    target_compile_definitions(${ui_test} PRIVATE
        SP_TEST_ASSET_PACK="${CMAKE_CURRENT_BINARY_DIR}/starport.spak")
endforeach()

# V7L: exercise the actual RGB565 renderer with imported projectile atlases.
add_executable(sp_v7l_weapon_visual_tests tests/test_v7l_weapon_visual.c)
target_include_directories(sp_v7l_weapon_visual_tests PRIVATE ${CMAKE_CURRENT_SOURCE_DIR}/include)
target_link_libraries(sp_v7l_weapon_visual_tests PRIVATE sp_game sp_render)
add_test(NAME v7l_weapon_visual_contract COMMAND sp_v7l_weapon_visual_tests)
if(Python3_Interpreter_FOUND AND SP_PILLOW_STATUS EQUAL 0)
    add_test(NAME v7l_weapon_art_contract
             COMMAND "${Python3_EXECUTABLE}" "${CMAKE_CURRENT_SOURCE_DIR}/tests/test_v7l_weapon_art.py")
endif()

# V7P: guard against wrong-frame-size source crops and unrelated visual changes.
if(Python3_Interpreter_FOUND AND SP_PILLOW_STATUS EQUAL 0)
    add_test(NAME v7p_fx_geometry_contract
             COMMAND "${Python3_EXECUTABLE}" "${CMAKE_CURRENT_SOURCE_DIR}/tests/test_v7p_fx_geometry.py")
endif()

# V7Q developer console: complete help and deterministic evolution presets.
add_executable(sp_v7q_console_evolution_tests tests/test_v7q_console_evolution.c)
target_link_libraries(sp_v7q_console_evolution_tests PRIVATE sp_game)
add_test(NAME v7q_console_evolution_contract COMMAND sp_v7q_console_evolution_tests)

# V7S silver-haired player: authored action atlas, not procedural/placeholder art.
add_executable(sp_v7s_player_view_tests tests/test_v7s_player_view.c)
target_include_directories(sp_v7s_player_view_tests PRIVATE ${CMAKE_CURRENT_SOURCE_DIR}/include)
target_link_libraries(sp_v7s_player_view_tests PRIVATE sp_game sp_render)
add_test(NAME v7s_player_6actions_4directions_rgb565 COMMAND sp_v7s_player_view_tests)
if(Python3_Interpreter_FOUND)
    add_test(NAME v7s_player_png_header_contract
        COMMAND "${Python3_EXECUTABLE}" "${CMAKE_CURRENT_SOURCE_DIR}/tests/test_v7s_player_atlas.py")
endif()

# V7T opt-in Touhou-style AEGIS-OMEGA encounter / replay-stable debug commands.
add_executable(sp_v7t_boss_tests tests/test_v7t_boss.c)
target_link_libraries(sp_v7t_boss_tests PRIVATE sp_game)
add_test(NAME v7t_boss_phases_and_debug COMMAND sp_v7t_boss_tests)
add_executable(sp_boss_rework_tests tests/test_boss_rework.c)
target_link_libraries(sp_boss_rework_tests PRIVATE sp_game_view)
add_test(NAME boss_rework_mechanics COMMAND sp_boss_rework_tests)
if(Python3_Interpreter_FOUND AND SP_PILLOW_STATUS EQUAL 0)
    add_test(NAME v7t_boss_rgb565_source
        COMMAND "${Python3_EXECUTABLE}" "${CMAKE_CURRENT_SOURCE_DIR}/tests/test_v7t_boss_art.py")
endif()
add_executable(sp_v7t_boss_view_tests tests/test_v7t_boss_view.c)
target_include_directories(sp_v7t_boss_view_tests PRIVATE ${CMAKE_CURRENT_SOURCE_DIR}/include)
target_link_libraries(sp_v7t_boss_view_tests PRIVATE sp_game sp_render)
add_test(NAME v7t_boss_view_rgb565_and_beam COMMAND sp_v7t_boss_view_tests)

# V7V: normal follow camera with unrestricted world movement, independently
# patrolling Boss, phase-safe animations and delayed eight-frame death.
add_executable(sp_v7v_boss_free_camera_tests tests/test_v7v_boss_free_camera.c)
target_include_directories(sp_v7v_boss_free_camera_tests PRIVATE ${CMAKE_CURRENT_SOURCE_DIR}/include)
target_link_libraries(sp_v7v_boss_free_camera_tests PRIVATE sp_game_view)
add_test(NAME v7v_boss_free_camera_and_animation COMMAND sp_v7v_boss_free_camera_tests)

# V7W: further Boss/player separation without cropping, and phase-change
# tell/clear animations that preserve the fully free normal follow camera.
add_executable(sp_v7w_boss_spacing_phase_tests tests/test_v7w_boss_spacing_phase.c)
target_include_directories(sp_v7w_boss_spacing_phase_tests PRIVATE ${CMAKE_CURRENT_SOURCE_DIR}/include)
target_link_libraries(sp_v7w_boss_spacing_phase_tests PRIVATE sp_game_view)
add_test(NAME v7w_boss_spacing_phase_presentation COMMAND sp_v7w_boss_spacing_phase_tests)

# V7Y: Boss reverses vertical lane at world north wall; sprite and telegraph
# change facing together while the player camera remains unconstrained.
add_executable(sp_v7y_boss_wall_turn_tests tests/test_v7y_boss_wall_turn.c)
target_include_directories(sp_v7y_boss_wall_turn_tests PRIVATE ${CMAKE_CURRENT_SOURCE_DIR}/include)
target_link_libraries(sp_v7y_boss_wall_turn_tests PRIVATE sp_game_view)
add_test(NAME v7y_boss_north_wall_rear_facing COMMAND sp_v7y_boss_wall_turn_tests)

# V7Z: 5-minute survivor finale, isolated boss, animated fly-in and turns.
add_executable(sp_v7z_finale_cinematics_tests tests/test_v7z_finale_cinematics.c)
target_include_directories(sp_v7z_finale_cinematics_tests PRIVATE ${CMAKE_CURRENT_SOURCE_DIR}/include)
target_link_libraries(sp_v7z_finale_cinematics_tests PRIVATE sp_game_view)
add_test(NAME v7z_normal_finale_and_boss_cinematics COMMAND sp_v7z_finale_cinematics_tests)
if(Python3_Interpreter_FOUND AND SP_PILLOW_STATUS EQUAL 0)
    add_test(NAME v7z_cinematics_exact_rgb565
        COMMAND "${Python3_EXECUTABLE}" "${CMAKE_CURRENT_SOURCE_DIR}/tests/test_v7z_cinematic_art.py")
endif()

add_executable(sp_v8e_fx_render_tests tests/test_v8e_fx_render.c)
target_include_directories(sp_v8e_fx_render_tests PRIVATE ${CMAKE_CURRENT_SOURCE_DIR}/include)
target_link_libraries(sp_v8e_fx_render_tests PRIVATE sp_game sp_render)
add_test(NAME v8e_real_rgb565_laser_axes_dash_source_crop COMMAND sp_v8e_fx_render_tests)

add_executable(sp_v8e_dash_logic_tests tests/test_v8e_dash_logic.c)
target_include_directories(sp_v8e_dash_logic_tests PRIVATE ${CMAKE_CURRENT_SOURCE_DIR}/include)
target_link_libraries(sp_v8e_dash_logic_tests PRIVATE sp_game)
add_test(NAME v8e_dash_four_directions_real_game_core COMMAND sp_v8e_dash_logic_tests)

if(Python3_Interpreter_FOUND)
    add_test(NAME v8e_sprite_orientation_and_rgb565_contract
        COMMAND "${Python3_EXECUTABLE}" "${CMAKE_CURRENT_SOURCE_DIR}/tests/test_v8e_fx_atlas.py")
endif()

# 古蜀 V55 的真实规则回归，包含六种招式、四周环流、只读动画时钟与独立神鸟。
add_executable(sp_huishi_core_tests tests/test_huishi_r4_core.c)
add_executable(sp_gushu_patterns_tests tests/test_v53_boss_patterns.c)
add_executable(sp_gushu_curtain_tests tests/test_v55_boss_curtain.c)
add_executable(sp_gushu_birds_tests tests/test_v42_divine_birds.c)
add_executable(sp_gushu_feathers_tests tests/test_v43_bird_facing_feathers.c)
foreach(gushu_test sp_huishi_core_tests sp_gushu_patterns_tests sp_gushu_curtain_tests sp_gushu_birds_tests sp_gushu_feathers_tests)
    target_link_libraries(${gushu_test} PRIVATE sp_game_view)
    add_test(NAME ${gushu_test} COMMAND ${gushu_test})
endforeach()
add_dependencies(sp_v7l_weapon_visual_tests starport_assets)
target_compile_definitions(sp_v7l_weapon_visual_tests PRIVATE SP_TEST_ASSET_PACK="${CMAKE_CURRENT_BINARY_DIR}/starport.spak")

add_dependencies(sp_v7t_boss_view_tests starport_assets)
target_compile_definitions(sp_v7t_boss_view_tests PRIVATE SP_TEST_ASSET_PACK="${CMAKE_CURRENT_BINARY_DIR}/starport.spak")

# V56 integration: real phase persistence, protected assembly and baked bullet bearings.
add_executable(sp_v56_carryover_tests tests/test_v56_phase_carryover.c)
target_include_directories(sp_v56_carryover_tests PRIVATE ${CMAKE_CURRENT_SOURCE_DIR}/include)
add_test(NAME sp_v56_carryover_tests COMMAND sp_v56_carryover_tests)
add_executable(sp_v56_assembly_tests tests/test_v56_boss_assembly.c)
target_include_directories(sp_v56_assembly_tests PRIVATE ${CMAKE_CURRENT_SOURCE_DIR}/include)
add_test(NAME sp_v56_assembly_tests COMMAND sp_v56_assembly_tests)
add_executable(sp_v56_jade_core_tests tests/test_v56_jade_core.c)
target_include_directories(sp_v56_jade_core_tests PRIVATE ${CMAKE_CURRENT_SOURCE_DIR}/include)
add_test(NAME sp_v56_jade_core_tests COMMAND sp_v56_jade_core_tests)

add_executable(sp_v56_board_integration_tests tests/test_v56_board_integration.c)
target_link_libraries(sp_v56_board_integration_tests PRIVATE sp_game_view)
add_dependencies(sp_v56_board_integration_tests starport_assets)
add_test(NAME v56_board_controls_and_native_menus COMMAND sp_v56_board_integration_tests "${CMAKE_CURRENT_BINARY_DIR}/starport.spak")

target_sources(sp_v56_board_integration_tests PRIVATE ../drivers/starport_commands.c)
target_include_directories(sp_v56_board_integration_tests PRIVATE ../include)
