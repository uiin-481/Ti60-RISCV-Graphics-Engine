"""Rebuild the final report from archived, successful board measurements."""
import csv
import hashlib
import json
from pathlib import Path
import shutil

BASE=Path(__file__).resolve().parent
ROOT=BASE.parents[2]
def read(name): return json.loads((BASE/name).read_text(encoding='utf-8'))
def save(name,value): (BASE/name).write_text(json.dumps(value,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
def digest(path): return hashlib.sha256(path.read_bytes()).hexdigest()

old,new=read('throughput_old/summary.json'),read('throughput_new/summary.json')
assert old['status']==new['status']=='PASS'
assert old['header']==new['header'] and old['elf_sha256']==new['elf_sha256']
comparison=[]
for a,b in zip(old['cases'],new['cases']):
    assert all(a[k]==b[k] for k in ('count','overlap','ref_count'))
    row=dict(objects=a['count'],overlap=a['overlap'],old_fps=a['continuous_fps'],new_fps=b['continuous_fps'],
        speedup=b['continuous_fps']/a['continuous_fps'])
    for prefix,r in (('old',a),('new',b)):
        busy=r['perf'][1]
        row[prefix+'_busy_ms']=r['engine_busy_ms_per_frame']
        for name,index in (('write_response_wait',6),('write_data_wait',4),('read_data_wait',5)):
            row[prefix+'_'+name+'_fraction']=r['perf'][index]/busy
    comparison.append(row)
games=[]
for density in (1000,1600,1800):
    a,b=read(f'paired_old_d{density}/result.json'),read(f'paired_new_d{density}/result.json')
    assert a['elf_sha256']==b['elf_sha256']
    assert a['resolution']==b['resolution']==[1280,720] and a['core_hz']==b['core_hz']==158823529
    assert not any(r[k] for r in (a,b) for k in ('display_underflows','display_read_errors','pool_drops_delta'))
    for prefix,result in (('old',a),('new',b)):
        with (BASE/f'paired_{prefix}_d{density}/frames.csv').open() as stream:
            frames=list(csv.DictReader(stream))
        assert len(frames)==result['measured_frames']
        assert all(int(r[k])==0 for r in frames for k in ('perf_engine_r_error','perf_engine_b_error'))
        result['submit_ms_mean']=sum(int(r['submit_ticks']) for r in frames)/len(frames)/158823529*1000
    games.append(dict(density=density,old=a,new=b))
schedule=read('schedule_independent_d1800/result.json')
final=read('final_game_measure/result.json')
assert final['stable_60'] and final['schedule']==[3,4,2,256]
assert final['elf_sha256']==games[0]['new']['elf_sha256']

pnr=read('reset_registered/hardware/verified_build/pnr_summary.json')
assert pnr['status']=='PASS' and pnr['timing']['passed']
archive_root=next(Path(p).parent for p in pnr['source_sha256'] if Path(p).name=='ti60_board_top.xml')
source_check={}
for name,sha in pnr['source_sha256'].items():
    relative=Path(name).relative_to(archive_root)
    assert digest(ROOT/relative)==sha, str(relative)
    source_check[relative.as_posix()]=sha
loads=[]
for name in ('reset_registered/load','throughput_new_load_final','final_new_game'):
    rb,st,hw=read(name+'/readback.json'),read(name+'/startup_status.json'),read(name+'/loaded_build.json')
    assert rb['status']=='PASS' and st['ready_in_all_samples'] and len(st['samples'])==24
    assert all((s['value']&0x3ff)==0x7f for s in st['samples'])
    assert all(len({(s['value']>>bit)&1 for s in st['samples']})==2 for bit in (10,11,12))
    assert hw['bitstream_sha256']==new['hardware']['bitstream_sha256']
    loads.append(dict(path=name,samples=24,elf_sha256=rb['elf_sha256'],bitstream_sha256=hw['bitstream_sha256']))

save('native_comparison.json',dict(status='PASS',clock_hz=158823529,resolution=[1280,720],
    benchmark_elf_sha256=new['elf_sha256'],pixels_compared_per_version=11059200,
    cases=comparison,game_windows=games,scheduler_experiment=schedule,final_game=final,
    scope='Fixed-scene continuous rendering uses identical ELF and inputs. Game windows use identical ELF but different temporal phases; they are not paired per-frame trials.'))
save('current_hardware_hashes.json',source_check)

baseline=read('baseline_source_hashes.json')
changed=[Path(name).as_posix() for name,sha in baseline.items() if not (ROOT/name).is_file() or digest(ROOT/name)!=sha]
added=['README.md','rtl/system/startup_jtag_status.v','sim/startup_jtag_status_tb.sv',
       'software/apps/soc_scene_throughput/main.c','scripts/load_game_board.py','scripts/capture_scene_throughput.py',
       'docs/startup_and_native_throughput.md']
for name in added:
    if name not in changed: changed.append(name)
save('changed_files.json',sorted(changed))
save('final_source_hashes.json',{name:digest(ROOT/name) for name in sorted(changed)})

setup=min(r['slack_ns'] for r in pnr['timing']['setup'])
hold=min(r['slack_ns'] for r in pnr['timing']['hold'])
save('status.json',dict(status='BOARD_AND_THROUGHPUT_VERIFIED',
    hardware_accepted=True,hardware_accepted_scope='STA, three JTAG configuration/startup cycles, ELF readback, fixed-scene pixel correctness and finite native-game windows',
    current_board='Optimized registered-reset hardware, original game ELF, density 1000, default scheduler, running',
    source_matches_archive='reset_registered/hardware/verified_build/source',source_files_checked=len(source_check),
    game_firmware_unchanged=True,game_elf_sha256=final['elf_sha256'],
    bitstream_sha256=new['hardware']['bitstream_sha256'],setup_min_ns=setup,hold_min_ns=hold,
    baseline_rebuild='PASS',startup_loads=loads,continuous_render_fps=[r['new_fps'] for r in comparison],
    native_game_present_fps={str(r['density']):r['new']['present_fps'] for r in games},
    decision='Keep banked tile and serialized BRAM command queue; register DDR reset; retain default scheduler after experiment. CPU scene production is the next full-game bottleneck.',
    not_implemented=['hardware frame lifecycle controller','additional outstanding transactions in scene renderer'],
    remaining_physical_scope=['cold power-cycle acceptance','physical key/HDMI visual acceptance for this image','long-duration reliability'],
    flash_written=False))

legacy=BASE/'pre_reset_report.md'
if not legacy.exists(): shutil.copy2(BASE/'README.md',legacy)
lines=['# 2026-10-14 优化、启动修复与实板对照','',
'**新版已通过整板时序、三次 JTAG 配置后的启动与 ELF 读回、固定场景逐像素检查和游戏有限窗口实测。开发板最终运行新版硬件与原有游戏固件，未改写 Flash。**','',
'## 已完成的修改','',
'- 8 条命令的存储从 992 bit × 8 改为 32 bit × 256，队列容量、原子快照与完成条件保持不变。',
'- 8 KiB 瓦片分成四组存储；合成每拍 2 像素，清空和输出打包每拍 8 像素。',
'- DDR 复位改为寄存器直接输出；加入独立于 CPU 的只读 JTAG 启动监视器及综合网表连接检查。',
'- 加入保持 720p 扫描的连续渲染基准，以及可记录 DDR 调度参数的游戏测量工具。','',
'## 启动故障与独立重建','',
'旧源码在独立目录完整重建，配置负载与已验证旧镜像一致，上板启动通过，排除了旧产物无法复现的问题。',
'新布局暴露了旧复位逻辑的隐患：二进制状态从 01 跳到 10，经组合译码直接驱动 DDR 异步复位，可能出现瞬时 00。',
'故障镜像的配置 CRC 正常、三个 PLL 和时钟活动正常，但 3000 次采样中 DDR 复位反复释放与拉低，CPU 始终处于复位。',
'改成寄存器直接输出后，三次独立 JTAG 配置均成功；每次 24 个状态样本均显示校准完成、系统就绪、CPU 复位解除，并通过 ELF 逐节读回。',
'这是网表结构和修复前后实板结果共同支持的定位，没有测量引脚上的毛刺宽度。见 [定位证据](reset_registered/diagnosis.md)。','',
'## 不受 60 Hz 限制的实板吞吐','',
'新旧使用完全相同的基准 ELF、固定对象和素材、1280×720 分辨率及 158823529 Hz 核心时钟。显示持续扫描前缓冲，渲染反复写后缓冲；每场景连续计时 32 帧，包含提交、等待完成与回收，不等待画面发布。',
'每版运行 6 个场景，每场景在计时前后逐像素对照 CPU 参考图，共检查 11059200 个像素；像素差异、显示欠载、读错误和引擎读写错误均为零。此表是渲染吞吐，不是显示器帧率。','',
'|布局|对象数|旧版 FPS|新版 FPS|提升|','|---|---:|---:|---:|---:|']
for r in comparison:
    lines.append(f"|{'重叠' if r['overlap'] else '分散'}|{r['objects']}|{r['old_fps']:.2f}|{r['new_fps']:.2f}|{r['speedup']:.3f}×|")
lines+=['','原始结果：[旧版](throughput_old/summary.json)、[新版](throughput_new/summary.json)、[机器可读对照](native_comparison.json)。','',
'## 完整游戏窗口','',
'同一游戏 ELF、720p、默认 DDR 调度、无敌且无实体输入。密度百分比是发射密度，不是固定对象数。每个窗口先排除至少 10 秒和 600 个逻辑步的过渡；新旧窗口处于不同游戏阶段，因此这些数据不是逐帧配对，也不代表长时间帧率保证。','',
'|密度|旧/新平均对象|旧/新呈现 FPS|旧/新引擎忙 ms|旧/新 CPU ms|旧/新错过刷新次数|',
'|---|---:|---:|---:|---:|---:|']
for r in games:
    a,b=r['old'],r['new']
    lines.append(f"|{r['density']}%|{a['objects_mean']:.1f} / {b['objects_mean']:.1f}|{a['present_fps']:.2f} / {b['present_fps']:.2f}|{a['engine_busy_ms_mean']:.3f} / {b['engine_busy_ms_mean']:.3f}|{a['cpu_ms_mean']:.3f} / {b['cpu_ms_mean']:.3f}|{a['missed_refreshes']} / {b['missed_refreshes']}|")
lines+=['','六个窗口均无显示欠载、读错误和对象池丢弃。1000% 与 1600% 新版窗口均为 60 FPS；1800% 仍会错过刷新。CPU 时间包含逻辑补步，CPU 与渲染可以重叠，不能将两段耗时直接相加换算 FPS。',
'新版 CPU 场景构建确实变慢：1000% 下由约 5.71 ms 增至 7.66 ms，1800% 下约 11.55 ms；加上逻辑后 CPU 已成为更紧的限制。内存并发争用是合理解释，但这些计数尚不足以把增量全部归因于仲裁。','',
'## 按测量结果作出的取舍','',
f"关闭读写批次切换、保留显示紧急优先的试验得到 {schedule['present_fps']:.2f} FPS、CPU {schedule['cpu_ms_mean']:.3f} ms，未优于默认 1800% 窗口。没有把该参数试验写入交付固件；最终已恢复 3/4/2/256，并再次验证游戏运行。",
f"连续基准中，新版等待写响应的计数约占引擎忙时间 {100*min(r['new_write_response_wait_fraction'] for r in comparison):.2f}%–{100*max(r['new_write_response_wait_fraction'] for r in comparison):.2f}%。这一计数不是新增并行事务的加速预测；当前也没有证据表明帧交接开销是主要瓶颈。",
'新版游戏记录的提交调用平均约 0.021–0.024 ms，明显小于场景构建时间；该值不包含所有服务函数开销，不能当作整个帧管理流程的严格上界。',
'因此本轮保留已验证的存储重构和复位重构，没有加入更复杂的硬件帧生命周期控制器或扩展场景引擎未完成事务数。共享 DDR 模块本来已有每方向 4 项有序请求队列；未实施的是场景渲染器一侧的进一步流水化。若继续提高完整游戏吞吐，应先针对 CPU 导出与构表，而不是只压缩已经降到约 8 ms 的绘图时间。','',
'## 时序、资源与验证范围','',
f'- 核心频率保持 158.823529 MHz；最终 setup 最小余量 {setup:+.3f} ns，hold {hold:+.3f} ns。余量有限，不宣称有继续提频空间。',
'- RAM10：253 → 208 / 256；最终 XLR 56362 / 60800，DSP 61 / 160。命令队列本身的 RAM10 为 48 → 2。',
'- 复位 80 项检查、启动监视器 256 次快照和 768 次原 CPU 子通道扫描通过。真实 Sapphire 场景联合仿真通过 1158427 周期、2 次发布、153600 个显示像素检查。',
'- 原有渲染回归、24 帧逐像素矩阵及完整游戏仿真记录保留在历史报告；它们与本页实板结果分开解释。',
f"- 最终重新加载后的 1000% 游戏窗口：{final['present_fps']:.2f} FPS、{final['measured_frames']} 帧、错误为零，默认调度读回一致。",
'- 本轮没有完成断电冷启动、实体按键与 HDMI 目视验收、长时间可靠性试验；不能把有限窗口扩大为这些结论。','',
'## 交付入口与追溯','',
'当前有效硬件归档为 `reset_registered/hardware/verified_build/`，其 50 个硬件输入已与工作区逐字节核对。`build/board/` 仍是历史诊断产物，不是此镜像的证据；独立构建目录为 `build/reset_registered/`。',
'最终加载记录在 `final_new_game/`，最终游戏测量在 `final_game_measure/`；`status.json` 汇总当前状态，`current_hardware_hashes.json` 和 `final_source_hashes.json` 用于核对。',
'此前的失败、CPU 候选筛选和仿真结果保留在 [修复前阶段报告](pre_reset_report.md)，其中“未启动”只描述当时阶段。',
'`throughput_new_load/` 与 `throughput_new_load_retry/` 是主机端口等待失败，均在 FPGA 编程之前退出；成功的基准加载为 `throughput_new_load_final/`，不把前两次算成硬件启动失败。','']
(BASE/'README.md').write_text('\n'.join(lines),encoding='utf-8')
print(json.dumps(dict(status='PASS',hardware_sources=len(source_check),successful_loads=len(loads),
    cases=comparison,changed_files=len(changed)),ensure_ascii=False,indent=2))
