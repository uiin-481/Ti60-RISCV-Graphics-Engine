"""Build the one RGB565 asset pack consumed by both the PC and Ti60 game.

Only pixel transport is compressed. Decoding reproduces every RGB565 word.
All GPU rows are 16-byte aligned and texture bases are 128-byte aligned.
"""
from __future__ import annotations
import argparse
import hashlib
import json
import re
import struct
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
ASSETS = [
    ('background', None, 16, 16),
    ('player', 'sp_player_anim_rgb565', 192, 768),
    ('chaser', 'sp_enemy_chaser', 256, 32),
    ('sprinter', 'sp_enemy_sprinter', 256, 32),
    ('sprinter_warning', 'sp_fx_sprinter_warning', 192, 32),
    ('armored', 'sp_armored_idle', 384, 384),
    ('armored_laser', 'sp_armored_laser', 288, 384),
    ('bolt', 'sp_gushu_bolt', 144, 192),
    ('drone', 'sp_fx_drone', 192, 48),
    ('shockwave', 'sp_fx_wave_48', 384, 48),
    ('xp', None, 8, 8),
    ('explosion', 'sp_fx_explosion', 192, 32),
    ('shield', None, 24, 24),
    ('wave64', 'sp_fx_wave_64', 512, 64),
    ('wave80', 'sp_fx_wave_80', 640, 80),
    ('wave96', 'sp_fx_wave_96', 768, 96),
    ('wave112', 'sp_fx_wave_112', 896, 112),
    ('bolt_impact', 'sp_fx_bolt_impact', 144, 24),
    ('drone_impact', 'sp_fx_drone_impact', 144, 24),
    ('burst', None, 2560, 320),
    ('pierce', 'sp_gushu_bolt_pierce', 216, 288),
    ('blast', 'sp_gushu_bolt_blast', 216, 288),
    ('stealth_walk', 'sp_stealth_walk', 320, 40),
    ('stealth_states', 'sp_stealth_states', 320, 120),
    ('stealth_in', 'sp_stealth_cloak_in', 576, 48),
    ('stealth_out', 'sp_stealth_cloak_out', 576, 48),
    ('armored_warning', 'sp_armored_warning', 288, 384),
    ('armored_shield', 'sp_fx_armored_shield', 192, 32),
    ('title', 'sp_gushu_title', 960, 540),
    ('ui', 'sp_ui_components', 192, 96),
    ('blast_explosion', 'sp_fx_blast_explosion', 576, 96),
    ('plasma', 'sp_fx_plasma_field', 384, 64),
    ('boss', 'sp_huishi_r4_body', 512, 99),
    ('boss_bullets', 'sp_gushu_bullets', 48, 2352),
    ('boss_laser', 'sp_boss_laser_fx', 256, 288),
    ('dash', 'sp_player_dash_fx', 384, 256),
    ('font', None, 0, 0),
    ('floor', 'sp_infinite_floor', 512, 512),
    ('prefabs', 'sp_infinite_prefabs', 960, 160),
    ('r4_mist', 'sp_huishi_r4_mist', 1024, 117),
    ('r4_arcs', 'sp_huishi_r4_arcs', 1024, 502),
    ('r4_glow', 'sp_huishi_r4_glow', 512, 48),
    ('labels', 'sp_gushu_labels', 1024, 288),
    ('gushu_hud', 'sp_gushu_hud', 960, 64),
    ('talismans', 'sp_gushu_talismans', 544, 48),
    ('relic_upgrades', 'sp_gushu_upgrades', 512, 624),
    ('feather', 'sp_gushu_divine_feather', 144, 192),
    ('boss_ui', 'sp_gushu_boss_ui', 224, 96),
    ('session_panel', 'sp_gushu_session_panel', 384, 320),
    ('session_dim', 'sp_gushu_session_dim', 64, 64),
    ('map_totems', 'sp_infinite_totems', 960, 160),
    ('map_shadows', 'sp_infinite_scenery_shadows', 224, 128),
]

# 旧背景占位色，仅在关闭无限地图时可见。
BACKGROUND_PLACEHOLDER = 0x18c3

def fnv(data):
    h = 2166136261
    for b in data:
        h = ((h ^ b) * 16777619) & 0xffffffff
    return h

def encode(data):
    words = struct.unpack(f"<{len(data)//2}H", data)
    result = bytearray()
    i = 0
    while i < len(words):
        end = i + 1
        while end < min(len(words), i + 32768) and words[end] == words[i]:
            end += 1
        if end - i >= 3:
            result += struct.pack("<HH", 0x8000 | (end-i-1), words[i])
        else:
            end = i
            while end < min(len(words), i + 32768):
                if end + 2 < len(words) and words[end] == words[end+1] == words[end+2]:
                    break
                end += 1
            result += struct.pack("<H", end-i-1)
            result += struct.pack(f"<{end-i}H", *words[i:end])
        i = end
    return bytes(result)

def decode(data):
    result = bytearray()
    i = 0
    while i < len(data):
        token, = struct.unpack_from("<H", data, i)
        i += 2
        size = ((token & 0x7fff) + 1) * 2
        if token & 0x8000:
            result += data[i:i+2] * (size//2)
            i += 2
        else:
            result += data[i:i+size]
            i += size
    assert i == len(data)
    return bytes(result)

def read_sources():
    arrays, inputs = {}, {}
    required = {symbol for _, symbol, _, _ in ASSETS if symbol}
    pattern = r"static\s+const\s+uint8_t\s+(\w+)\s*\[[^]]+\]\s*=\s*\{(.*?)\};"
    for path in sorted((ROOT / "platform/pc").glob("*.h")):
        source = path.read_text(encoding="utf-8-sig")
        used = False
        for name, body in re.findall(pattern, source, re.S):
            if name in required:
                arrays[name] = bytes(int(x, 16) for x in re.findall(r"0x([0-9a-fA-F]{2})\b", body))
                used = True
        if used:
            inputs[path.relative_to(ROOT).as_posix()] = hashlib.sha256(path.read_bytes()).hexdigest()
    assert required <= arrays.keys(), required - arrays.keys()
    return arrays, inputs

def pixel(data, index):
    return data[index*2:index*2+2]

def pixel_font():
    # All text shares the original glyphs and exact RGB565 colors/scales.
    source = (ROOT / "include/sp/pixel_font.h").read_text(encoding="utf-8")
    tables = {}
    for name, count in (("digits", 10), ("letters", 26)):
        match = re.search(r"static const uint8_t " + name + r"\[" + str(count) + r"\]\[5\] = \{(.*?)\};", source, re.S)
        if not match:
            raise ValueError("Missing pixel font table: " + name)
        data = bytes(int(value, 16) for value in re.findall(r"0x([0-9a-fA-F]{2})", match[1]))
        if len(data) != count * 5:
            raise ValueError("Invalid pixel font table: " + name)
        tables[name] = [data[i:i+5] for i in range(0, len(data), 5)]
    glyphs = tables["digits"] + tables["letters"] + [
        bytes(5), bytes([0,0,0x40,0,0]), bytes([8]*5), bytes([0x60,0x18,6,1,0]),
        bytes([8,8,0x3e,8,8]), bytes([0x63,0x13,8,0x64,0x63]), bytes([0,0,0x36,0,0])]
    alphabet = re.search(r'#define SP_FONT_ALPHABET "([^"]+)"', source)[1]
    colors = [int(value, 16) for value in re.findall(r'0x([0-9a-fA-F]{4})',
              re.search(r'#define SP_FONT_COLORS \{(.*?)\}', source, re.S)[1])]
    max_scale = int(re.search(r'#define SP_FONT_MAX_SCALE (\d+)u', source)[1])
    debug_height = int(re.search(r'#define SP_FONT_DEBUG_HEIGHT (\d+)u', source)[1])
    color_height = int(re.search(r'#define SP_FONT_COLOR_HEIGHT (\d+)u', source)[1])
    assert len(glyphs) == len(alphabet) and debug_height == 32
    assert color_height == 7 * sum(range(1, max_scale + 1))
    width, height = len(glyphs) * 5 * max_scale, debug_height + len(colors) * color_height
    pixels = [0xf81f] * (width * height)
    for color_row, color in enumerate((0xffff, 0x07ff, 0x07e0, 0xf800)):
        for y in range(8):
            for index, glyph in enumerate(glyphs[:40]):
                for x in range(6):
                    pixels[(color_row * 8 + y) * width + index * 6 + x] = (
                        color if y < 7 and x < 5 and glyph[x] & (1 << y) else 0x0841)
    for color_row, color in enumerate(colors):
        top = debug_height + color_row * color_height
        for scale in range(1, max_scale + 1):
            for index, glyph in enumerate(glyphs):
                for y in range(7 * scale):
                    for x in range(5 * scale):
                        if glyph[x // scale] & (1 << (y // scale)):
                            pixels[(top + y) * width + index * 5 * scale + x] = color
            top += 7 * scale
    return struct.pack(f"<{len(pixels)}H", *pixels), width, height

def build(output):
    arrays, inputs = read_sources()
    font_source = ROOT / "include/sp/pixel_font.h"
    inputs[str(font_source.relative_to(ROOT))] = hashlib.sha256(font_source.read_bytes()).hexdigest()
    payload = bytearray()
    records, metadata = [], []
    raw_end = 0
    for index, (name, symbol, width, height) in enumerate(ASSETS):
        if symbol:
            raw = arrays[symbol]
            assert len(raw) == width*height*2, (name, len(raw), width*height*2)
        if name == "font":
            raw, width, height = pixel_font()
        elif name == "background":
            raw = struct.pack("<H", BACKGROUND_PLACEHOLDER) * (width * height)
        elif name == "xp":
            raw = b"".join(struct.pack("<H", 0x07ff if (x-4)**2+(y-4)**2 <= 9 else 0xf81f)
                           for y in range(8) for x in range(8))
        elif name == "shield":
            raw = b"".join(struct.pack("<H", 0x07ff if 90 <= (x-12)**2+(y-12)**2 <= 132 else 0xf81f)
                           for y in range(24) for x in range(24))
        elif name == "burst":
            source = arrays["sp_fx_wave_112"]
            raw = b"".join(pixel(source, (y*112//320)*896+(x//320)*112+(x%320)*112//320)
                           for y in range(320) for x in range(2560))
        pitch = (width*2+15) & ~15
        raw = b"".join(raw[y*width*2:(y+1)*width*2] + bytes(pitch-width*2) for y in range(height))
        compressed = encode(raw)
        assert decode(compressed) == raw, name
        raw_end = (raw_end+127) & ~127
        packed_offset = 32 + len(ASSETS)*32 + len(payload)
        records.append(struct.pack("<8I", width, height, pitch, raw_end,
                                   packed_offset, len(compressed), fnv(raw), 0))
        metadata.append(dict(id=index, name=name, width=width, height=height,
                             offset=raw_end, pitch=pitch, raw_bytes=len(raw),
                             packed_bytes=len(compressed), sha256=hashlib.sha256(raw).hexdigest()))
        raw_end += len(raw)
        payload += compressed
    body = b"".join(records)+payload
    header = struct.pack("<4s7I", b"SPAK", 1, len(ASSETS), len(body)+32, raw_end, fnv(body), 0, 0)
    assert len(header+body) <= 0x400000, "Asset pack exceeds the reserved 4 MiB flash region"
    assert raw_end <= 0x1000000, "Textures exceed the reserved 16 MiB DDR region"
    output.parent.mkdir(parents=True, exist_ok=True)
    output.write_bytes(header+body)
    manifest = dict(format=1, bytes=len(header+body), decoded_bytes=raw_end,
                    sha256=hashlib.sha256(header+body).hexdigest(), inputs=inputs, assets=metadata)
    output.with_suffix(".json").write_text(json.dumps(manifest, indent=2)+"\n", encoding="utf-8")
    print(f"STARPORT_ASSETS_OK textures={len(ASSETS)} packed={len(header+body)} decoded={raw_end}")

if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--output", type=Path, required=True)
    build(parser.parse_args().output)
