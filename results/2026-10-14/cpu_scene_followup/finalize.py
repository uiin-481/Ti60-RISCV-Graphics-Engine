"""Verify this round's actual evidence and write its scoped delivery index."""
import hashlib
import json
from pathlib import Path

OUT=Path(__file__).resolve().parent; ROOT=OUT.parents[2]
def read(name):return json.loads((OUT/name).read_text(encoding='utf-8'))
def sha(path):return hashlib.sha256(path.read_bytes()).hexdigest()
for name in ('profile_baseline','profile_old_hardware','profile_geometry','profile_incremental','profile_o3','profile_validation_cache','final_cpu_gpu_benchmark','final_game_check'):
    assert read(name+'/summary.json')['status']=='PASS',name
assert read('validation_cache_checks.json')['status']=='PASS'
assert read('validation_cache_game_checks.json')['status']=='PASS'
assert read('long_run_1800/status.json')['status']=='CANCELLED_BY_USER'
assert read('cancelled_benchmark_simulation/summary.json')['status']=='CANCELLED_BY_USER'
for name in ('software/game/game_scene.c','software/apps/game_runtime.c','software/include/game_scene.h'):
    assert (ROOT/name).read_bytes()==(OUT/'baseline_source'/name).read_bytes(),name
for name,digest in read('current_hardware_hashes.json').items():assert sha(ROOT/name)==digest,name
for app,load in (('soc_game_live','final_game_load'),('soc_render_benchmark','final_cpu_gpu_benchmark_load')):
    rb=read(load+'/readback.json');assert rb['status']=='PASS'
    package=ROOT/'build/download'/app
    assert sha(package/(app+'.elf'))==rb['elf_sha256']
    for name,digest in read(load+'/source_hashes.json').items():
        source=ROOT.parent/Path(name).relative_to('external') if name.startswith('external/') else ROOT/name
        assert sha(source)==digest,name
    compiled=json.loads((ROOT/'build/platform_software'/app/'summary.json').read_text(encoding='utf-8'))
    for name,digest in compiled['source_sha256'].items():assert sha(Path(name))==digest,name
baseline=read('profile_baseline/summary.json')
key=lambda r:(r['objects'],r['mode'],r['repeat'],r['state_hash'],r['instances'],r['refs'],r['output_hash'])
for name in ('profile_old_hardware','profile_geometry','profile_incremental','profile_o3','profile_validation_cache'):
    assert sorted(map(key,baseline['records']))==sorted(map(key,read(name+'/summary.json')['records']))
status=dict(status='AUTOMATED_SHORT_CHECKS_COMPLETE_PHYSICAL_ACCEPTANCE_PENDING',
    completed=['frozen_cpu_ddr_profile','per_build_asset_validation_reuse','host_correctness_and_replay','32_frame_cpu_fpga_board_benchmark','result_screen_presentation_ack','final_game_reload_and_two_snapshots'],
    cancelled_by_user=['600_second_board_test','long_cpu_rtl_benchmark_simulation'],
    pending=['power_off_cold_start','physical_buttons','visual_HDMI'],
    pending_reason='User is currently away from the board',
    hardware_unchanged_this_round=True,hardware_source_files_verified=50,
    hardware_archive='../architecture_optimization/reset_registered/hardware',
    game_elf_sha256=read('final_game_load/readback.json')['elf_sha256'],
    benchmark_elf_sha256=read('final_cpu_gpu_benchmark_load/readback.json')['elf_sha256'],
    retained_cpu_change='Reuse successful asset validation within one tile build',
    full_game_present_fps_improvement_demonstrated=False,
    final_board_app='soc_game_live',final_density_percent=1000,final_schedule=[3,4,2,256],
    flash_written=False,final_game_running_check='final_game_check/summary.json')
(OUT/'status.json').write_text(json.dumps(status,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
files=[x for folder in ('software','scripts') for x in (ROOT/folder).rglob('*') if x.is_file() and x.suffix in ('.c','.h','.py')]
files += [ROOT/'README.md',ROOT/'docs/render_benchmark.md',ROOT/'docs/board_bringup.md',OUT/'README.md']
hashes={x.relative_to(ROOT).as_posix():sha(x) for x in sorted(files)}
(OUT/'final_source_hashes.json').write_text(json.dumps(hashes,indent=2)+'\n')
print('FINAL_EVIDENCE_PASS',len(hashes),'source files; 50 hardware files unchanged; physical acceptance pending; long tests cancelled')
