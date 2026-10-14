"""生成当前板级接口，并将厂商时序模板整理为独立SDC；不综合、布局或下载。"""
import argparse
import hashlib
import json
from pathlib import Path
import re
import subprocess
import time
import xml.etree.ElementTree as ET

from build_board_reference import tool_environment
from prepare_board import ROOT, E


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--efinity', type=Path, required=True)
    parser.add_argument('--project-dir', type=Path, default=ROOT/'build/board_source')
    parser.add_argument('--jtag-hz', type=float, help='覆盖板级配置中的JTAG时钟上限')
    args = parser.parse_args()
    if args.jtag_hz is not None and not (0 < args.jtag_hz < float('inf')):
        parser.error('JTAG频率必须为有限正数')
    out = args.project_dir.resolve()
    if not out.is_relative_to((ROOT/'build').resolve()):
        parser.error('仅允许处理Engine/build内的生成工程')
    home = args.efinity.resolve()
    manifest = json.loads((out/'manifest.json').read_text(encoding='utf-8'))
    jtag_hz = args.jtag_hz if args.jtag_hz is not None else manifest['profile'].get('jtag_hz')
    if jtag_hz is not None and not (0 < jtag_hz < float('inf')):
        raise ValueError('板级配置的JTAG频率必须为有限正数')
    changed = [p for p, digest in manifest['source_sha256'].items()
               if hashlib.sha256(Path(p).read_bytes()).hexdigest() != digest]
    if changed:
        raise RuntimeError('源文件已变化，请先重新运行prepare_board.py：'+', '.join(changed))
    command = [str(home/'python311/bin/python.exe'), str(home/'scripts/efx_run.py'),
               str(out/'ti60_board_top.xml'), '--prj', '--flow', 'interface',
               '--output_dir', str(out), '--work_dir', str(out/'work_interface'), '--timeout', '120']
    start = time.monotonic()
    with (out/'interface_console.log').open('w', encoding='utf-8') as log:
        result = subprocess.run(command, cwd=out, env=tool_environment(home),
                                stdout=log, stderr=subprocess.STDOUT)
    (out/'interface_summary.json').write_text(json.dumps(dict(command=command,
        exit_code=result.returncode, elapsed_seconds=round(time.monotonic()-start, 2)), indent=2)+'\n', encoding='utf-8')
    if result.returncode:
        raise RuntimeError('接口生成失败，见interface_console.log')

    template = out/'ti60_board_top.pt.sdc'
    lines = template.read_text(encoding='utf-8').splitlines()
    active = []
    unresolved = []
    clocks = {}
    user_io_templates = []
    for line in lines:
        line = line.strip()
        if line.startswith('#'):
            if re.match(r'#\s*set_(input|output)_delay\b', line):
                user_io_templates.append(line)
            continue
        if not line:
            continue
        match = re.match(r'create_clock\b.*?-name\s+(\S+)', line)
        if match:
            name = match[1]
            if name == 'clk_25m':
                line = 'create_clock -name clk_25m -period 40.000 [get_ports {clk_25m}]'
            if name in clocks:
                raise RuntimeError('模板时钟重名：'+name)
            clocks[name] = line
        if re.search(r'<[^>]+>', line):
            unresolved.append(line)
        active.append(line)
    if 'clk_25m' not in clocks:
        raise RuntimeError('接口模板缺少板端25 MHz输入时钟')
    if jtag_hz is not None:
        if 'jtag_tck' in clocks:
            raise RuntimeError('JTAG时钟已由接口定义，请检查配置')
        line = f'create_clock -name jtag_tck -period {1e9/jtag_hz:.9f} [get_ports {{jtag_tck}}]'
        clocks['jtag_tck'] = line
        active.insert(0, line)
    references = set(re.findall(r'-clock\s+(\w+)', '\n'.join(active)))
    missing = sorted(references-set(clocks))
    blockers = []
    if manifest['unassigned_button_bits']:
        blockers.append('控制器引脚/电平未配置：'+str(manifest['unassigned_button_bits']))
    if missing:
        blockers.append('接口延迟引用的时钟尚未定义：'+', '.join(missing))
    if unresolved:
        blockers.append('有效约束仍含占位符')
    blockers += ['异步输入、外部IO延迟和CDC路径尚未完成映射后审查',
                 'HDMI/DDR相邻引脚噪声警告需硬件确认']
    target = out/'board_timing.sdc'
    target.write_text('# Generated from the current interface template; not a timing sign-off.\n'
        '# PLL periods/phases and synchronized IO delays retain vendor values.\n'
        '# clk_25m is the physical 25 MHz oscillator. No blanket CDC exceptions.\n'
        +'\n'.join(active)+'\n\n# External IO templates still require board-specific constraints:\n'
        +'\n'.join(user_io_templates)+'\n', encoding='utf-8')
    project = ET.parse(out/'ti60_board_top.xml')
    constraint = project.getroot().find(E('constraint_info'))
    for node in list(constraint.findall(E('sdc_file'))):
        constraint.remove(node)
    # Efinity XSD requires all sdc_file nodes before inter_file.
    constraint.insert(0, ET.Element(E('sdc_file'), name='board_timing.sdc'))
    ET.register_namespace('efx', 'http://www.efinixinc.com/enf_proj')
    project.write(out/'ti60_board_top.xml', encoding='utf-8', xml_declaration=True)
    summary = dict(status='DRAFT_CONSTRAINTS', interface_pass=True, route_ready=False,
        clocks=clocks, jtag_hz=jtag_hz, missing_clocks=missing,
        active_placeholders=unresolved, external_io_templates=user_io_templates, blockers=blockers,
        source_sha256={str(p): hashlib.sha256(p.read_bytes()).hexdigest()
                       for p in (template, target, Path(__file__), out/'ti60_board_top.xml')})
    (out/'timing_summary.json').write_text(json.dumps(summary, ensure_ascii=False, indent=2)+'\n', encoding='utf-8')
    manifest.update(interface_checked=True, timing_constraints_complete=False,
                    timing_evidence='timing_summary.json', pending=blockers)
    (out/'manifest.json').write_text(json.dumps(manifest, ensure_ascii=False, indent=2)+'\n', encoding='utf-8')
    print(f'接口通过；已整理{len(clocks)}个时钟，缺少时钟：{missing}；未布局布线。')


if __name__ == '__main__':
    main()
