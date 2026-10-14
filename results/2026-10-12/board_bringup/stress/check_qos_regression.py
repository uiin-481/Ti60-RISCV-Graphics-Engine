"""Compare the same stalled-write/urgent-read stimulus against both RTL versions."""
from pathlib import Path
import os
import subprocess

base = Path(__file__).resolve().parent
root = base.parents[3]
env = dict(os.environ, LM_LICENSE_FILE='C:/modeltech64_2020.4/LICENSE.TXT')
bin_dir = Path('C:/modeltech64_2020.4/win64')
for name, rtl in [('before', base / 'qos_before/axi_ddr_shared.v'),
                  ('pending_only', base / 'qos_after/pending_only_failure/axi_ddr_shared.v'),
                  ('inflight_only', base / 'qos_after/inflight_only.v'),
                  ('after', root / 'rtl/bus/axi_ddr_shared.v')]:
    out = base / ('qos_regression_' + name)
    out.mkdir(exist_ok=True)
    def run(tool, args):
        result = subprocess.run([str(bin_dir / (tool+'.exe')), *args], cwd=out,
                                env=env, text=True, stdout=subprocess.PIPE,
                                stderr=subprocess.STDOUT, timeout=60)
        (out / (tool+'.log')).write_text(result.stdout)
        return result
    if not (out/'work').exists():
        assert run('vlib', ['work']).returncode == 0
    assert run('vmap', ['-c']).returncode == 0
    assert run('vlog', ['-sv', '+incdir+'+str(root/'sim'), str(rtl),
                       str(root/'sim/axi128_memory.sv'),
                       str(root/'sim/axi_urgent_direction_tb.sv')]).returncode == 0
    result = run('vsim', ['-c', '-onfinish', 'exit', 'work.axi_urgent_direction_tb',
                           '-do', 'run -all; quit -force'])
    if name == 'before':
        assert 'urgent read blocked by write direction' in result.stdout
        print('ORIGINAL_QOS_FAILURE_REPRODUCED')
    elif name == 'pending_only':
        assert 'new write issued before urgent read completed' in result.stdout
        print('PENDING_ONLY_QOS_FAILURE_REPRODUCED')
    elif name == 'inflight_only':
        assert 'new write issued in urgent prefetch gap' in result.stdout
        print('INFLIGHT_ONLY_QOS_FAILURE_REPRODUCED')
    else:
        assert 'URGENT_DIRECTION_PASS' in result.stdout and '** Fatal:' not in result.stdout
        print('FIXED_QOS_REGRESSION_PASS')
