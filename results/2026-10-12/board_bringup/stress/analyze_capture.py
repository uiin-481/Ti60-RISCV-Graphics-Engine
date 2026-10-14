"""Summarize physical frame records captured through OpenOCD; no device access."""
import json
import struct
from pathlib import Path

base = Path(__file__).resolve().parent
data = (base / 'frame_records.bin').read_bytes()
magic, size, capacity, latest, core_hz, width, height, pixel_hz = struct.unpack_from('<8I', data)
assert (magic, size, capacity) == (0x46524D35, 232, 2048)
first = max(1, latest - capacity + 1)
rows = []
missing = []
for serial in range(first, latest + 1):
    offset = 64 + ((serial - 1) % capacity) * size
    if offset + size > len(data):
        missing.append(serial)
        continue
    row = struct.unpack_from('<54I2Q', data, offset)
    if row[0] != serial:
        missing.append(serial)
        continue
    rows.append(row)
assert rows, 'No valid frame records'
summary = {
    'scope': 'Physical stress frame records; CPU halted after capture',
    'resolution': [width, height], 'core_clock_hz': core_hz, 'pixel_clock_hz': pixel_hz,
    'latest_serial': latest, 'captured_frames': len(rows), 'missing_serials': missing,
    'instance_count_min': min(r[3] for r in rows),
    'instance_count_max': max(r[3] for r in rows),
    'deadline_misses': sum(bool(r[15]) for r in rows),
    'repeat_frames_last': rows[-1][19], 'underflow_frames_last': rows[-1][20],
    'read_errors_last': rows[-1][21],
    'render_fps': len(rows) * core_hz / sum(r[11] for r in rows),
}
if len(rows) > 1 and rows[-1][55] > rows[0][55]:
    summary['present_fps'] = (len(rows) - 1) * pixel_hz / (rows[-1][55] - rows[0][55])
(base / 'capture_summary.json').write_text(json.dumps(summary, indent=2) + '\n')
print(json.dumps(summary, indent=2))
