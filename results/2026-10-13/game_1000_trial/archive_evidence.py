"""Validate and archive the 1000-bullet board measurement; no hardware writes."""
import csv
import hashlib
import json
from pathlib import Path
import shutil

BASE = Path(__file__).resolve().parent
ROOT = BASE.parents[2]
PREVIOUS = BASE.parent/'game_500_trial'


def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def save(path, value):
    path.write_text(json.dumps(value, ensure_ascii=False, indent=2)+'\n', encoding='utf-8')


result = json.loads((BASE/'measurement/result.json').read_text())
readback = json.loads((PREVIOUS/'readback.json').read_text())
package = ROOT/'build/download/soc_game_live'
manifest = json.loads((package/'manifest.json').read_text())
assert readback['status'] == 'PASS'
assert result['elf_sha256'] == readback['elf_sha256'] == digest(package/'soc_game_live.elf')
assert result['elf_sha256'] == manifest['firmware_source']['elf_sha256']
for name, expected in manifest['firmware_source']['source_sha256'].items():
    assert digest(Path(name)) == expected, name
assert result['density_percent'] == 1000
assert result['god_mode'] == 1 and result['lives'] == 3 and result['hits'] == 0
assert result['paused'] == result['game_status'] == 0
assert result['display_underflows'] == result['display_read_errors'] == 0
assert not result['input_log_full_begin'] and not result['input_log_full_end']
with (BASE/'measurement/frames.csv').open() as source:
    rows = [{k:int(v) for k,v in row.items()} for row in csv.DictReader(source)]
assert len(rows) == result['measured_frames']
assert all(row['kind'] == 0 and row['bullet_density'] == 1000 for row in rows)
assert all(b['serial'] == a['serial']+1 for a,b in zip(rows, rows[1:]))
duration = (rows[-1]['presented_time']-rows[0]['presented_time'])/result['pixel_hz']
assert abs(duration-result['duration_seconds']) < 1e-6
assert abs((len(rows)-1)/duration-result['present_fps']) < 1e-6
assert abs(sum(row['objects'] for row in rows)/len(rows)-result['objects_mean']) < 1e-6
assert 'HALT=0' in (BASE/'final_running.log').read_text()

snapshot = BASE/'verification_source'
snapshot.mkdir(exist_ok=True)
for source in (ROOT/'scripts/measure_game_density.py', ROOT/'tools/decode_frame_log.py',
               package/'manifest.json', PREVIOUS/'readback.json', PREVIOUS/'loaded_build.json'):
    shutil.copy2(source, snapshot/source.name)
save(BASE/'physical_result.json', dict(status='APPROX_1000_MEASURED', measurement=result,
    loaded_image_evidence='../game_500_trial/readback.json',
    change='Runtime emission density only; existing invulnerability retained',
    cpu_after_capture='resumed',
    limits=['1000% emission density produces a fluctuating active-bullet count, not exactly 1000 every frame.',
            'The same previously loaded and read-back-verified firmware remains in use.',
            'A finite native-game stationary-player window does not establish a universal performance limit.']))
report = f'''# 约1000个游戏弹幕实板测试：2026-10-13

在已运行的游戏中，将发射密度从500%调至1000%，保留永久无敌。活动弹幕平均 **{result['objects_mean']:.2f}个**，范围 **{result['objects_min']}～{result['objects_max']}个**；实际呈现 **{result['present_fps']:.2f} FPS**。取证后恢复CPU运行，保留1000%档位。

运行60秒，排除旧弹幕退场的预热阶段，有效保存{result['measured_frames']}帧、{result['duration_seconds']:.3f}秒。使用1280×720、核心{result['core_hz']}Hz、像素{result['pixel_hz']}Hz，飞机保持初始位置，未操作物理按键。数量是活动弹幕池记录，包含回收边界内的弹幕，不是固定屏内粒子数。

| 指标 | 结果 |
|---|---:|
| 实际呈现FPS | {result['present_fps']:.2f} |
| 渲染吞吐FPS | {result['render_fps']:.2f} |
| 平均／最大渲染耗时 | {result['render_ms_mean']:.3f}／{result['render_ms_max']:.3f}毫秒 |
| 最差呈现间隔 | {result['worst_present_ms']:.3f}毫秒 |
| 漏过的刷新机会 | {result['missed_refreshes']} |
| 显示下溢／读取错误 | {result['display_underflows']}／{result['display_read_errors']} |
| 无敌／生命／受伤 | {result['god_mode']}／{result['lives']}／{result['hits']} |
| 弹幕池分配失败累计 | {result['dropped']} |
| 相邻呈现帧逻辑步数范围 | {result['logic_step_gap_min']}～{result['logic_step_gap_max']} |

输入日志从{result['input_log_count_begin']}增至{result['input_log_count_end']}条，容量{result['input_log_capacity']}，起止均未写满。实际FPS根据硬件呈现时间计算，未将显示器60Hz重复扫描算作新游戏帧。不同阶段工作有重叠，不把CPU和渲染耗时简单相加换算FPS。

`measurement/`保存原始帧数据、CSV、起止状态与采样脚本；`physical_result.json`保存汇总，`sha256_manifest.json`保存完整哈希清单。继续使用前一轮已逐段读回通过的ELF `{result['elf_sha256']}`；本次复核下载包及源码哈希一致，没有重新烧录或改动固件、位流。来源凭据及测量脚本见`verification_source/`。

本结果限于上述运行窗口，不能直接视为所有游戏场景的性能极限。SW3重开保留当前密度及无敌；完整重新加载以固件的构建默认值为准。

复现命令（从FPGA目录执行，输出目录须不存在）：

```powershell
& C:/Python312/python.exe Engine/scripts/measure_game_density.py --tcl-port 16666 --density 1000 --seconds 60 --samples 2048 --output Engine/results/2026-10-13/game_1000_trial/new_measurement
```
'''
(BASE/'README.md').write_text(report, encoding='utf-8')
hashes = {p.relative_to(BASE).as_posix():digest(p) for p in sorted(BASE.rglob('*'))
          if p.is_file() and p.name != 'sha256_manifest.json' and '__pycache__' not in p.parts}
save(BASE/'sha256_manifest.json', hashes)
for name, expected in hashes.items():
    assert digest(BASE/name) == expected, name
print(f'GAME_1000_EVIDENCE_PASS: {len(hashes)} files verified')
print(json.dumps(result, indent=2))
