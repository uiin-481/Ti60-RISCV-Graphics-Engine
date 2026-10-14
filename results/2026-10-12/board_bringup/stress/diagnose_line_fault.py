"""Read and decode the hardware-latched first scanout failure; no reconfiguration."""
import json
from pathlib import Path
import re
import subprocess
import sys

base = Path(__file__).resolve().parent
rpc = base.parent / 'openocd_rpc.py'
tcl = f'source {(base / "capture_line_fault.tcl").as_posix()}; engine_capture_line_fault'
run = subprocess.run([sys.executable, str(rpc), tcl], text=True, stdout=subprocess.PIPE,
                     stderr=subprocess.STDOUT, check=True, timeout=60)
(base / 'qos_after/first_line_fault.log').write_text(run.stdout)
print(run.stdout)
def values(label):
    return [int(value, 16) for value in re.search(label + r' = ([^\r\n]+)', run.stdout).group(1).split()]
scan, fetch, dma, frame = values('FIRST_LINE_FAULT')
result = dict(frame_id=hex(frame), x=scan & 0xfff, y=(scan >> 12) & 0xfff,
              urgent=(scan >> 24) & 1, line_valid=(scan >> 25) & 3,
              next_line_ready=(scan >> 27) & 1, current_line_ready=(scan >> 28) & 1,
              flushing=(scan >> 29) & 1, dma_state=scan >> 30,
              fetch_row=(fetch >> 12) & 0xfff, word_offset=fetch & 0xfff,
              burst_beats=(dma >> 21) & 31, received=(dma >> 16) & 31,
              dma_age_pixel_cycles=dma & 0xffff, dma_age_us=(dma & 0xffff) / 74.25,
              display_counts=values('DISPLAY_COUNTS'), frame_header=values('FRAME_HEADER'))
(base / 'qos_after/first_line_fault.json').write_text(json.dumps(result, indent=2)+'\n')
print(json.dumps(result, indent=2))
