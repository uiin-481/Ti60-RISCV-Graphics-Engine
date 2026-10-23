"""Exercise stale-source rejection using the real board builder and tiny projects."""
import importlib.util
import json
from pathlib import Path
import tempfile
import unittest
from unittest.mock import patch


SCRIPT = Path(__file__).resolve().parents[1] / 'scripts/build_board.py'
import sys
sys.path.insert(0, str(SCRIPT.parent))
spec = importlib.util.spec_from_file_location('board_builder_checks', SCRIPT)
builder = importlib.util.module_from_spec(spec)
spec.loader.exec_module(builder)


class BoardBuildChecks(unittest.TestCase):
    def setUp(self):
        self.temp = tempfile.TemporaryDirectory()
        self.addCleanup(self.temp.cleanup)
        self.root = Path(self.temp.name) / 'SoftwareBoard'
        self.root.mkdir()
        self.header = self.root.parent / 'Engine/rtl/include/shared.vh'
        self.header.parent.mkdir(parents=True)
        self.header.write_text('`define WIDTH 8\n')
        (self.root / 'top.v').write_text('`include "shared.vh"\nmodule top; endmodule\n')
        (self.root / 'timing.sdc').write_text('create_clock -period 5 clk\n')
        (self.root / 'ti60_board_top.peri.xml').write_text('<peripheral><pin name="clk"/></peripheral>')
        (self.root / 'ti60_board_top.xml').write_text('''<project>
          <design_info><design_file name="top.v"/></design_info>
          <constraint_info><sdc_file name="timing.sdc"/></constraint_info>
          <synthesis><param name="include" value="../Engine/rtl/include"/></synthesis>
        </project>''')
        self.output = self.root / 'build/board'
        self.output.mkdir(parents=True)
        self.root_patch = patch.object(builder, 'ROOT', self.root)
        self.root_patch.start()
        self.addCleanup(self.root_patch.stop)

    def record(self, phase, names):
        outputs = {}
        for name in names:
            path = self.output / ('ti60_board_top.' + name)
            path.write_text('generated ' + name)
            outputs[str(path)] = builder.hashlib.sha256(path.read_bytes()).hexdigest()
        record = dict(status='PASS', source_sha256=builder.source_hashes(), output_sha256=outputs,
                      project_configuration=builder.project_configuration())
        (self.output / (phase + '_summary.json')).write_text(json.dumps(record))

    def prepare_map(self):
        self.record('interface', ['pt.rpt', 'pt.sdc', 'peri.pbn', 'interface.csv'])
        self.record('map', ['map.v', 'map.rpt', 'vdb'])

    def prepare_pnr(self):
        self.prepare_map()
        self.record('pnr', ['timing.rpt', 'place.rpt', 'route.rpt', 'place', 'troutingtraces', 'netlist'])
        path = self.output / 'pnr_summary.json'
        record = json.loads(path.read_text())
        record['timing'] = {'passed': True}
        lbf = self.output / 'work_pnr/ti60_board_top.lbf'
        lbf.parent.mkdir(); lbf.write_text('current routed circuit')
        record['output_sha256'][str(lbf)] = builder.hashlib.sha256(lbf.read_bytes()).hexdigest()
        lpf = self.output / 'ti60_board_top.lpf'
        option = self.output / 'ti60_board_top_or.ini'
        lpf.write_text('current peripheral configuration')
        option.write_text('enable_remote_update=off')
        record['input_artifact_sha256'] = {
            str(p): builder.hashlib.sha256(p.read_bytes()).hexdigest()
            for p in (self.output / 'ti60_board_top.interface.csv', lpf, option)
        }
        path.write_text(json.dumps(record))
        return lpf, option

    def test_external_include_is_hashed(self):
        before = builder.source_hashes()
        self.header.write_text('`define WIDTH 16\n')
        self.assertNotEqual(before, builder.source_hashes())

    def test_pnr_rejects_changed_rtl_before_running_tool(self):
        self.prepare_map()
        (self.root / 'top.v').write_text('module top; wire changed; endmodule\n')
        with patch.object(sys, 'argv', ['build_board.py', '--efinity', str(self.root), '--flow', 'pnr']):
            with patch.object(builder.subprocess, 'run') as run:
                with self.assertRaisesRegex(RuntimeError, 'map'):
                    builder.main()
                run.assert_not_called()

    def test_pnr_rejects_modified_netlist(self):
        self.prepare_map()
        (self.output / 'ti60_board_top.vdb').write_text('different synthesis output')
        with patch.object(sys, 'argv', ['build_board.py', '--efinity', str(self.root), '--flow', 'pnr']):
            with patch.object(builder.subprocess, 'run') as run:
                with self.assertRaisesRegex(RuntimeError, 'output'):
                    builder.main()
                run.assert_not_called()

    def test_map_rejects_changed_pins(self):
        self.prepare_map()
        (self.root / 'ti60_board_top.peri.xml').write_text('<peripheral><pin name="other"/></peripheral>')
        with patch.object(sys, 'argv', ['build_board.py', '--efinity', str(self.root), '--flow', 'map']):
            with patch.object(builder.subprocess, 'run') as run:
                with self.assertRaisesRegex(RuntimeError, 'interface'):
                    builder.main()
                run.assert_not_called()

    def test_new_post_map_constraints_are_allowed(self):
        self.prepare_map()
        (self.root / 'timing.sdc').write_text('create_clock -period 4 clk\n')
        # Constraints are generated from mapped endpoints before PNR.
        builder.verify_prerequisites('pnr', self.output, builder.source_hashes())

    def test_map_accepts_project_xml_formatting_changes(self):
        self.prepare_map()
        project = self.root / 'ti60_board_top.xml'
        project.write_text(project.read_text().replace('><', '>\n<').replace('  ', '    '))
        builder.verify_prerequisites('map', self.output, builder.source_hashes())

    def test_map_rejects_project_configuration_changes(self):
        self.prepare_map()
        project = self.root / 'ti60_board_top.xml'
        project.write_text(project.read_text().replace('<project>', '<project name="different_device">'))
        with self.assertRaisesRegex(RuntimeError, 'interface'):
            builder.verify_prerequisites('map', self.output, builder.source_hashes())

    def test_pgm_accepts_unchanged_peripheral_inputs_bound_to_pnr(self):
        self.prepare_pnr()
        builder.verify_prerequisites('pgm', self.output, builder.source_hashes())

    def test_pgm_rejects_changed_peripheral_inputs_after_pnr(self):
        # efx_run_pgm.py automatically reads both LPF and option-register INI,
        # independently of the routed LBF. A valid LBF hash alone is insufficient.
        for path in self.prepare_pnr():
            with self.subTest(input=path.name):
                original = path.read_bytes()
                path.write_bytes(b'different bitstream peripheral settings')
                with self.assertRaises(RuntimeError):
                    builder.verify_prerequisites('pgm', self.output, builder.source_hashes())
                path.write_bytes(original)


if __name__ == '__main__':
    unittest.main()
