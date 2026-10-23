"""一次游戏行为/记录回放检查，并为实际CPU连续四帧生成独立像素参考。"""
import hashlib
import json
from pathlib import Path
import shutil
import struct
import subprocess
import sys

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "tools"))
from reference_renderer import Surface, draw, write_ppm


def main():
    out = ROOT / "build/game_replay"
    out.mkdir(parents=True, exist_ok=True)
    (out / "summary.json").write_text('{"status":"RUNNING"}')
    sources = sorted((ROOT / "software/game").glob("*.c"))
    headers = sorted((ROOT / "software/include").glob("*.h"))
    inputs = sources + headers + [ROOT / "software/tests/game_checks.c", ROOT / "tools/game_replay_host.c",
        ROOT / "tools/reference_renderer.py", ROOT / "software/include/scene.h", ROOT / "software/include/engine.h",
        ROOT / "software/include/engine_regs.h", Path(__file__).resolve()]
    inputs += [ROOT / "software/tests/runtime_checks.c", ROOT / "software/apps/game_runtime.c",
               ROOT / "software/drivers/gamepad_serial.c",
               ROOT / "software/apps/game_runtime.h", ROOT / "software/drivers/scene_bins.c",
               *sorted((ROOT / "software/tests/runtime_stubs").glob("*.h"))]
    hashes = {str(p): hashlib.sha256(p.read_bytes()).hexdigest() for p in inputs}
    cc = shutil.which("gcc")
    if not cc:
        raise RuntimeError("需要本机GCC")
    commands = []

    def run(args):
        r = subprocess.run(list(map(str, args)), capture_output=True, text=True, timeout=60)
        commands.append(dict(command=list(map(str, args)), output=r.stdout + r.stderr))
        if r.returncode:
            raise RuntimeError(r.stdout + r.stderr)
        return r.stdout.strip()

    try:
        flags = [cc, "-std=c11", "-O2", "-Wall", "-Wextra", "-Werror", "-I", ROOT / "software/include"]
        flags += [ROOT / "software/drivers/gamepad_serial.c"]
        checks = out / "game_checks.exe"
        run([*flags, *sources, ROOT / "software/tests/game_checks.c", "-o", checks])
        result = run([checks])
        print(result, flush=True)
        runtime = out / "runtime_checks.exe"
        run([*flags, "-I", ROOT / "software/tests/runtime_stubs", *sources,
             ROOT / "software/drivers/scene_bins.c", ROOT / "software/tests/runtime_checks.c", "-o", runtime])
        runtime_result = run([runtime])
        print(runtime_result, flush=True)
        controls_result = run([runtime,"controls"])
        print(controls_result, flush=True)
        serial_result = run([runtime,"serial"])
        print(serial_result, flush=True)
        interpolation_result = run([runtime,"interpolate"])
        print(interpolation_result, flush=True)
        stress_runtime = out / "runtime_stress_checks.exe"
        run([*flags,"-DSTRESS_COUNT=2048", "-I", ROOT / "software/tests/runtime_stubs", *sources,
             ROOT / "software/drivers/scene_bins.c", ROOT / "software/tests/runtime_checks.c", "-o", stress_runtime])
        stress_result = run([stress_runtime,"stress"])
        print(stress_result, flush=True)
        scaled_results = {}
        for stress in (False, True):
            scaled = out / ("runtime_scaled_stress.exe" if stress else "runtime_scaled.exe")
            run([*flags, "-DRENDER_SCALE=4", * (["-DSTRESS_COUNT=2048"] if stress else []),
                 "-I", ROOT / "software/tests/runtime_stubs", *sources,
                 ROOT / "software/drivers/scene_bins.c", ROOT / "software/tests/runtime_checks.c", "-o", scaled])
            for mode in (["stress"] if stress else ["predict", "interpolate"]):
                scaled_results[mode] = run([scaled, mode])
                print("SCALED_" + mode.upper() + " " + scaled_results[mode], flush=True)
        dense_runtime = out / "runtime_dense_checks.exe"
        run([*flags,"-DGAME_GOD_MODE=1","-DGAME_BULLET_DENSITY=400", "-I", ROOT / "software/tests/runtime_stubs", *sources,
             ROOT / "software/drivers/scene_bins.c", ROOT / "software/tests/runtime_checks.c", "-o", dense_runtime])
        dense_result = run([dense_runtime,"controls"])
        print(dense_result, flush=True)
        host = out / "game_replay_host.exe"
        run([*flags, *sources, ROOT / "tools/game_replay_host.c", "-o", host])
        record, replay = out / "record", out / "replay"
        record.mkdir(exist_ok=True); replay.mkdir(exist_ok=True)
        recording = out / "demo.gmr"
        first = run([host, "record", recording, record])
        second = run([host, "replay", recording, replay])
        assert first == second
        assert (record / "state.csv").read_bytes() == (replay / "state.csv").read_bytes()
        frames, expected = [], []
        for tick in [1, 2, 3, 4, 360]:
            packet = (record / f"frame_{tick}.scene").read_bytes()
            assert packet == (replay / f"frame_{tick}.scene").read_bytes()
            magic, scale, na, ni, size, state_hash, logic = struct.unpack_from("<4s6I", packet)
            assert magic == b"GSC1" and na > 0 and scale in (1, 4)
            width, height = 1280 // scale, 720 // scale
            offset = 28
            assets = [struct.unpack_from("<IIHHHBBIIII", packet, offset + i * 32) for i in range(na)]
            offset += na * 32
            instances = [struct.unpack_from("<hhHBBII", packet, offset + i * 16) for i in range(ni)]
            offset += ni * 16
            assert len(packet) == offset + size
            pixels = bytearray(packet[offset:])
            frame = bytearray(width * height * 2)
            dst = Surface(frame, width, height, width * 2)
            draw(dst, dict(op="fill", width=width, height=height, color=0x0841))
            for x, y, asset, alpha, flags, order, handle in instances:
                address, stride, w, h, key, mode, default_alpha, *_ = assets[asset]
                draw(dst, dict(op=("copy", "key", "alpha", "alpha")[mode], x=x, y=y,
                    width=w, height=h, key=key, use_key=mode==3, alpha=alpha if flags&1 else default_alpha),
                    Surface(pixels, w, h, stride, address - 0x100000))
            if tick <= 4:
                expected.extend(f"{v[0]:04x}" for v in struct.iter_unpack("<H", frame))
                frames.append(dict(input_tick=tick, logic_tick=logic, state_hash=state_hash,
                                   instances=ni, sha256=hashlib.sha256(frame).hexdigest()))
                (out / f"frame_{tick}.bin").write_bytes(frame)
            else:
                write_ppm(dst, out / "preview_reference.ppm")
        (out / "expected_game.mem").write_text("\n".join(expected) + "\n", encoding="ascii")
        (out / "expected_hash.mem").write_text("\n".join(f'{f["state_hash"]:08x}' for f in frames)+"\n", encoding="ascii")
        for name, digest in hashes.items():
            assert hashlib.sha256(Path(name).read_bytes()).hexdigest() == digest, name
        summary = dict(status="PASS", hardware_tested=False, core=result, runtime=runtime_result, controls=controls_result, interpolation=interpolation_result, stress_2048=stress_result, scaled_runtime=scaled_results, dense_god_controls=dense_result, replay=first, frames=frames,
            source_sha256=hashes, recording_sha256=hashlib.sha256(recording.read_bytes()).hexdigest(),
            expected_sha256={name: hashlib.sha256((out/name).read_bytes()).hexdigest()
                             for name in ["expected_game.mem", "expected_hash.mem"]},
            scope="同一C核心录制/回放1800个输入tick；四帧仅为独立像素期望，FPGA执行结果另由simulate_soc检查")
        (out / "summary.json").write_text(json.dumps(summary, ensure_ascii=False, indent=2), encoding="utf-8")
        print(first)
    finally:
        (out / "commands.json").write_text(json.dumps(commands, ensure_ascii=False, indent=2), encoding="utf-8")


if __name__ == "__main__":
    main()
