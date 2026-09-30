"""封存源码、必要厂商依赖、位流、固件和证据，并核对ZIP中的每个文件。"""
from datetime import datetime,timezone
import hashlib
import json
from pathlib import Path
import subprocess
import sys
import zipfile
from build_board_reference import REFERENCE
from build_system import HDMI_REFERENCE
ROOT=Path(__file__).resolve().parents[1]
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def main():
    subprocess.run([sys.executable,'-X','utf8',str(ROOT/'scripts/verify_delivery.py')],cwd=ROOT,check=True)
    out=ROOT/'build/delivery';out.mkdir(parents=True,exist_ok=True)
    files={}
    for p in ROOT.rglob('*'):
        relative=p.relative_to(ROOT)
        if p.is_file() and not any(x in ('build','results','.git','__pycache__','outflow','work') for x in relative.parts):
            files['Engine/'+relative.as_posix()]=p
    for name in ('FPGA二维图形加速器_完整方案.md','FPGA二维图形加速器_任务清单.md'):
        files[name]=ROOT.parent/name
    project=Path('par/ddr_demo_ti60')
    needed=[REFERENCE/project/'embedded_sw/soc/bsp',REFERENCE/project/'embedded_sw/soc/software/standalone/driver',
        REFERENCE/project/'embedded_sw/soc/software/standalone/common/start.S',REFERENCE/project/'embedded_sw/soc/cpu0.yaml',
        REFERENCE/project/'ip/soc/source/hardware/netlist/source_modelsim',REFERENCE/project/'ddr_demo_ti60.peri.xml',
        HDMI_REFERENCE/'hdmi_tx.peri.xml',HDMI_REFERENCE/'rtl/hdmi_src/dvi_tx']
    for item in needed:
        for p in ([item] if item.is_file() else item.rglob('*')):
            if p.is_file() and '__pycache__' not in p.parts:files[p.relative_to(ROOT.parent).as_posix()]=p
    for folder in ('download','board','soc_game_live','soc_render_benchmark','render_stress',
        'render_stress_expanded','render_stress_native','throughput_optimization','results',
        'copy_simulation','scene_simulation','display_apb','display_cdc','game_replay','shared_axi','display_simulation',
        'cache_policy_tb','platform_tb','platform_software'):
        directory=ROOT/'build'/folder
        for p in directory.rglob('*'):
            relative=p.relative_to(directory)
            if not p.is_file() or any(x in ('work','work_pnr','work_map','work_interface','fixtures','attempt') or x.startswith('attempt_') for x in relative.parts):continue
            if p.suffix in ('.json','.log','.csv','.rpt','.elf','.bin','.hex','.map','.asm','.ps1','.cfg','.yaml','.gdb','.png'):
                if folder in ('soc_game_live','soc_render_benchmark') and p.name not in ('summary.json','simulation.log','oracle.log','runtime_trace.bin','runtime_inputs.bin','screen_preview.png','frame_8.bin'):continue
                if folder=='board' and p.name not in ('ti60_board_top.hex','pnr_summary.json','pgm_summary.json','map_summary.json','ti60_board_top.timing.rpt','ti60_board_top.place.rpt','ti60_board_top.route.rpt'):continue
                files['Engine/'+p.relative_to(ROOT).as_posix()]=p
    old_engine=ROOT/'build/throughput_optimization/before/rtl/render/scene_engine.v'
    files['Engine/'+old_engine.relative_to(ROOT).as_posix()]=old_engine
    for name in ('no_board_verification.json',):
        files['Engine/build/'+name]=ROOT/'build'/name
    rebuilt=Path(json.loads((ROOT/'build/rebuild/latest.json').read_text())['summary'])
    files['Engine/build/clean_rebuild_summary.json']=rebuilt
    clean_board=Path(json.loads(rebuilt.read_text(encoding='utf-8'))['workspace'])/'build/board'
    for name in ('ti60_board_top.hex','pnr_summary.json','pgm_summary.json','map_summary.json','ti60_board_top.timing.rpt'):
        files['Engine/build/clean_rebuild/'+name]=clean_board/name
    manifest=dict(created_utc=datetime.now(timezone.utc).isoformat(),hardware_tested=False,
        scope='Source, vendor dependency subset, configured bitstream, firmware and simulation evidence; preserved result records describe original run paths',
        sha256={name:sha(p) for name,p in sorted(files.items())})
    archive=out/'Ti60_optimized_delivery_20260930.zip'
    with zipfile.ZipFile(archive,'w',zipfile.ZIP_DEFLATED,compresslevel=6) as z:
        for name,p in sorted(files.items()):z.write(p,name)
        z.writestr('package_manifest.json',json.dumps(manifest,ensure_ascii=False,indent=2))
    with zipfile.ZipFile(archive) as z:
        assert z.testzip() is None
        for name,h in manifest['sha256'].items():assert hashlib.sha256(z.read(name)).hexdigest()==h,name
    record=dict(status='PASS',archive=str(archive),sha256=sha(archive),files=len(files),bytes=archive.stat().st_size,hardware_tested=False)
    (out/'summary.json').write_text(json.dumps(record,ensure_ascii=False,indent=2),encoding='utf-8')
    (out/(archive.name+'.sha256')).write_text(record['sha256']+'  '+archive.name+'\n')
    print(json.dumps(record,ensure_ascii=False),flush=True)
if __name__=='__main__':main()
