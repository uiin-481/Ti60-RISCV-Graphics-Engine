#define WIN32_LEAN_AND_MEAN
#include <windows.h>

#include "boss_aegis.h"
#include "boss_cinematics.h"
#include "boss_bullets.h"
#include "boss_laser_fx.h"
#include "player_dash_fx.h"
#include "sp/game_view.h"
#include "sp/demo_console.h"
#include "sp/hitstop.h"
#include "sp/aligned_storage.h"
#include "player_anim.h"
#include "attack_fx.h"
#include "enemy_sprites.h"
#include "armored_mech.h"
#include "stealth_sprites.h"
#include "background_art.h"
#include "infinite_map_art.h"
#include "title_art.h"
#include "ui_art.h"
#include "sp/camera.h"
#include "console_hotkeys.h"

#include <inttypes.h>
#include <stdio.h>
#include <string.h>

#define SP_SCREEN_W 640
#define SP_SCREEN_H 480
#define SP_HUD_H 64
#define SP_WORLD_H (SP_SCREEN_H - SP_HUD_H)
#define SP_BG_PAD 4
#define SP_BG_W (SP_BACKGROUND_ART_WIDTH + 2 * SP_BG_PAD)
#define SP_BG_H (SP_BACKGROUND_ART_HEIGHT + 2 * SP_BG_PAD)
#define SP_ASSET_COUNT 41
/* 10 thin beam body tiles + endcaps per armored enemy can exceed 8192
 * commands in extreme 600+ mech demos; PC-only pool remains static. */
#define SP_COMMAND_CAPACITY 16384
#define SP_COLOR_KEY UINT16_C(0xf81f)

enum sp_asset_id {
    ASSET_BACKGROUND = 0, ASSET_PLAYER, ASSET_CHASER, ASSET_SPRINTER,
    ASSET_SPRINTER_WARNING_FX, ASSET_ARMORED, ASSET_ARMORED_LASER, ASSET_BOLT,
    ASSET_DRONE, ASSET_SHOCKWAVE, ASSET_XP, ASSET_EXPLOSION, ASSET_SHIELD,
    ASSET_WAVE_64, ASSET_WAVE_80, ASSET_WAVE_96, ASSET_WAVE_112,
    ASSET_BOLT_IMPACT, ASSET_DRONE_IMPACT, ASSET_BURST_WAVE,
    ASSET_BOLT_PIERCE, ASSET_BOLT_BLAST, ASSET_STEALTH_WALK, ASSET_STEALTH_STATES,
    ASSET_STEALTH_CLOAK_IN, ASSET_STEALTH_CLOAK_OUT,
    ASSET_ARMORED_WARNING, ASSET_ARMORED_SHIELD_FX,
    ASSET_TITLE_BACKGROUND, ASSET_TITLE_AMBIENT_FX,
    ASSET_UI_COMPONENTS, ASSET_UPGRADE_ICONS,
    ASSET_BLAST_EXPLOSION, ASSET_PLASMA_FIELD, ASSET_BOSS,
    ASSET_BOSS_BULLETS, ASSET_BOSS_LASER_FX, ASSET_BOSS_CINEMATICS, ASSET_PLAYER_DASH_FX,
    ASSET_INFINITE_FLOOR, ASSET_INFINITE_PREFABS
};

typedef union sp_pc_game_storage {
    SP_ALIGNAS_16 unsigned char bytes[512 * 1024];
} sp_pc_game_storage;

typedef struct sp_dib_info {
    BITMAPINFOHEADER header;
    DWORD masks[3];
} sp_dib_info;

static uint8_t g_framebuffers[2][SP_SCREEN_W * SP_SCREEN_H * 2];
static uint8_t g_background[SP_BG_W * SP_BG_H * 2];
/* Eight 320x320 RGB565 frames generated once from the existing 112px art. */
static uint8_t g_burst_sheet[8u * 320u * 320u * 2u];
/* Player RGB565 atlas is precomputed; no copy or mirrored image buffer needed. */
static uint8_t g_xp[8 * 8 * 2];
static uint8_t g_shield[24 * 24 * 2];
static sp_texture g_textures[SP_ASSET_COUNT];
static sp_render_command g_commands[SP_COMMAND_CAPACITY];
static sp_pc_game_storage g_game_storage;
static volatile LONG g_front_index;
static int g_running = 1;
static sp_input_bits g_pending_pressed;
static sp_input_bits g_pending_released;
/* In-window developer console. Tab works on laptops with Fn/media-key F1. */
static int g_console_open;
static double g_fps_value;
static double g_frame_ms;
static unsigned g_render_commands;
static unsigned g_visible_enemies;
static int g_demo_active;
static unsigned g_demo_target;
static char g_console_input[96];
static size_t g_console_input_length;
static char g_console_feedback[360] = "Type help (1..5) for all commands. Evolve preset plasma / nova / lance to test special attacks.";
static char g_console_pending[96];
static int g_console_execute_pending;
#define SP_CONSOLE_HISTORY_SIZE 16
static char g_console_history[SP_CONSOLE_HISTORY_SIZE][96];
static unsigned g_console_history_count;
static unsigned g_console_history_cursor;

static void sp_console_history_save(const char *command)
{
    unsigned i;
    if (command[0] == '\0') return;
    if (g_console_history_count &&
        strcmp(g_console_history[g_console_history_count - 1u], command) == 0) {
        g_console_history_cursor = g_console_history_count;
        return;
    }
    if (g_console_history_count == SP_CONSOLE_HISTORY_SIZE) {
        for (i = 1u; i < SP_CONSOLE_HISTORY_SIZE; ++i)
            memcpy(g_console_history[i - 1u], g_console_history[i], 96u);
        --g_console_history_count;
    }
    memcpy(g_console_history[g_console_history_count], command, strlen(command) + 1u);
    ++g_console_history_count;
    g_console_history_cursor = g_console_history_count;
}

static void sp_console_history_move(int direction)
{
    if (!g_console_history_count) return;
    if (direction < 0 && g_console_history_cursor > 0u)
        --g_console_history_cursor;
    else if (direction > 0 && g_console_history_cursor < g_console_history_count)
        ++g_console_history_cursor;
    if (g_console_history_cursor == g_console_history_count)
        g_console_input[0] = '\0';
    else
        memcpy(g_console_input, g_console_history[g_console_history_cursor], 96u);
    g_console_input_length = strlen(g_console_input);
}


static void sp_console_draw(HDC dc, const RECT *client)
{
    if (g_demo_active) {
        char line[192];
        RECT strip = {12, 10, client->right - 12, 34};
        HBRUSH brush = CreateSolidBrush(RGB(15, 28, 43));
        FillRect(dc, &strip, brush);
        DeleteObject(brush);
        SetBkMode(dc, TRANSPARENT);
        SetTextColor(dc, RGB(110, 230, 238));
        _snprintf_s(line, sizeof(line), _TRUNCATE,
                    "DEMO | FPS %.1f | Frame %.2f ms | Enemies %u/%u | Commands %u",
                    g_fps_value, g_frame_ms, g_visible_enemies, g_demo_target, g_render_commands);
        TextOutA(dc, 20, 14, line, (int)strlen(line));
    }
    RECT panel, hint;
    HFONT previous;
    HBRUSH bg, outline;
    int line_height = 23;
    int base_y;
    char text_line[128];
    SetBkMode(dc, TRANSPARENT);
    previous = (HFONT)SelectObject(dc, GetStockObject(ANSI_FIXED_FONT));
    if (!g_console_open) {
        hint.left = client->right - 120;
        hint.top = client->bottom - 26;
        hint.right = client->right - 8;
        hint.bottom = client->bottom - 7;
        bg = CreateSolidBrush(RGB(12, 21, 32));
        FillRect(dc, &hint, bg);
        DeleteObject(bg);
        SetTextColor(dc, RGB(130, 190, 220));
        TextOutA(dc, hint.left + 4, hint.top + 2, "TAB: CONSOLE", 12);
        SelectObject(dc, previous);
        return;
    }
    panel.left = 12;
    panel.right = client->right - 12;
    panel.bottom = client->bottom - 14;
    panel.top = panel.bottom - 216;
    if (panel.top < 12) panel.top = 12;
    bg = CreateSolidBrush(RGB(11, 19, 29));
    outline = CreateSolidBrush(RGB(67, 153, 189));
    FillRect(dc, &panel, bg);
    FrameRect(dc, &panel, outline);
    DeleteObject(bg);
    DeleteObject(outline);
    base_y = panel.top + 10;
    SetTextColor(dc, RGB(85, 220, 235));
    TextOutA(dc, panel.left + 12, base_y, "STARPORT | DEMO CONSOLE  [Tab/F1/Esc: close]",
             (int)strlen("STARPORT | DEMO CONSOLE  [Tab/F1/Esc: close]"));
    SetTextColor(dc, RGB(170, 200, 213));
    TextOutA(dc, panel.left + 12, base_y + line_height,
             "help 1..5 | evolve preset plasma | evolve reset | status",
             (int)strlen("help 1..5 | evolve preset plasma | evolve reset | status"));
    {
        RECT message = { panel.left + 12, base_y + 2 * line_height,
                         panel.right - 10, base_y + 2 * line_height + 90 };
        SetTextColor(dc, RGB(242, 205, 110));
        DrawTextA(dc, g_console_feedback, -1, &message,
                  DT_LEFT | DT_WORDBREAK | DT_NOPREFIX);
    }
    SetTextColor(dc, RGB(235, 245, 248));
    text_line[0] = '>';
    text_line[1] = ' ';
    memcpy(text_line + 2, g_console_input, g_console_input_length);
    text_line[2 + g_console_input_length] = '_';
    text_line[3 + g_console_input_length] = '\0';
    TextOutA(dc, panel.left + 12, base_y + 156,
             text_line, (int)strlen(text_line));
    SetTextColor(dc, RGB(118, 155, 180));
    TextOutA(dc, panel.left + 12, base_y + 178,
             "UP/DOWN: command history  |  Enter: run  |  Esc: close",
             (int)strlen("UP/DOWN: command history  |  Enter: run  |  Esc: close"));
    SelectObject(dc, previous);
}

static void sp_write_pixel(uint8_t *pixels, int width, int x, int y, uint16_t color)
{
    size_t offset = ((size_t)y * (size_t)width + (size_t)x) * 2u;
    pixels[offset] = (uint8_t)(color & 0xffu);
    pixels[offset + 1] = (uint8_t)(color >> 8);
}

static uint16_t sp_read_pixel(const uint8_t *pixels, int width, int x, int y)
{
    size_t offset = ((size_t)y * (size_t)width + (size_t)x) * 2u;
    return (uint16_t)(pixels[offset] | ((uint16_t)pixels[offset + 1] << 8));
}

static void sp_clear_texture(uint8_t *pixels, int width, int height, uint16_t color)
{
    int x, y;
    for (y = 0; y < height; ++y)
        for (x = 0; x < width; ++x) sp_write_pixel(pixels, width, x, y, color);
}

static void sp_disc(uint8_t *pixels, int width, int height, int cx, int cy,
                    int radius, uint16_t color)
{
    int x, y;
    for (y = 0; y < height; ++y) {
        for (x = 0; x < width; ++x) {
            int dx = x - cx, dy = y - cy;
            if (dx * dx + dy * dy <= radius * radius)
                sp_write_pixel(pixels, width, x, y, color);
        }
    }
}

static sp_texture sp_make_texture(const uint8_t *pixels, uint32_t width, uint32_t height)
{
    sp_texture texture;
    texture.pixels = pixels;
    texture.width = width;
    texture.height = height;
    texture.pitch_bytes = width * 2u;
    texture.byte_size = (size_t)width * height * 2u;
    return texture;
}

static void sp_build_assets(void)
{
    int x, y;    /* Copy the editable 1024x768 world PNG into a padded texture so small
     * camera kicks never expose borders. Edge pixels are replicated into the
     * 4px margin around the world. */
    for (y = 0; y < SP_BG_H; ++y) {
        for (x = 0; x < SP_BG_W; ++x) {
            int sx = x - SP_BG_PAD;
            int sy = y - SP_BG_PAD;
            uint16_t pixel;
            if (sx < 0) sx = 0;
            if (sy < 0) sy = 0;
            if (sx >= SP_BACKGROUND_ART_WIDTH) sx = SP_BACKGROUND_ART_WIDTH - 1;
            if (sy >= SP_BACKGROUND_ART_HEIGHT) sy = SP_BACKGROUND_ART_HEIGHT - 1;
            pixel = sp_read_pixel(sp_background_art_rgb565, SP_BACKGROUND_ART_WIDTH, sx, sy);
            sp_write_pixel(g_background, SP_BG_W, x, y, pixel);
        }
    }

    sp_clear_texture(g_xp, 8, 8, SP_COLOR_KEY);
    sp_disc(g_xp, 8, 8, 4, 4, 3, UINT16_C(0x07ff));
    sp_clear_texture(g_shield, 24, 24, SP_COLOR_KEY);
    for (y = 0; y < 24; ++y) for (x = 0; x < 24; ++x) {
        int dx = x - 12, dy = y - 12, d = dx * dx + dy * dy;
        if (d >= 90 && d <= 132) sp_write_pixel(g_shield, 24, x, y, UINT16_C(0x07ff));
    }

    g_textures[ASSET_BACKGROUND] = sp_make_texture(g_background, SP_BG_W, SP_BG_H);
    g_textures[ASSET_INFINITE_FLOOR] = sp_make_texture(sp_infinite_floor, 512, 512);
    g_textures[ASSET_INFINITE_PREFABS] = sp_make_texture(sp_infinite_prefabs, 960, 160);
    g_textures[ASSET_TITLE_BACKGROUND] = sp_make_texture(sp_title_bg_rgb565, 640, 480);
    g_textures[ASSET_TITLE_AMBIENT_FX] = sp_make_texture(sp_title_ambient_fx, 192, 96);
    /* Six 32x32 authored action atlases, four directions; all pixels embedded. */
    g_textures[ASSET_PLAYER] = sp_make_texture(
        sp_player_anim_rgb565, SP_PLAYER_ANIM_WIDTH, SP_PLAYER_ANIM_HEIGHT);
    /* Enemy animations are 4x32x32 embedded RGB565 sprite strips.
     * Logic/collision dimensions remain unchanged in src/core/game.c. */
    g_textures[ASSET_CHASER] = sp_make_texture(sp_enemy_chaser, SP_ENEMY_SHEET_WIDTH, SP_ENEMY_SHEET_HEIGHT);
    g_textures[ASSET_SPRINTER] = sp_make_texture(sp_enemy_sprinter, SP_ENEMY_SHEET_WIDTH, SP_ENEMY_SHEET_HEIGHT);
    g_textures[ASSET_SPRINTER_WARNING_FX] = sp_make_texture(sp_fx_sprinter_warning, 192, 32);
    g_textures[ASSET_ARMORED] = sp_make_texture(sp_armored_idle, 384, 384);
    g_textures[ASSET_ARMORED_LASER] = sp_make_texture(sp_armored_laser, 288, 384);
    g_textures[ASSET_ARMORED_WARNING] = sp_make_texture(sp_armored_warning, 288, 384);
    g_textures[ASSET_STEALTH_WALK] = sp_make_texture(sp_stealth_walk, 160, 40);
    g_textures[ASSET_STEALTH_STATES] = sp_make_texture(sp_stealth_states, 160, 120);
    g_textures[ASSET_STEALTH_CLOAK_IN] = sp_make_texture(sp_stealth_cloak_in, 288, 48);
    g_textures[ASSET_STEALTH_CLOAK_OUT] = sp_make_texture(sp_stealth_cloak_out, 288, 48);
    g_textures[ASSET_BOLT] = sp_make_texture(sp_fx_bolt, 96, 64);
    g_textures[ASSET_BOLT_PIERCE] = sp_make_texture(sp_fx_bolt_pierce, 144, 96);
    g_textures[ASSET_BOLT_BLAST] = sp_make_texture(sp_fx_bolt_blast, 144, 96);
    g_textures[ASSET_BOSS] = sp_make_texture(sp_boss_aegis_actions, 768, 1152);
    g_textures[ASSET_BOSS_CINEMATICS] = sp_make_texture(sp_boss_cinematics, 768, 288);
    g_textures[ASSET_BOSS_BULLETS] = sp_make_texture(sp_boss_bullets, 144, 24);
    g_textures[ASSET_BOSS_LASER_FX] = sp_make_texture(sp_boss_laser_fx, 256, 288);
    g_textures[ASSET_PLAYER_DASH_FX] = sp_make_texture(sp_player_dash_fx, 384, 256);
    g_textures[ASSET_BLAST_EXPLOSION] = sp_make_texture(sp_fx_blast_explosion, 576, 96);
    g_textures[ASSET_PLASMA_FIELD] = sp_make_texture(sp_fx_plasma_field, 384, 64);
    g_textures[ASSET_DRONE] = sp_make_texture(sp_fx_drone, 192, 24);
    g_textures[ASSET_SHOCKWAVE] = sp_make_texture(sp_fx_wave_48, 384, 48);
    g_textures[ASSET_WAVE_64] = sp_make_texture(sp_fx_wave_64, 512, 64);
    g_textures[ASSET_WAVE_80] = sp_make_texture(sp_fx_wave_80, 640, 80);
    g_textures[ASSET_WAVE_96] = sp_make_texture(sp_fx_wave_96, 768, 96);
    g_textures[ASSET_WAVE_112] = sp_make_texture(sp_fx_wave_112, 896, 112);
    {   /* Nearest-neighbor enlarge each existing hand-authored wave frame.
         * Keeping the 112px source sheet avoids embedding a 1.6MB C header. */
        uint32_t frame, px, py;
        for (frame = 0; frame < 8u; ++frame) {
            for (py = 0; py < SP_BURST_DIAMETER; ++py) {
                for (px = 0; px < SP_BURST_DIAMETER; ++px) {
                    int sx = (int)(frame * 112u + (px * 112u) / SP_BURST_DIAMETER);
                    int sy = (int)((py * 112u) / SP_BURST_DIAMETER);
                    uint16_t pixel = sp_read_pixel(sp_fx_wave_112, 896, sx, sy);
                    sp_write_pixel(g_burst_sheet, 8u * SP_BURST_DIAMETER,
                                   (int)(frame * SP_BURST_DIAMETER + px), (int)py, pixel);
                }
            }
        }
    }
    g_textures[ASSET_BURST_WAVE] = sp_make_texture(g_burst_sheet,
                                      8u * SP_BURST_DIAMETER, SP_BURST_DIAMETER);
    g_textures[ASSET_BOLT_IMPACT] = sp_make_texture(sp_fx_bolt_impact, 144, 24);
    g_textures[ASSET_DRONE_IMPACT] = sp_make_texture(sp_fx_drone_impact, 144, 24);
    g_textures[ASSET_XP] = sp_make_texture(g_xp, 8, 8);
    g_textures[ASSET_EXPLOSION] = sp_make_texture(sp_fx_explosion, 192, 32);
    g_textures[ASSET_SHIELD] = sp_make_texture(g_shield, 24, 24);
    g_textures[ASSET_ARMORED_SHIELD_FX] = sp_make_texture(sp_fx_armored_shield, 192, 32);
    g_textures[ASSET_UI_COMPONENTS] = sp_make_texture(sp_ui_components,
        SP_UI_COMPONENTS_WIDTH, SP_UI_COMPONENTS_HEIGHT);
    g_textures[ASSET_UPGRADE_ICONS] = sp_make_texture(sp_ui_upgrade_icons,
        SP_UI_UPGRADE_ICONS_WIDTH, SP_UI_UPGRADE_ICONS_HEIGHT);
}

static sp_input_bits sp_sample_held(void)
{
    sp_input_bits bits = 0;
    if ((GetAsyncKeyState('W') & 0x8000) || (GetAsyncKeyState(VK_UP) & 0x8000)) bits |= SP_INPUT_MOVE_UP;
    if ((GetAsyncKeyState('S') & 0x8000) || (GetAsyncKeyState(VK_DOWN) & 0x8000)) bits |= SP_INPUT_MOVE_DOWN;
    if ((GetAsyncKeyState('A') & 0x8000) || (GetAsyncKeyState(VK_LEFT) & 0x8000)) bits |= SP_INPUT_MOVE_LEFT;
    if ((GetAsyncKeyState('D') & 0x8000) || (GetAsyncKeyState(VK_RIGHT) & 0x8000)) bits |= SP_INPUT_MOVE_RIGHT;
    if (GetAsyncKeyState(VK_RETURN) & 0x8000) bits |= SP_INPUT_CONFIRM;
    if (GetAsyncKeyState('P') & 0x8000) bits |= SP_INPUT_PAUSE;
    if (GetAsyncKeyState(VK_ESCAPE) & 0x8000) bits |= SP_INPUT_CANCEL;
    if (GetAsyncKeyState('R') & 0x8000) bits |= SP_INPUT_RESTART;
    if (GetAsyncKeyState(VK_SPACE) & 0x8000) bits |= SP_INPUT_BURST;
    if (GetAsyncKeyState(VK_SHIFT) & 0x8000) bits |= SP_INPUT_FOCUS;
    return bits;
}

static sp_input_bits sp_key_to_input(WPARAM key)
{
    switch (key) {
        case 'W': case VK_UP: return SP_INPUT_MOVE_UP;
        case 'S': case VK_DOWN: return SP_INPUT_MOVE_DOWN;
        case 'A': case VK_LEFT: return SP_INPUT_MOVE_LEFT;
        case 'D': case VK_RIGHT: return SP_INPUT_MOVE_RIGHT;
        case VK_RETURN: return SP_INPUT_CONFIRM;
        case 'P': return SP_INPUT_PAUSE;
        case VK_ESCAPE: return SP_INPUT_CANCEL;
        case 'R': return SP_INPUT_RESTART;
        case VK_SPACE: return SP_INPUT_BURST;
        default: return 0;
    }
}

static LRESULT CALLBACK sp_window_proc(HWND window, UINT message,
                                       WPARAM wparam, LPARAM lparam)
{
    /* Consume console shortcut before regular gameplay key dispatch.
     * Tab is keyboard-layout independent; F1 remains available for desktop
     * keyboards and Ctrl+Shift+C is a second laptop-friendly shortcut.
     * Ignore auto-repeat so holding a key never flickers the console. */
    if (message == WM_KEYDOWN || message == WM_SYSKEYDOWN) {
        int ctrl = (GetKeyState(VK_CONTROL) & 0x8000) != 0;
        int shift = (GetKeyState(VK_SHIFT) & 0x8000) != 0;
        if (sp_console_hotkey_match((unsigned int)wparam, ctrl, shift)) {
            if ((lparam & (LPARAM)(UINT32_C(1) << 30)) == 0) {
                g_console_open = !g_console_open;
                g_pending_pressed = 0;
                g_pending_released = 0;
                g_console_input_length = 0;
                g_console_input[0] = '\0';
                g_console_history_cursor = g_console_history_count;
                InvalidateRect(window, NULL, FALSE);
            }
            return 0;
        }
    }
    if (g_console_open) {
        if (message == WM_KEYDOWN) {
            if (wparam == VK_ESCAPE) {
                g_console_open = 0;
                g_pending_pressed = 0;
                g_pending_released = 0;
            } else if (wparam == VK_RETURN &&
                       (lparam & (LPARAM)(UINT32_C(1) << 30)) == 0) {
                memcpy(g_console_pending, g_console_input, g_console_input_length + 1);
                sp_console_history_save(g_console_pending);
                g_console_execute_pending = 1;
                g_console_input_length = 0;
                g_console_input[0] = '\0';
            } else if ((wparam == VK_UP || wparam == VK_DOWN) &&
                       (lparam & (LPARAM)(UINT32_C(1) << 30)) == 0) {
                sp_console_history_move(wparam == VK_UP ? -1 : 1);
            }
            return 0; /* Consume gameplay keys while entering console text. */
        }
        if (message == WM_CHAR) {
            if (wparam == VK_BACK) {
                if (g_console_input_length != 0)
                    g_console_input[--g_console_input_length] = '\0';
            } else if (wparam >= 32 && wparam <= 126 &&
                       g_console_input_length + 1 < sizeof(g_console_input)) {
                g_console_input[g_console_input_length++] = (char)wparam;
                g_console_input[g_console_input_length] = '\0';
            }
            return 0;
        }
        if (message == WM_KEYUP || message == WM_SYSKEYUP) return 0;
    }
    if (message == WM_KEYDOWN || message == WM_SYSKEYDOWN) {
        sp_input_bits bit = sp_key_to_input(wparam);
        if (bit != 0 && (lparam & (LPARAM)(UINT32_C(1) << 30)) == 0)
            g_pending_pressed |= bit;
    }
    if (message == WM_KEYUP || message == WM_SYSKEYUP)
        g_pending_released |= sp_key_to_input(wparam);
    if (message == WM_CLOSE) {
        g_running = 0;
        DestroyWindow(window);
        return 0;
    }
    if (message == WM_DESTROY) {
        g_running = 0;
        PostQuitMessage(0);
        return 0;
    }
    if (message == WM_ERASEBKGND) return 1;
    if (message == WM_PAINT) {
        PAINTSTRUCT paint;
        RECT client;
        HDC dc = BeginPaint(window, &paint);
        sp_dib_info info;
        int front = (int)InterlockedCompareExchange(&g_front_index, 0, 0);
        memset(&info, 0, sizeof(info));
        info.header.biSize = sizeof(BITMAPINFOHEADER);
        info.header.biWidth = SP_SCREEN_W;
        info.header.biHeight = -SP_SCREEN_H;
        info.header.biPlanes = 1;
        info.header.biBitCount = 16;
        info.header.biCompression = BI_BITFIELDS;
        info.masks[0] = 0xf800;
        info.masks[1] = 0x07e0;
        info.masks[2] = 0x001f;
        GetClientRect(window, &client);
        SetStretchBltMode(dc, COLORONCOLOR);
        StretchDIBits(dc, 0, 0, client.right, client.bottom,
                      0, 0, SP_SCREEN_W, SP_SCREEN_H,
                      g_framebuffers[front], (const BITMAPINFO *)&info,
                      DIB_RGB_COLORS, SRCCOPY);
        sp_console_draw(dc, &client);
        EndPaint(window, &paint);
        return 0;
    }
    return DefWindowProcA(window, message, wparam, lparam);
}

static sp_view_config sp_view_defaults(void)
{
    sp_view_config config;
    memset(&config, 0, sizeof(config));
    config.framebuffer_width = SP_SCREEN_W;
    config.framebuffer_height = SP_SCREEN_H;
    config.world_width = SP_SCREEN_W;
    config.world_height = SP_WORLD_H;
    config.hud_height = SP_HUD_H;
    config.background_margin = SP_BG_PAD;
    config.assets.background_asset = ASSET_BACKGROUND;
    config.assets.floor_tile_asset = ASSET_INFINITE_FLOOR;
    config.assets.scenery_asset = ASSET_INFINITE_PREFABS;
    config.map_seed = UINT32_C(0x6ab93821);
    config.infinite_map = 1u;
    config.assets.title_background_asset = ASSET_TITLE_BACKGROUND;
    config.assets.title_ambient_fx_asset = ASSET_TITLE_AMBIENT_FX;
    config.assets.player_asset = ASSET_PLAYER;
    config.assets.player_dash_fx_asset = ASSET_PLAYER_DASH_FX;
    config.assets.boss_asset = ASSET_BOSS;
    config.assets.boss_cinematic_asset = ASSET_BOSS_CINEMATICS;
    config.assets.boss_laser_fx_asset = ASSET_BOSS_LASER_FX;
    config.player_death_intro = 1u;
    config.assets.chaser_asset = ASSET_CHASER;
    config.assets.sprinter_asset = ASSET_SPRINTER;
    config.assets.sprinter_warning_fx_asset = ASSET_SPRINTER_WARNING_FX;
    config.assets.armored_asset = ASSET_ARMORED;
    config.assets.armored_laser_asset = ASSET_ARMORED_LASER;
    config.assets.armored_warning_asset = ASSET_ARMORED_WARNING;
    config.assets.armored_shield_fx_asset = ASSET_ARMORED_SHIELD_FX;
    config.assets.stealth_walk_asset = ASSET_STEALTH_WALK;
    config.assets.stealth_states_asset = ASSET_STEALTH_STATES;
    config.assets.stealth_cloak_in_asset = ASSET_STEALTH_CLOAK_IN;
    config.assets.stealth_cloak_out_asset = ASSET_STEALTH_CLOAK_OUT;
    config.assets.bolt_asset = ASSET_BOLT;
    config.assets.bolt_pierce_asset = ASSET_BOLT_PIERCE;
    config.assets.bolt_blast_asset = ASSET_BOLT_BLAST;
    config.assets.blast_explosion_asset = ASSET_BLAST_EXPLOSION;
    config.assets.plasma_field_asset = ASSET_PLASMA_FIELD;
    config.assets.drone_asset = ASSET_DRONE;
    config.assets.shockwave_asset = ASSET_SHOCKWAVE;
    config.assets.shockwave_64_asset = ASSET_WAVE_64;
    config.assets.shockwave_80_asset = ASSET_WAVE_80;
    config.assets.shockwave_96_asset = ASSET_WAVE_96;
    config.assets.shockwave_112_asset = ASSET_WAVE_112;
    config.assets.burst_wave_asset = ASSET_BURST_WAVE;
    config.assets.bolt_impact_asset = ASSET_BOLT_IMPACT;
    config.assets.drone_impact_asset = ASSET_DRONE_IMPACT;
    config.assets.xp_orb_asset = ASSET_XP;
    config.assets.explosion_asset = ASSET_EXPLOSION;
    config.assets.shield_asset = ASSET_SHIELD;
    config.assets.boss_bullet_asset = ASSET_BOSS_BULLETS;
    config.assets.ui_components_asset = ASSET_UI_COMPONENTS;
    config.assets.upgrade_icon_asset = ASSET_UPGRADE_ICONS;
    config.assets.color_key = SP_COLOR_KEY;
    return config;
}

int WINAPI WinMain(HINSTANCE instance, HINSTANCE previous, LPSTR command_line, int show)
{
    WNDCLASSA window_class;
    HWND window;
    RECT desired = {0, 0, 960, 720};
    LARGE_INTEGER frequency, previous_time;
    double accumulator = 0.0;
    sp_game_config game_config;
    sp_game *game = NULL;
    sp_game_snapshot snapshot;
    sp_hitstop_state hitstop = {0};
    uint32_t last_kill_events = 0;
    unsigned kill_kick_frames = 0;
    sp_view_config view_config = sp_view_defaults();
    sp_camera camera;
    int64_t prev_map_origin_x = 0, prev_map_origin_y = 0;
    sp_game_phase previous_phase = SP_GAME_PHASE_TITLE;
    sp_asset_registry assets = {g_textures, SP_ASSET_COUNT};
    sp_render_list command_list;
    sp_input_bits previous_held = 0, pending_pressed = 0, pending_released = 0;
    uint64_t rendered_frames = 0;
    uint64_t last_title_tick = 0;
    int back_index = 1;
    (void)previous;
    (void)command_line;

    memset(&window_class, 0, sizeof(window_class));
    window_class.style = CS_OWNDC;
    window_class.lpfnWndProc = sp_window_proc;
    window_class.hInstance = instance;
    window_class.hCursor = LoadCursor(NULL, IDC_ARROW);
    window_class.lpszClassName = "StarportCleanupWindow";
    if (!RegisterClassA(&window_class)) return 1;
    AdjustWindowRect(&desired, WS_OVERLAPPEDWINDOW, FALSE);
    window = CreateWindowExA(0, window_class.lpszClassName, "Starport Cleanup",
        WS_OVERLAPPEDWINDOW | WS_VISIBLE, CW_USEDEFAULT, CW_USEDEFAULT,
        desired.right - desired.left, desired.bottom - desired.top,
        NULL, NULL, instance, NULL);
    if (window == NULL) return 2;
    ShowWindow(window, show);

    sp_build_assets();
    sp_game_config_default(&game_config);
    game_config.world_width = (uint16_t)SP_GAME_WORLD_WIDTH;
    game_config.world_height = (uint16_t)SP_GAME_WORLD_HEIGHT;
    game_config.infinite_map = 1u;
    if (sp_game_storage_size() > sizeof(g_game_storage.bytes) ||
        sp_game_init(g_game_storage.bytes, sizeof(g_game_storage.bytes),
                     &game_config, &game) != SP_GAME_OK ||
        sp_render_list_init(&command_list, g_commands, SP_COMMAND_CAPACITY) != SP_RENDER_OK) {
        MessageBoxA(window, "Game initialization failed", "Starport Cleanup", MB_ICONERROR);
        return 3;
    }
    /* TITLE phase has no player entity yet; initialize to world center. */
    sp_camera_init(&camera, game_config.world_width, game_config.world_height,
                   SP_SCREEN_W, SP_WORLD_H,
                   (sp_fixed)((int32_t)game_config.world_width / 2 * SP_GAME_FIXED_ONE),
                   (sp_fixed)((int32_t)game_config.world_height / 2 * SP_GAME_FIXED_ONE));
    if (game_config.infinite_map) sp_camera_enable_unbounded(&camera);
    QueryPerformanceFrequency(&frequency);
    QueryPerformanceCounter(&previous_time);

    while (g_running) {
        MSG message;
        LARGE_INTEGER now;
        sp_input_bits held;
        double elapsed;
        unsigned catchup = 0;
        while (PeekMessageA(&message, NULL, 0, 0, PM_REMOVE)) {
            if (message.message == WM_QUIT) g_running = 0;
            TranslateMessage(&message);
            DispatchMessageA(&message);
        }
        if (g_console_execute_pending) {
            (void)sp_demo_console_execute(game, g_console_pending,
                                          g_console_feedback,
                                          sizeof(g_console_feedback));
            g_console_execute_pending = 0;
            g_console_pending[0] = '\0';
        }
        held = g_console_open ? 0 : sp_sample_held();
        if (g_console_open) {
            pending_pressed = 0;
            pending_released = 0;
            g_pending_pressed = 0;
            g_pending_released = 0;
        } else {
            pending_pressed |= held & ~previous_held;
            pending_released |= previous_held & ~held;
            pending_pressed |= g_pending_pressed;
            pending_released |= g_pending_released;
            g_pending_pressed = 0;
            g_pending_released = 0;
        }
        previous_held = held;
        QueryPerformanceCounter(&now);
        elapsed = (double)(now.QuadPart - previous_time.QuadPart) / (double)frequency.QuadPart;
        previous_time = now;
        if (elapsed > 0.25) elapsed = 0.25;
        /* Freeze simulation while the user types; don't accumulate missed ticks. */
        if (g_console_open) accumulator = 0.0;
        else accumulator += elapsed;
        while (accumulator >= 1.0 / SP_GAME_TICK_HZ && catchup < 8) {
            sp_input input;
            if (sp_hitstop_consume_tick(&hitstop)) {
                /* Freeze only the simulation. Keep pumping input and drawing
                 * the existing frame so there are no white borders or camera jitter. */
                accumulator -= 1.0 / SP_GAME_TICK_HZ;
                ++catchup;
                continue;
            }
            input.held = held;
            input.pressed = pending_pressed;
            input.released = pending_released;
            if (sp_game_update(game, &input) != SP_GAME_OK) {
                MessageBoxA(window, "Game update failed", "Starport Cleanup", MB_ICONERROR);
                g_running = 0;
                break;
            }
            if (sp_game_get_phase(game) == SP_GAME_PHASE_TITLE ||
                sp_game_get_phase(game) == SP_GAME_PHASE_SETTLEMENT) {
                /* Both title and the post-death pose use a cosmetic 60Hz clock.
                 * Freeze it while the console is open, as with gameplay time. */
                ++view_config.title_animation_tick;
            } else {
                view_config.title_animation_tick = 0u;
            }
            {
                sp_game_phase phase = sp_game_get_phase(game);
                sp_fixed px, py;
                int64_t ox = 0, oy = 0;
                (void)sp_game_get_world_origin(game, &ox, &oy);
                if (sp_game_get_player_position(game, &px, &py) == SP_GAME_OK) {
                    if ((previous_phase == SP_GAME_PHASE_TITLE ||
                         previous_phase == SP_GAME_PHASE_SETTLEMENT) &&
                        phase == SP_GAME_PHASE_RUNNING) {
                        sp_camera_init(&camera, game_config.world_width, game_config.world_height,
                                       SP_SCREEN_W, SP_WORLD_H, px, py);
                        if (game_config.infinite_map) sp_camera_enable_unbounded(&camera);
                    } else if (phase == SP_GAME_PHASE_RUNNING) {
                        if (game_config.infinite_map) {
                            sp_camera_translate(&camera,
                                (int32_t)(prev_map_origin_x - ox),
                                (int32_t)(prev_map_origin_y - oy));
                        }
                        sp_camera_step(&camera, px, py);
                    }
                }
                prev_map_origin_x = ox;
                prev_map_origin_y = oy;
                previous_phase = phase;
            }
            pending_pressed = 0;
            pending_released = 0;
            accumulator -= 1.0 / SP_GAME_TICK_HZ;
            ++catchup;
        }
        if (!g_running) break;
        if (sp_game_get_snapshot(game, &snapshot) != SP_GAME_OK) {
            MessageBoxA(window, "Snapshot failed", "Starport Cleanup", MB_ICONERROR);
            break;
        }
        sp_hitstop_observe(&hitstop, &snapshot);
        /* Tiny whole-world camera kick on enemy kills (NOT on casting a burst).
         * The background has extra 4px artwork at every edge, and the HUD
         * stays fixed, so there are no empty white borders. */
        if (snapshot.phase != SP_GAME_PHASE_RUNNING) {
            kill_kick_frames = 0;
        } else if (snapshot.enemy_kill_events != last_kill_events) {
            if (snapshot.enemy_kill_events > last_kill_events) kill_kick_frames = 6;
        }
        last_kill_events = snapshot.enemy_kill_events;
        /* Always use the normal player-follow camera, including boss fights.
         * The boss pursues in world space; player can traverse all 1024x768. */
        sp_camera_offset(&camera, &view_config.camera_x, &view_config.camera_y);
        (void)sp_game_get_world_origin(game, &view_config.map_origin_x,
                                      &view_config.map_origin_y);
        view_config.world_shake_x = 0;
        view_config.world_shake_y = 0;
        if (kill_kick_frames > 0 && snapshot.phase == SP_GAME_PHASE_RUNNING) {
            static const int8_t kick_x[6] = {2,-2,1,-1,1,0};
            static const int8_t kick_y[6] = {-1,1,-1,1,0,0};
            unsigned phase = 6u - kill_kick_frames;
            view_config.world_shake_x = kick_x[phase];
            view_config.world_shake_y = kick_y[phase];
            --kill_kick_frames;
        }
        if (sp_game_view_build(game, &snapshot, &view_config, &command_list) != SP_VIEW_OK) {
            MessageBoxA(window, "View command generation failed", "Starport Cleanup", MB_ICONERROR);
            break;
        }
        {
            sp_surface target = {g_framebuffers[back_index], SP_SCREEN_W, SP_SCREEN_H,
                                 SP_SCREEN_W * 2u, sizeof(g_framebuffers[back_index])};
            if (sp_sw_execute(&target, &assets, &command_list) != SP_RENDER_OK) {
                MessageBoxA(window, "Software rendering failed", "Starport Cleanup", MB_ICONERROR);
                break;
            }
        }
        g_demo_active = snapshot.demo_active;
        g_demo_target = snapshot.demo_target;
        g_visible_enemies = snapshot.active_enemies;
        g_render_commands = (unsigned)command_list.count;
        if (elapsed > 0.0001) {
            double instantaneous = 1.0 / elapsed;
            g_fps_value = g_fps_value <= 0.0 ? instantaneous :
                g_fps_value * 0.93 + instantaneous * 0.07;
            g_frame_ms = g_fps_value > 0.0 ? 1000.0 / g_fps_value : 0.0;
        }
        InterlockedExchange(&g_front_index, back_index);
        back_index ^= 1;
        ++rendered_frames;
        InvalidateRect(window, NULL, FALSE);
        if (snapshot.tick - last_title_tick >= SP_GAME_TICK_HZ || snapshot.tick < last_title_tick) {
            char title[180];
            _snprintf_s(title, sizeof(title), _TRUNCATE,
                "Starport Cleanup | enemies %u entities %u projectiles %u | tick %" PRIu64 " | Tab console | WASD SPACE Enter",
                snapshot.active_enemies, snapshot.active_entities,
                snapshot.active_projectiles, snapshot.tick);
            SetWindowTextA(window, title);
            last_title_tick = snapshot.tick;
        }
        (void)rendered_frames;
        Sleep(1);
    }
    return 0;
}
