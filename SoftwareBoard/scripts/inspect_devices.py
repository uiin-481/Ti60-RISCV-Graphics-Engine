"""Read-only enumeration of attached Efinity programming interfaces."""
from pathlib import Path
import subprocess,sys
ROOT=Path(__file__).resolve().parents[2]
sys.path.insert(0,str(ROOT/'Engine/scripts'))
from build_board_reference import tool_environment
if __name__=='__main__':
    home=Path('E:/Efinity/2026.1');env=tool_environment(home)
    env['PYTHONPATH']=str(home/'pgm/bin')+';'+str(home/'debugger/bin')
    raise SystemExit(subprocess.call([str(home/'python311/bin/python.exe'),str(home/'pgm/bin/efx_pgm/ftdi_program.py'),'--list_usb'],env=env))
