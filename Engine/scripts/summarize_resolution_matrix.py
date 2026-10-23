"""Verify and archive the resolution/particle simulations and plot measured results."""
import argparse
import csv
import hashlib
import json
from pathlib import Path
import shutil
import statistics

from board_clock import core_clock_hz

ROOT = Path(__file__).resolve().parents[1]
RESOLUTIONS = ((320, 180), (640, 360), (960, 540), (1280, 720))
COUNTS = (64, 256, 512, 1024, 2048)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--input', type=Path, default=ROOT/'build/resolution_particle_matrix')
    parser.add_argument('--output', type=Path, default=ROOT/'results/2026-10-01/resolution_particle_matrix')
    args = parser.parse_args()
    output = args.output.resolve()
    output.mkdir(parents=True, exist_ok=True)
    hash_cache = {}

    def sha(path):
        path = Path(path).resolve()
        if path not in hash_cache:
            with path.open('rb') as handle:
                hash_cache[path] = hashlib.file_digest(handle, 'sha256').hexdigest()
        return hash_cache[path]

    def verify(path, expected):
        if sha(path) != expected:
            raise RuntimeError(f'Changed input or artifact: {path}')

    archived = {}

    def copy(path, relative):
        target = output/relative
        target.parent.mkdir(parents=True, exist_ok=True)
        shutil.copyfile(path, target)
        verify(target, sha(path))
        archived[target.relative_to(output).as_posix()] = sha(target)

    clock_hz = core_clock_hz()
    board = json.loads((ROOT/'build/board/pnr_summary.json').read_text(encoding='utf-8'))
    if board['status'] != 'PASS' or not board['timing']['passed']:
        raise RuntimeError('The frozen board implementation must have passing timing')
    for name, value in board['source_sha256'].items():
        verify(name, value)

    configurations = []
    all_frames = []
    total_pixels = 0
    source_hashes = None
    resolution_records = []
    for width, height in RESOLUTIONS:
        folder = args.input/f'{width}x{height}'
        data = json.loads((folder/'summary.json').read_text(encoding='utf-8'))
        if data['status'] != 'PASS' or data['core_clock_hz'] != clock_hz:
            raise RuntimeError(f'Incomplete or wrong-clock run: {folder}')
        definition = data['test_definition']
        if (definition['width'], definition['height'], definition['frames_per_repeat'], definition['repeats']) != (width, height, 4, 3):
            raise RuntimeError(f'Unexpected test definition: {folder}')
        expected_configs = {(count, layout, stalled) for count in COUNTS
                            for layout in ('spread', 'overlap') for stalled in (False, True)}
        actual_configs = {(v['count'], v['profile'], v['stalled']) for v in data['configurations']}
        if actual_configs != expected_configs or data['frames'] != 240 or len(data['configurations']) != 20:
            raise RuntimeError(f'Incomplete test matrix: {folder}')
        for field in ('source_sha256', 'input_artifact_sha256', 'output_sha256'):
            for name, value in data[field].items():
                verify(name, value)
        if source_hashes is None:
            source_hashes = data['source_sha256']
        elif source_hashes != data['source_sha256']:
            raise RuntimeError('Resolution runs used different RTL or test sources')
        for name, value in data['source_sha256'].items():
            if name in board['source_sha256'] and value != board['source_sha256'][name]:
                raise RuntimeError(f'Simulation differs from the frozen board RTL: {name}')
        rows = list(csv.DictReader((folder/'frames.csv').open(encoding='utf-8', newline='')))
        if len(rows) != 240:
            raise RuntimeError('Missing frame measurements')
        for row in rows:
            all_frames.append(dict(width=width, height=height, **row))
        for config in data['configurations']:
            warm = [int(row['cycles']) for row in rows if int(row['config']) == config['id'] and int(row['frame']) != 0]
            cold = [int(row['cycles']) for row in rows if int(row['config']) == config['id'] and int(row['frame']) == 0]
            if len(warm) != 9 or len(cold) != 3:
                raise RuntimeError('Missing cold/warm samples')
            measured_ms = statistics.mean(warm)*1000/clock_hz
            if abs(measured_ms-config['mean_ms']) > 1e-9:
                raise RuntimeError('Summary disagrees with raw cycle measurements')
            configurations.append(dict(width=width, height=height, **config,
                mean_cycles=statistics.mean(warm), cold_samples=len(cold),
                over_60fps_budget_frames=sum(v*60 > clock_hz for v in warm)))
        prefix = f'raw/{width}x{height}'
        for name in ('summary.json', 'frames.csv', 'simulation.log', 'fixtures.log', 'compile.log',
                     'fixtures/manifest.json', 'fixtures/stress_config.vh', 'fixtures/cases.txt'):
            copy(folder/name, f'{prefix}/{name}')
        total_pixels += data['checked_pixels']
        resolution_records.append(dict(width=width, height=height, status='PASS',
            frames=data['frames'], checked_pixels=data['checked_pixels'], elapsed_seconds=data['elapsed_seconds']))

    for path in source_hashes:
        source = Path(path)
        copy(source, 'source/'+source.relative_to(ROOT).as_posix())
    copy(ROOT/'build/board/pnr_summary.json', 'board/pnr_summary.json')
    copy(Path(__file__), 'source/scripts/summarize_resolution_matrix.py')
    with (output/'configurations.csv').open('w', encoding='utf-8-sig', newline='') as handle:
        writer = csv.DictWriter(handle, fieldnames=list(configurations[0]))
        writer.writeheader()
        writer.writerows(configurations)
    with (output/'frames.csv').open('w', encoding='utf-8-sig', newline='') as handle:
        writer = csv.DictWriter(handle, fieldnames=list(all_frames[0]))
        writer.writeheader()
        writer.writerows(all_frames)

    import matplotlib
    matplotlib.use('Agg')
    import matplotlib.pyplot as plt
    plt.rcParams.update({'font.sans-serif': ['Microsoft YaHei', 'SimHei', 'DejaVu Sans'],
                         'axes.unicode_minus': False, 'font.size': 10})
    conditions = [('spread', False, '#2378b5', '-', '分散，常规等待'),
                  ('overlap', False, '#df7831', '-', '集中重叠，常规等待'),
                  ('spread', True, '#2378b5', '--', '分散，额外阻塞'),
                  ('overlap', True, '#df7831', '--', '集中重叠，额外阻塞')]
    for field, filename, ylabel, target in [('render_fps', 'render_fps', '渲染 FPS', 60),
                                          ('mean_ms', 'render_time', '平均渲染耗时（ms）', 1000/60)]:
        figure, axes = plt.subplots(2, 2, figsize=(12, 9), constrained_layout=True)
        for ax, (width, height) in zip(axes.flat, RESOLUTIONS):
            for layout, stalled, color, style, label in conditions:
                selected = sorted((v for v in configurations if (v['width'],v['height'],v['profile'],v['stalled']) ==
                                   (width,height,layout,stalled)), key=lambda v:v['count'])
                ax.plot([v['count'] for v in selected], [v[field] for v in selected],
                        marker='o', color=color, linestyle=style, label=label, linewidth=1.8)
            ax.axhline(target, color='#777777', linewidth=1, linestyle=':', label='60 FPS 渲染预算')
            ax.set_xscale('log', base=2)
            ax.set_xticks(COUNTS, [str(v) for v in COUNTS])
            ax.set_title(f'{width} × {height}')
            ax.set_xlabel('粒子／绘制实例数')
            ax.set_ylabel(ylabel)
            ax.grid(alpha=.22)
            ax.set_ylim(bottom=0)
        axes.flat[0].legend(fontsize=8, loc='best')
        figure.suptitle('158.824 MHz FPGA 渲染仿真；每点 9 个热帧样本', fontsize=14)
        figure.savefig(output/f'{filename}.png', dpi=180)
        figure.savefig(output/f'{filename}.svg')
        plt.close(figure)

    worst = max(configurations, key=lambda v:max(v['max_ms'],v['cold_max_ms']))
    max_observed_ms = max(worst['max_ms'],worst['cold_max_ms'])
    over_budget_all = sum(int(v['cycles'])*60 > clock_hz for v in all_frames)
    native = [v for v in configurations if (v['width'],v['height'],v['profile'],v['stalled']) == (1280,720,'spread',False)]
    native_by_count = {v['count']:v for v in native}
    report = ['# 分辨率与粒子数量渲染测试（2026-10-01）', '',
              f'当前核心时钟为 {clock_hz} Hz（约 158.824 MHz）。4 种分辨率、5 种粒子数、2 种布局、2 种内存等待，共 80 个组合、960 帧，核对 {total_pixels:,} 个像素及保护区，全部通过。渲染 RTL 与最终时序通过的板级版本哈希一致。', '',
              '这里的粒子数指绘制实例数，图元尺寸固定为 8×8、16×12、24×16、32×24。四类图元分别覆盖复制、颜色键、Alpha、Alpha 加颜色键；分散布局包含边缘裁剪，集中布局包含大量叠加。', '',
              '每组合跑 3 轮，每轮 4 帧；每轮第 0 帧使缓存失效，单列冷启动耗时，后续共 9 个热帧用于平均值与样本最大值。FPS = 1000 / 平均渲染毫秒，不是各帧 FPS 的算术平均。9 个样本不能证明长期尾延迟或稳定容量。', '',
              '内存为 AXI 行为模型：常规等待使用原有伪随机背压；额外阻塞每 128 个核心周期再暂停 AW/W/AR/R 中的前 32 个周期。模型内存跟随核心时钟，未包含完整的 100 MHz DDR 异步桥、控制器和 PHY 延迟，也未运行 CPU 游戏逻辑、CPU 构表计时或显示扫描竞争。结果属于渲染引擎仿真，不能作为实板 FPS 或稳定 720p60 的证明。', '',
              '本次没有修改核心频率、渲染逻辑、DDR 或显示模式。小分辨率测试改变的是渲染目标图面，不表示正式 HDMI 时序已切换。前面从 320×180 按像素数推算的 720p 帧率应以本次逐分辨率测试为准；粒子图元面积固定，工作量不会严格随整幅画面像素数等比例增加。', '',
              '## 结果解读', '',
              f'720p、分散布局、常规内存等待下，64 个粒子为 {native_by_count[64]["render_fps"]:.2f} 渲染 FPS，2048 个为 {native_by_count[2048]["render_fps"]:.2f}。最重的 720p、2048 个集中重叠粒子、额外阻塞组合平均为 {worst["render_fps"]:.2f} FPS、{worst["mean_ms"]:.3f} ms；包含冷启动的最大样本为 {max_observed_ms:.3f} ms，距离 16.667 ms 预算只有 {1000/60-max_observed_ms:.3f} ms。', '',
              f'本次全部 960 个样本中，超过 60 FPS 渲染预算的帧数为 {over_budget_all}。这是上述固定图元和短样本的结果；尤其在 720p、2048 个粒子时，留给未计入开销的空间已经很小。', '',
              '## 测量结果', '']
    for width, height in RESOLUTIONS:
        report += [f'### {width}×{height}', '',
                   '| 粒子数 | 分散常规 FPS | 重叠常规 FPS | 分散阻塞 FPS | 重叠阻塞 FPS | 热帧最大耗时 ms | 超过 16.67ms 的热帧 / 36 |',
                   '|---:|---:|---:|---:|---:|---:|---:|']
        for count in COUNTS:
            values = [next(v for v in configurations if (v['width'],v['height'],v['count'],v['profile'],v['stalled']) ==
                           (width,height,count,layout,stalled)) for layout,stalled,*_ in conditions]
            report.append(f'| {count} | '+ ' | '.join(f'{v["render_fps"]:.2f}' for v in values)+
                          f' | {max(v["max_ms"] for v in values):.3f} | {sum(v["over_60fps_budget_frames"] for v in values)} / 36 |')
        report.append('')
    report += ['## 原始数据与复现', '', '[渲染 FPS 曲线](render_fps.png) · [耗时曲线](render_time.png) · [80 个组合 CSV](configurations.csv) · [960 帧 CSV](frames.csv) · [哈希与结果清单](summary.json)', '',
               '每种分辨率的原始日志、汇总与期望帧清单位于 `raw/`；测试使用的源码快照位于 `source/`。完整逐字节输入仍保留在 `build/resolution_particle_matrix/<分辨率>/fixtures/`，其哈希记录在对应原始 summary 中。', '', '```powershell']
    for width, height in RESOLUTIONS:
        report.append(f'python -X utf8 scripts/simulate_render_stress.py --width {width} --height {height} --counts 64 256 512 1024 2048 --frames 4 --repeats 3 --output build/resolution_particle_matrix/{width}x{height}')
    report += ['python -X utf8 scripts/summarize_resolution_matrix.py', '```', '']
    (output/'report.md').write_text('\n'.join(report), encoding='utf-8')
    for name in ('report.md','configurations.csv','frames.csv','render_fps.png','render_fps.svg','render_time.png','render_time.svg'):
        archived[name] = sha(output/name)
    summary = dict(status='PASS', hardware_tested=False, core_clock_hz=clock_hz,
                   configurations=configurations, frames=len(all_frames), checked_pixels=total_pixels,
                   resolutions=resolution_records, source_sha256=source_hashes,
                   maximum_observed_frame_ms_including_cold=max_observed_ms,
                   frames_exceeding_60fps_render_budget=over_budget_all,
                   archived_file_sha256=archived,
                   scope='Measured FPGA-engine RTL render cycles with behavioral AXI memory; excludes CPU runtime, physical DDR, display contention and board FPS.',
                   sampling='3 repeats x 4 frames; 3 cold and 9 warm samples per configuration; not a long-run capacity guarantee')
    (output/'summary.json').write_text(json.dumps(summary, ensure_ascii=False, indent=2)+'\n', encoding='utf-8')
    print(f'MATRIX_PASS configurations={len(configurations)} frames={len(all_frames)} pixels={total_pixels}')
    print(output/'report.md')


if __name__ == '__main__':
    main()
