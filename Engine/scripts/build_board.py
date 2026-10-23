"""Build the root board project; all tool outputs go to build/board."""
import argparse
import hashlib
import json
import re
import time
import xml.etree.ElementTree as ET
from pathlib import Path
import subprocess
from build_board_reference import tool_environment

ROOT = Path(__file__).resolve().parents[1]

def source_hashes():
    project=ROOT/'ti60_board_top.xml'
    tree=ET.parse(project)
    files={project,ROOT/'ti60_board_top.peri.xml',*ROOT.glob('EfxSapphireSoc*.bin')}
    include_dirs=[]
    for item in tree.iter():
        if item.tag.rsplit('}',1)[-1] in ('design_file','sdc_file') and item.get('name'):
            files.add((ROOT/item.get('name')).resolve())
        if item.tag.rsplit('}',1)[-1]=='param' and item.get('name')=='include':
            include_dirs.extend((ROOT/name.strip()).resolve()
                                for name in item.get('value','').split(';') if name.strip())
    # SoftwareBoard compiles Engine headers through its include path. Follow
    # actual includes (including nested headers), rather than a local glob.
    pending=list(files)
    while pending:
        source=pending.pop()
        if source.suffix not in ('.v','.sv','.vh','.svh'):continue
        for name in re.findall(r'^\s*`include\s+"([^"]+)"',source.read_text(encoding='utf-8'),re.M):
            header=next((p.resolve() for folder in (source.parent,ROOT,*include_dirs)
                         if (p:=folder/name).is_file()),None)
            if header is None:raise RuntimeError(f'Missing include {name} from {source}')
            if header not in files:
                files.add(header);pending.append(header)
    return {str(p):hashlib.sha256(p.read_bytes()).hexdigest() for p in sorted(files)}


def verify_prerequisites(flow, output, current):
    """Do not let a later tool stage certify an older generated design."""
    def checked(phase):
        record=json.loads((output/(phase+'_summary.json')).read_text(encoding='utf-8'))
        if record['status']!='PASS':raise RuntimeError(f'Run a passing {phase} stage first')
        return record
    def outputs(record, phase):
        for name,digest in record['output_sha256'].items():
            if not Path(name).is_file() or hashlib.sha256(Path(name).read_bytes()).hexdigest()!=digest:
                raise RuntimeError(f'{phase} output changed: {name}')
    if flow in ('map','pnr'):
        interface=checked('interface')
        peri=str(ROOT/'ti60_board_top.peri.xml')
        if (interface['source_sha256'].get(peri)!=current[peri] or
                interface['project_configuration']!=project_configuration()):
            raise RuntimeError('Rebuild interface for the current pins and clocks')
        outputs(interface,'interface')
    if flow=='pnr':
        mapped=checked('map')
        # The endpoint SDC is intentionally generated after map. RTL, ROM,
        # headers and the project/peripheral configuration must still match.
        constraints={str((ROOT/n.get('name')).resolve()) for n in ET.parse(ROOT/'ti60_board_top.xml').iter()
                     if n.tag.rsplit('}',1)[-1]=='sdc_file' and n.get('name')}
        design=lambda hashes:{n:h for n,h in hashes.items() if n not in constraints}
        if design(mapped['source_sha256'])!=design(current):
            raise RuntimeError('Rebuild map for the current RTL, headers and ROM')
        outputs(mapped,'map')
    if flow=='pgm':
        routed=checked('pnr')
        if not routed['timing']['passed'] or routed['source_sha256']!=current:
            raise RuntimeError('Bitstream requires passing post-route timing for the current sources and constraints')
        outputs(routed,'pnr')
        for name,digest in routed['input_artifact_sha256'].items():
            if not Path(name).is_file() or hashlib.sha256(Path(name).read_bytes()).hexdigest()!=digest:
                raise RuntimeError('PNR input artifact changed: '+name)

def peripheral_configuration():
    root=ET.parse(ROOT/'ti60_board_top.peri.xml').getroot()
    # Interface Designer rewrites its version/date metadata and XML formatting.
    # These fields do not describe pins, clocks or other circuit configuration.
    for name in ('version','db_version','last_change_date'):root.attrib.pop(name,None)
    def value(node):
        # Interface Designer also reorders named GPIO/PLL entries. Their pin
        # names and clock numbers define connections, not XML sibling order.
        children=sorted((value(c) for c in node),key=lambda x:json.dumps(x,sort_keys=True))
        return [node.tag,sorted(node.attrib.items()),(node.text or '').strip(),children]
    return value(root)

def project_configuration():
    # XML whitespace and attribute order do not change the project. Preserve
    # element order and every attribute/value, including tool/device settings.
    def value(node):
        return [node.tag, [[key,val] for key,val in sorted(node.attrib.items())], (node.text or '').strip(),
                [value(child) for child in node]]
    return value(ET.parse(ROOT/'ti60_board_top.xml').getroot())

def timing_summary(path):
    report=path.read_text(encoding='utf-8')
    section=report.split('Setup (Max) Clock Relationship',1)[1].split('---------- Clock Relationship Summary (end)',1)[0]
    setup,hold=section.split('Hold (Min) Clock Relationship',1)
    def rows(part):
        return [dict(launch=m[1],capture=m[2],constraint_ns=float(m[3]),slack_ns=float(m[4]))
                for m in re.finditer(r'^\s*(\S+)\s+(\S+)\s+(-?\d+\.\d+)\s+(-?\d+\.\d+)\s+\([RF]-[RF]\)',part,re.M)]
    result={'setup':rows(setup),'hold':rows(hold)}
    if not result['setup'] or not result['hold']:raise RuntimeError('Missing timing relationship summary')
    result['passed']=all(x['slack_ns']>=0 for group in ('setup','hold') for x in result[group])
    return result

def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--efinity', type=Path, required=True)
    parser.add_argument('--flow', choices=['interface', 'map', 'pnr', 'pgm'], required=True)
    args = parser.parse_args()
    home = args.efinity.resolve()
    output = ROOT / 'build/board'
    output.mkdir(parents=True, exist_ok=True)
    before=source_hashes()
    project_before=project_configuration()
    configuration_before=peripheral_configuration() if args.flow=='interface' else None
    verify_prerequisites(args.flow,output,before)
    # PGM reads peripheral data separately from the routed LBF. Bind these
    # Interface Designer outputs to this PNR run as well as its RTL/SDC.
    input_artifacts={}
    if args.flow in ('pnr','pgm'):
        paths=[output/'ti60_board_top.interface.csv',output/'ti60_board_top.lpf',output/'ti60_board_top_or.ini']
        input_artifacts={str(p):hashlib.sha256(p.read_bytes()).hexdigest() for p in paths}
    started=time.time()
    # Efinity's PGM stage converts the LBF generated in the PNR work directory.
    # A fresh work_pgm directory silently skips conversion with tool exit 0.
    work=output/('work_pnr' if args.flow=='pgm' else 'work_'+args.flow)
    lbf=output/'work_pnr/ti60_board_top.lbf'
    if args.flow=='pgm' and not lbf.exists():raise RuntimeError('Missing PNR bitgen LBF')
    lbf_hash=hashlib.sha256(lbf.read_bytes()).hexdigest() if args.flow=='pgm' else None
    command = [str(home/'python311/bin/python.exe'), str(home/'scripts/efx_run.py'),
               str(ROOT/'ti60_board_top.xml'), '--prj', '--flow', args.flow,
               '--output_dir', str(output), '--work_dir', str(work)]
    with (output/(args.flow+'.log')).open('w', encoding='utf-8') as log:
        result = subprocess.run(command, cwd=ROOT, env=tool_environment(home),
                                stdout=log, stderr=subprocess.STDOUT)
    print(f'{args.flow}: exit={result.returncode}; log={output / (args.flow+".log")}')
    summary=dict(status='PASS' if result.returncode==0 else 'FAIL',flow=args.flow,
                 hardware_tested=False,started_unix=started,elapsed_seconds=time.time()-started,
                 tool_exit=result.returncode,source_sha256=before)
    if args.flow=='interface':summary['project_configuration']=project_before
    after=source_hashes()
    summary['source_sha256_after']=after
    if after!=before:
        changed=[name for name in before if before[name]!=after.get(name)]
        if (set(after)==set(before) and changed==[str(ROOT/'ti60_board_top.xml')]
                and project_configuration()==project_before):
            summary['project_input_sha256']=before
            summary['source_sha256']=after
            summary['project_serialization_updated']=True
        elif args.flow=='interface' and changed==[str(ROOT/'ti60_board_top.peri.xml')] and peripheral_configuration()==configuration_before:
            summary['interface_input_sha256']=before
            summary['source_sha256']=after
            summary['peripheral_metadata_updated']=True
            summary['peripheral_configuration_unchanged']=True
        else:summary['status']='INPUTS_CHANGED'
    if lbf_hash is not None:
        input_artifacts[str(lbf)]=lbf_hash
    if input_artifacts:
        summary['input_artifact_sha256']=input_artifacts
        if any(hashlib.sha256(Path(p).read_bytes()).hexdigest()!=h for p,h in input_artifacts.items()):
            summary['status']='INPUTS_CHANGED'
    if args.flow=='pnr' and result.returncode==0:
        summary['timing']=timing_summary(output/'ti60_board_top.timing.rpt')
        if not summary['timing']['passed']:summary['status']='TIMING_FAIL'
    names={'interface':['pt.rpt','pt.sdc','peri.pbn','interface.csv','lpf'], 'map':['map.v','map.rpt','vdb'],
           'pnr':['timing.rpt','place.rpt','route.rpt','place','troutingtraces','netlist'],
           'pgm':['hex','bit']}[args.flow]
    artifacts=[output/('ti60_board_top.'+name) for name in names]
    if args.flow=='interface':artifacts.append(output/'ti60_board_top_or.ini')
    if args.flow=='pnr':artifacts.append(lbf)
    missing=[str(p) for p in artifacts if not p.exists()]
    if missing:
        summary['status']='MISSING_OUTPUT'
        summary['missing_outputs']=missing
    summary['output_sha256']={str(p):hashlib.sha256(p.read_bytes()).hexdigest() for p in artifacts if p.exists()}
    (output/(args.flow+'_summary.json')).write_text(json.dumps(summary,ensure_ascii=False,indent=2),encoding='utf-8')
    raise SystemExit(0 if summary['status']=='PASS' else result.returncode or 3)

if __name__ == '__main__':
    main()
