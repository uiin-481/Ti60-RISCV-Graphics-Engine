"""Build the CPU-only renderer with the same Sapphire BSP/compiler flags."""
from pathlib import Path
import subprocess,sys
if __name__=='__main__':
    builder=Path(__file__).resolve().parents[2]/'Engine/scripts/build_platform_software.py'
    raise SystemExit(subprocess.call([sys.executable,str(builder),'--app','software_board',*sys.argv[1:]]))
