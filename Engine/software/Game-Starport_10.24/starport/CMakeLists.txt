cmake_minimum_required(VERSION 3.20)
project(starport_framework VERSION 0.2.0 LANGUAGES C)
set(CMAKE_C_STANDARD 11)
set(CMAKE_C_STANDARD_REQUIRED ON)
set(CMAKE_C_EXTENSIONS OFF)

add_library(sp_render STATIC
    src/render/command_list.c
    src/render/sw_renderer.c)
target_include_directories(sp_render PUBLIC ${CMAKE_CURRENT_SOURCE_DIR}/include)

add_library(sp_game STATIC src/core/game.c src/core/demo_console.c)
target_include_directories(sp_game PUBLIC ${CMAKE_CURRENT_SOURCE_DIR}/include)

add_library(sp_game_view STATIC src/view/game_view.c src/view/camera.c)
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
add_test(NAME v4_damage_view_contract COMMAND sp_v4_damage_view_tests)
add_test(NAME v4_progression_contract COMMAND sp_v4_progression_tests)
add_test(NAME world_camera_contract COMMAND sp_world_camera_tests)
add_test(NAME render_contract COMMAND sp_render_tests)
add_test(NAME game_contract COMMAND sp_game_tests)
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
find_package(Python3 COMPONENTS Interpreter QUIET)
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

# V8F: unbounded world rebase / deterministic scenery / actual RGB565 raster regression
add_executable(sp_v8f_infinite_map_tests tests/test_infinite_map.c)
target_include_directories(sp_v8f_infinite_map_tests PRIVATE ${CMAKE_CURRENT_SOURCE_DIR}/include ${CMAKE_CURRENT_SOURCE_DIR}/platform/pc)
target_link_libraries(sp_v8f_infinite_map_tests PRIVATE sp_game_view)
add_test(NAME v8f_infinite_map_rebase_scenery_rgb565 COMMAND sp_v8f_infinite_map_tests)

# V8G: confirm the final hand-painted floor / six-module atlas is what the renderer embeds.
if(Python3_Interpreter_FOUND AND SP_PILLOW_STATUS EQUAL 0)
    add_test(NAME v8g_authored_floor_six_modules_exact_rgb565
        COMMAND "${Python3_EXECUTABLE}" "${CMAKE_CURRENT_SOURCE_DIR}/tests/test_v8g_map_art.py")
endif()
