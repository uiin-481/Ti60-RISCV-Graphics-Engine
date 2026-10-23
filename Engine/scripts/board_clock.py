"""System PLL: 3 GHz, fixed 100 MHz DDR/feedback and 37.5 MHz video reference."""
from fractions import Fraction
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]


def core_frequency(profile=None):
    if profile is None:
        profile = json.loads((ROOT / 'board/ti60f225/board.json').read_text(encoding='utf-8'))
    divider = profile['core_clock_divider']
    if not isinstance(divider, int) or not 3 <= divider <= 256:
        raise ValueError('Core PLL output divider must be an integer from 3 to 256')
    return Fraction(3_000_000_000, divider)


def core_clock_hz(profile=None):
    # Hardware/software counters use integer Hz; rounding is at most 0.5 Hz.
    return round(core_frequency(profile))


def cpu_frequency(profile=None):
    if profile is None:
        profile = json.loads((ROOT / 'board/ti60f225/board.json').read_text(encoding='utf-8'))
    divider=profile['cpu_clock_divider']
    if not isinstance(divider,int) or not 3<=divider<=256:
        raise ValueError('CPU PLL output divider must be an integer from 3 to 256')
    return Fraction(3_000_000_000,divider)


def cpu_clock_hz(profile=None):
    return round(cpu_frequency(profile))
