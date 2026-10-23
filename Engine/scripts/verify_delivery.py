"""Check the current no-board delivery against recorded source/artifact hashes."""
import datetime, hashlib, json
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]

def sha(path): return hashlib.sha256(path.read_bytes()).hexdigest()

def main():
    paths=['results/summary_seed_20260920.json','copy_simulation/summary.json',
           'scene_simulation/summary.json','scene_variant_64/build/scene_simulation/summary.json',
           'display_apb/summary.json','display_cdc/summary.json','game_replay/summary.json',
           'shared_axi/summary.json','display_simulation/summary.json','cache_policy_tb/summary.json','platform_tb/summary.json',
           'soc_game_live/summary.json','soc_render_benchmark/summary.json',
           'render_stress/summary.json',
           'render_stress_expanded/summary.json','render_stress_native/summary.json',
           'throughput_optimization/summary.json','platform_software/soc_game_stress/summary.json',
           'board/map_summary.json','board/pnr_summary.json','board/pgm_summary.json',
           'platform_software/soc_game_live/summary.json',
           'platform_software/soc_render_benchmark/summary.json',
           'platform_software/soc_game_live_sim/summary.json',
           'platform_software/soc_render_benchmark_sim/summary.json']
    checked=[]; errors=[]
    for name in paths:
        p=ROOT/'build'/name
        if not p.exists(): errors.append('Missing '+name);continue
        record=json.loads(p.read_text(encoding='utf-8'))
        if record.get('status') not in ('PASS','COMPILE_AND_LINK_PASS'):
            errors.append(name+': '+str(record.get('status')))
        if not record.get('source_sha256'):errors.append(name+': missing source hashes')
        if name.startswith('platform_software/'):
            app=p.parent.name.removesuffix('_sim')
            for suffix,field in (('bin','binary_sha256'),('elf','elf_sha256')):
                artifact=p.parent/(app+'.'+suffix)
                if not artifact.exists() or sha(artifact)!=record.get(field):errors.append(name+': changed '+suffix)
        for field in ('source_sha256','output_sha256','input_artifact_sha256'):
            for filename,digest in record.get(field,{}).items():
                src=Path(filename)
                if not src.is_absolute():src=ROOT/src
                # Mapped endpoints are needed to generate the final SDC. Map
                # does not analyze it; the PNR/PGM records check the final SDC.
                if name=='board/map_summary.json' and src.name=='board_timing.sdc':continue
                # Efinity PNR updates the synthesis database in place. The
                # immutable map.v and report remain checked; PNR owns netlist.
                if name=='board/map_summary.json' and field=='output_sha256' and src.suffix=='.netlist':continue
                if not src.exists() or sha(src)!=digest:errors.append(name+': changed '+filename)
        checked.append(dict(path=name,sha256=sha(p),status=record.get('status')))
    for app in ('soc_game_live','soc_render_benchmark'):
        simulated=json.loads((ROOT/'build'/app/'summary.json').read_text(encoding='utf-8'))
        firmware=json.loads((ROOT/'build/platform_software'/(app+'_sim')/'summary.json').read_text(encoding='utf-8'))
        if simulated.get('firmware_sha256')!=firmware.get('elf_sha256'):errors.append(app+': simulation firmware differs')
    for app in ('soc_game_live','soc_render_benchmark','soc_game_stress'):
        folder=ROOT/'build/download'/app
        record=json.loads((folder/'manifest.json').read_text(encoding='utf-8'))
        for filename,digest in record['sha256'].items():
            if sha(folder/filename)!=digest:errors.append(app+': changed package '+filename)
        checked.append(dict(path=str((folder/'manifest.json').relative_to(ROOT)),sha256=sha(folder/'manifest.json')))
    for name in ('rect_engine.v','scene_engine.v'):
        if sha(ROOT/'rtl/render'/name)!=sha(ROOT/'build/scene_variant_64/rtl/render'/name):
            errors.append('64px variant has old '+name)
    clean_comparison={}
    latest=ROOT/'build/rebuild/latest.json'
    if not latest.exists():errors.append('Missing clean rebuild result')
    else:
        p=Path(json.loads(latest.read_text(encoding='utf-8'))['summary'])
        rebuilt=json.loads(p.read_text(encoding='utf-8'))
        if rebuilt.get('status')!='PASS':errors.append('Clean rebuild not passing')
        if not all(c['matches_current'] for c in rebuilt.get('firmware_comparisons',[])):
            errors.append('Clean firmware differs from current firmware')
        checkout=Path(rebuilt['workspace'])
        pnr=json.loads((checkout/'build/board/pnr_summary.json').read_text(encoding='utf-8'))
        board_equal=True
        for filename,digest in pnr['source_sha256'].items():
            relative=Path(filename).relative_to(checkout)
            if sha(ROOT/relative)!=digest:
                board_equal=False
                errors.append('Clean board source differs: '+str(relative))
        for comparison in rebuilt.get('firmware_comparisons',[]):
            app=comparison['app'].removesuffix('_sim')
            current=ROOT/'build/platform_software'/comparison['app']/(app+'.bin')
            if sha(current)!=comparison['binary_sha256']:errors.append('Current firmware differs from clean '+comparison['app'])
        for filename,digest in rebuilt.get('output_sha256',{}).items():
            if not Path(filename).exists() or sha(Path(filename))!=digest:errors.append('Changed clean output '+filename)
        checked.append(dict(path=str(p),sha256=sha(p),status=rebuilt.get('status')))
        original=bytes.fromhex((ROOT/'build/board/ti60_board_top.hex').read_text())
        fresh=bytes.fromhex((checkout/'build/board/ti60_board_top.hex').read_text())
        clean_comparison=dict(board_sources_match_current=board_equal,
            full_hex_matches=original==fresh,
            equal_after_256_byte_text_header=original[256:]==fresh[256:],
            different_decoded_offsets=[i for i,(a,b) in enumerate(zip(original,fresh)) if a!=b],
            explanation='The tool text header records generation time and project path; whole-file hashes are retained separately')
        if original[256:]!=fresh[256:]:errors.append('Clean bitstream differs after tool text header')
    report=dict(status='PASS' if not errors else 'FAIL',hardware_tested=False,
                generated_utc=datetime.datetime.now(datetime.timezone.utc).isoformat(),
                checks=checked,errors=errors,
                clean_rebuild_comparison=clean_comparison,
                scope='Source-consistent software, RTL simulation, configured post-route STA and generated bitstream; no board measurement')
    out=ROOT/'build/no_board_verification.json'
    out.write_text(json.dumps(report,ensure_ascii=False,indent=2),encoding='utf-8')
    print(report['status'])
    for error in errors: print(error)
    raise SystemExit(bool(errors))

if __name__=='__main__':
    try:main()
    except Exception as e:
        (ROOT/'build/no_board_verification.json').write_text(json.dumps(dict(
            status='FAIL',hardware_tested=False,errors=[str(e)]),ensure_ascii=False,indent=2),encoding='utf-8')
        raise
