"""Collect the final physical measurements and bind the report to saved evidence."""
import csv
import hashlib
import json
import re
import shutil
from pathlib import Path

base = Path(__file__).resolve().parent
root = base.parents[2]
def read(path):
    return json.loads(path.read_text(encoding='utf-8'))
def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()

hardware = base/'hardware_v3'
for name, digest in read(hardware/'sha256_manifest.json').items():
    assert sha(hardware/name) == digest, name
pnr = read(hardware/'verified_build/pnr_summary.json')
assert pnr['status'] == 'PASS' and pnr['timing']['passed']
load = base/'stage7_load'
loaded = read(load/'readback.json')
assert loaded['status'] == 'PASS'
assert 'ONCHIP_WORKSPACE_READBACK_PASS' in (load/'load.log').read_text()
for name, digest in read(load/'source_hashes.json').items():
    assert sha(load/'source'/name) == digest, name

measurements = []
for density in (1000, 1600, 1800):
    path = base/f'stage7_d{density}'
    data = read(path/'result.json')
    assert data['elf_sha256'] == loaded['elf_sha256']
    assert data['display_underflows'] == data['display_read_errors'] == 0
    assert data['god_mode'] == 1 and data['lives'] == 3 and data['hits'] == 0
    measurements.append(data)
old_path = root/'results/2026-10-13/game_1000_trial/measurement'
old = read(old_path/'result.json')
with (old_path/'frames.csv').open(newline='') as f:
    old_rows = list(csv.DictReader(f))
old_busy_ms = sum(int(r['perf_render_busy']) for r in old_rows)/len(old_rows)/old['core_hz']*1000
previous_1600=read(base/'stage6_d1600/result.json')
setup = min(r['slack_ns'] for r in pnr['timing']['setup'])
hold = min(r['slack_ns'] for r in pnr['timing']['hold'])
placement=(hardware/'verified_build/ti60_board_top.place.rpt').read_text()
resources={}
for label in ('XLRs','Memory Blocks','DSP Blocks'):
    match=re.search(r'^'+label+r':\s+(\d+) / (\d+) \(([\d.]+)%\)',placement,re.M)
    assert match,label
    resources[label]=dict(used=int(match[1]),capacity=int(match[2]),percent=float(match[3]))
data = dict(status='COMPLETE', date='2026-10-14', hardware='hardware_v3',
    bitstream_sha256=sha(hardware/'verified_build/ti60_board_top.bit'),
    elf_sha256=loaded['elf_sha256'], setup_min_ns=setup, hold_min_ns=hold,
    baseline=old, baseline_engine_busy_ms_mean=old_busy_ms, previous_1600=previous_1600,
    measurements=measurements, resources=resources, final_density_percent=1000,
    scope='Finite physical native-game windows; no new optimization scope; JTAG only, no Flash')
(base/'final_result.json').write_text(json.dumps(data, indent=2)+'\n')

lines = ['# 游戏优化结果（2026-10-14 收尾）', '',
    '本轮已完成硬件编译、时序检查、固件读回和实板测量。最后保留1000%发射密度、永久无敌的游戏和实时数据栏。1000%是发射参数，活动弹幕数随波次变化。', '',
    '## 实板结果', '',
    '同一Ti60F225，1280×720、核心158823529 Hz、像素74250000 Hz，原生游戏、玩家固定位置，不操作按键或技能。渲染耗时取硬件忙周期，呈现FPS取硬件时间戳。', '',
    '| 版本/密度档 | 平均活动弹幕（范围） | 呈现FPS | 渲染均值ms | CPU均值ms | 漏刷新 | 有效窗口s |',
    '|---|---:|---:|---:|---:|---:|---:|',
    f"| 优化前1000 | {old['objects_mean']:.1f}（{old['objects_min']}–{old['objects_max']}） | {old['present_fps']:.2f} | {old_busy_ms:.3f} | {old['cpu_ms_mean']:.3f} | {old['missed_refreshes']} | {old['duration_seconds']:.2f} |"]
for m in measurements:
    lines.append(f"| 优化后{m['density_percent']} | {m['objects_mean']:.1f}（{m['objects_min']}–{m['objects_max']}） | {m['present_fps']:.2f} | {m['engine_busy_ms_mean']:.3f} | {m['cpu_ms_mean']:.3f} | {m['missed_refreshes']} | {m['duration_seconds']:.2f} |")
current_1600=measurements[1]
lines += ['',f"最后的片内工作区和重复遍历优化：1600档CPU均值由上一版{previous_1600['cpu_ms_mean']:.3f} ms降至{current_1600['cpu_ms_mean']:.3f} ms；呈现由{previous_1600['present_fps']:.2f}升至{current_1600['present_fps']:.2f} FPS。两次是相同密度、不同时间窗口，活动弹幕均值分别为{previous_1600['objects_mean']:.1f}和{current_1600['objects_mean']:.1f}，属于实场景比较而非逐帧完全相同的回放。"]
lines += ['',
    '各窗口显示下溢、显示读取错误为0，玩家保持3条生命且受伤次数为0。CPU与渲染阶段有重叠，不能相加推算帧率；优化前每个呈现帧包含两个逻辑步，优化后逻辑步数见各档原始记录。有限窗口不能证明所有弹幕分布都达到相同帧率。对象池容量2048不等于稳定60帧容量。', '',
    '## 已落地的优化', '',
    '- 分块从32×32改为64×64，减少分块头、背景清除和DDR事务数量；对象绘制顺序不变。',
    '- 写回采用双行缓冲，让下一行打包与上一行AXI传输重叠；源行与写行缓冲改用同步片内RAM，降低逻辑资源占用。',
    '- 透明整行与全透明像素对提前跳过，保留原有色键和透明度结果。',
    '- CPU分块保存已裁剪边界，第二遍复用；将面积统计合入裁剪，20 KiB临时工作区移入片内RAM，减少DDR读写。',
    '- 原生帧取消不需要的历史复制，实例和帧日志采用对齐字写入；导出缩放和碰撞计算在等价性检查下减少运算。',
    '- 准备场景时协作推进提交与显示发布，减少等待空隙；链接时优化减少代码体积，速度以整体实测为准，不单独宣称它提高帧率。',
    '- 保留已有纹理图集、预取缓存、显示DMA紧急优先级及整行预取。游戏运动、碰撞与擦弹规则保留；无敌按用户要求只阻止掉血。', '',
    '本轮没有新增FPGA弹幕坐标计算单元。按用户要求完成当前优化后收尾，不据此声称所有可想象的优化均已实现。', '',
    '## 验证与归档', '',
    f'- 最终布局布线setup最小余量 {setup:+.3f} ns，hold {hold:+.3f} ns，真实BIT/HEX已生成。资源统计见 [综合报告](hardware_v3/verified_build/ti60_board_top.map.rpt)。',
    f"- 逻辑资源 {resources['XLRs']['used']}/60800，存储块 {resources['Memory Blocks']['used']}/256，DSP {resources['DSP Blocks']['used']}/160。20 KiB是可用工作区容量，RAM原语按综合映射占用，不能用逻辑容量直接推算剩余块数。",
    '- 平台/APB RAM 5120字、两种数据极性与边界检查共10265项通过；上板再次检查平台版本、RAM容量及分段边界。',
    '- 用户于最终加载后确认“画面和数据都正常”，见 [实屏确认](final_validation/physical_display_confirmation.json)。',
    '- 游戏回放、控制、无敌、HUD、2048对象运行时检查通过；碰撞计算100万随机和24579切线用例与宽整数参考一致。',
    '- 场景RTL逐像素回归通过。64分块/双RAM的引擎矩阵检查16帧、14745600像素，含1000/2048对象、分散/重叠和AXI阻塞；相较原32分块矩阵渲染耗时降低23.0%–31.7%。这是独立渲染仿真，不能代替实板FPS。',
    '- [最终硬件及其源码](hardware_v3/sha256_manifest.json)、[软件包及源码](stage7_load/source_hashes.json)、[逐段读回](stage7_load/readback.json)、[源码一致性检查](final_validation/existing_checks.json)。',
    '- [1000档数据](stage7_d1000/result.json)、[1600档数据](stage7_d1600/result.json)、[1800档数据](stage7_d1800/result.json)，同目录保存逐帧CSV及原始二进制。预热排除至少10秒硬件呈现时间和600逻辑步。',
    '- 历史stage1–6和试验目录保留用于追溯；stage5_d1600早期窗口含调试追赶，未作为稳态结论。PAUSED_STATUS.md仅记录10月13日的暂停点。', '',
    '## 重现', '',
    '构建、加载和测量命令见 [游戏密度说明](../../../docs/game_density_limit.md)。必须将本版固件与hardware_v3配套使用；平台版本0x00010001，工作区0xf8108000、20 KiB。FTDI地址会在重连后变化。本次仅JTAG加载，未写Flash。', '',
    f"BIT SHA256: `{data['bitstream_sha256']}`  ",
    f"ELF SHA256: `{data['elf_sha256']}`", '']
(base/'README.md').write_text('\n'.join(lines),encoding='utf-8')
files = [base/'README.md', base/'final_result.json', base/'final_render_comparison.json', Path(__file__)]
files += [base/'load_live.py',base/'archive_hardware.py',base/'PAUSED_STATUS.md']
shutil.copy2(root/'results/2026-10-12/board_bringup/raw_debug_probe.tcl',base/'final_validation/raw_debug_probe.tcl')
for folder in ('hardware_v3','stage7_load','stage7_d1000','stage7_d1600','stage7_d1800','final_validation'):
    files.extend(p for p in (base/folder).rglob('*') if p.is_file() and p.name not in ('openocd.log','openocd.pid'))
(base/'final_sha256_manifest.json').write_text(json.dumps({p.relative_to(base).as_posix():sha(p) for p in sorted(set(files))},indent=2)+'\n')
print('FINAL_EVIDENCE_ARCHIVE_PASS',len(files),'files')
for m in measurements:
    print(m['density_percent'], 'objects=',round(m['objects_mean'],1), 'present_fps=',round(m['present_fps'],3),
          'render_ms=',round(m['engine_busy_ms_mean'],3), 'cpu_ms=',round(m['cpu_ms_mean'],3), 'drops=',m['pool_drops_delta'])
