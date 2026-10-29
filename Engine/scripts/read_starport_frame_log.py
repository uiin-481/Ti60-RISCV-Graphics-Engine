"""读出 Starport 板端帧记录环形缓冲，统计平均帧率、1% 最低帧率与各阶段耗时。

固件每呈现一帧写一条 32 字节记录（见 starport_board.h 的 STARPORT_FRAME_LOG_*），
本脚本只在读取时暂停一次 CPU，读取前的记录不受 JTAG 停顿影响。
"""
import argparse
import json
from pathlib import Path
import struct

from probe_starport_board import paused_command

LOG_ADDRESS = 0x07800000
LOG_ENTRIES = 4096
FIELDS = ('presented', 'logic_ticks', 'logic_steps', 'view_ticks', 'draw_ticks', 'commands', 'enemies', 'tick')


def read_log(output):
    raw = output.with_suffix('.bin')
    text = paused_command(f'''
        set status [read_memory 0xa00000 32 40]
        echo "STATUS $status"
        dump_image {{{raw.as_posix()}}} {LOG_ADDRESS:#x} {LOG_ENTRIES * 32}
        ''')
    output.with_suffix('.log').write_text(text, encoding='utf-8')
    line = next(l for l in text.splitlines() if l.startswith('STATUS '))
    status = [int(x, 0) for x in line.split()[1:]]
    if status[0] != 0x53505431: raise RuntimeError('Not the Starport runtime')
    return status, raw.read_bytes()


def summarize(status, data, min_enemies=0, since=0):
    """since：只统计累计序号大于它的帧（序号从 1 起，即 status[34] 的取值）。"""
    count, pixel_hz, hz = status[34], status[36], status[37]
    if count < 2 or not pixel_hz or not hz: raise RuntimeError('Frame log is empty or firmware too old')
    n = min(count, LOG_ENTRIES)
    first = count % LOG_ENTRIES if count >= LOG_ENTRIES else 0
    rows = [dict(zip(FIELDS, struct.unpack_from('<8I', data, ((first + i) % LOG_ENTRIES) * 32))) for i in range(n)]
    for row in rows:  # logic_steps 高 16 位为贴图命令数（2026-10-29 起的固件，旧固件为 0）
        row['sprites'] = row['logic_steps'] >> 16; row['logic_steps'] &= 0xffff
    frames = []
    for index, (previous, row) in enumerate(zip(rows, rows[1:]), count - n + 2):
        if index <= since or row['enemies'] < min_enemies: continue
        frames.append(dict(row, interval=(row['presented'] - previous['presented']) & 0xffffffff))
    if not frames: raise RuntimeError('No frames match the enemy filter')
    intervals = sorted(f['interval'] for f in frames)
    worst = intervals[-max(1, len(intervals) // 100):]
    ms = lambda ticks, clock: round(1000 * ticks / clock, 3)
    mean = lambda key: sum(f[key] for f in frames) / len(frames)
    steps, dropped = status[32], status[33]
    return dict(
        frames=len(frames), logged_total=count,
        average_fps=round(len(frames) * pixel_hz / sum(intervals), 2),
        one_percent_low_fps=round(len(worst) * pixel_hz / sum(worst), 2),
        p99_frame_ms=ms(intervals[min(len(intervals) - 1, len(intervals) * 99 // 100)], pixel_hz),
        logic_steps_per_frame=round(mean('logic_steps'), 3),
        logic_ms=ms(mean('logic_ticks'), hz), view_ms=ms(mean('view_ticks'), hz), draw_ms=ms(mean('draw_ticks'), hz),
        commands=round(mean('commands'), 1), enemies=round(mean('enemies'), 1), sprites=round(mean('sprites'), 1),
        # 窗口内实际跑的逻辑步 / 墙钟时间应跑的步数（60 Hz）；累计值另见 status[32..33]。
        window_game_speed_percent=round(100 * sum(f['logic_steps'] for f in frames) * pixel_hz / (60 * sum(intervals)), 2),
        game_speed_percent=round(100 * steps / (steps + dropped), 2) if steps + dropped else None)


if __name__ == '__main__':
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('--output', type=Path, required=True, help='结果前缀，生成 .bin/.log/.json')
    p.add_argument('--min-enemies', type=int, default=0, help='只统计敌人数不少于此值的帧')
    args = p.parse_args()
    output = args.output.resolve(); output.parent.mkdir(parents=True, exist_ok=True)
    status, data = read_log(output)
    summary = summarize(status, data, args.min_enemies)
    output.with_suffix('.json').write_text(json.dumps(summary, indent=2) + '\n', encoding='utf-8')
    print(json.dumps(summary, indent=2))
