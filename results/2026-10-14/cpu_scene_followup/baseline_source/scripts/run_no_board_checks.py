"""顺序重跑无板软件/RTL验证；需要已构建的两份仿真固件。"""
import subprocess
import sys
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]
def main():
    commands=[('simulate_copy.py',[]),('simulate_scene.py',[]),('simulate_scene.py',['--tile-size','64']),
        ('simulate_shared_axi.py',[]),('simulate_display.py',[]),('simulate_display_apb.py',[]),
        ('simulate_display_cdc.py',[]),('simulate_control.py',['cache']),('simulate_control.py',['platform']),
        ('check_game.py',[]),('simulate_application.py',['--app','soc_game_live']),
        ('simulate_application.py',['--app','soc_render_benchmark']),('simulate_render_stress.py',[]),
        ('simulate_render_stress.py',['--profile','expanded']),('simulate_render_stress.py',['--profile','native']),('run_checks.py',[])]
    for script,args in commands:
        print(f'Running {script} {" ".join(args)}',flush=True)
        subprocess.run([sys.executable,'-X','utf8',str(ROOT/'scripts'/script),*args],cwd=ROOT,check=True)
    print('NO_BOARD_CHECKS_PASS; run verify_delivery.py after the clean rebuild',flush=True)
if __name__=='__main__':main()
