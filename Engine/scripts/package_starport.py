"""Prepare the tested PC game, FPGA Flash images and ESP32 firmware together."""
import argparse
import hashlib
import json
from pathlib import Path
import shutil

ROOT=Path(__file__).resolve().parents[1]
def digest(path): return hashlib.sha256(path.read_bytes()).hexdigest()

def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--output',type=Path,default=ROOT/'build/starport_release')
    args=p.parse_args();out=args.output.resolve()
    pc=ROOT/'build/starport_pc';flash=ROOT/'build/flash/soc_controller'
    esp=ROOT.parent/'ESP32S3/.pio/build/esp32s3_supermini'
    manifest=json.loads((flash/'manifest.json').read_text(encoding='utf-8'))
    for name,h in manifest['source_sha256'].items(): assert digest(Path(name))==h,name
    for name,h in manifest['output_sha256'].items(): assert digest(flash/name)==h,name
    assert digest(pc/'starport.spak')==digest(flash/'starport.spak')
    out.mkdir(parents=True,exist_ok=True)
    for directory in ('Windows','FPGA','ESP32','Preview'): (out/directory).mkdir(exist_ok=True)
    for name in ('starport_game.exe','starport.spak'):
        target=out/'Windows'/name
        if not target.exists() or digest(target)!=digest(pc/name): shutil.copy2(pc/name,target)
    for name in ('ti60_board_top.hex','ti60_board_top.bit','application.hex','starport_assets.hex','manifest.json'):
        shutil.copy2(flash/name,out/'FPGA'/name)
    for name in ('firmware.bin','bootloader.bin','partitions.bin'):shutil.copy2(esp/name,out/'ESP32'/name)
    boot=Path.home()/'.platformio/packages/framework-arduinoespressif32/tools/partitions/boot_app0.bin'
    shutil.copy2(boot,out/'ESP32/boot_app0.bin')
    shutil.copy2(ROOT.parent/'ESP32S3/partitions.csv',out/'ESP32/partitions.csv')
    frames=ROOT/'build/starport_integration/frames'
    for name in ('title','battle','upgrade','boss_phase3','victory'):
        shutil.copy2(frames/(name+'.png'),out/'Preview'/(name+'.png'))
    board=ROOT/'build/starport_integration/board/endgame_final/boss_pixels.png'
    shutil.copy2(board,out/'Preview/fpga_boss_readback.png')
    shutil.copy2(ROOT/'results/2026-10-22/starport/summary.json',out/'验收记录.json')
    shutil.copy2(ROOT/'results/2026-10-22/starport_console/summary.json',out/'指令功能验收.json')
    (out/'Windows/开始游戏.cmd').write_text('@echo off\ncd /d "%~dp0"\nstart "" "%~dp0starport_game.exe"\n',encoding='ascii')
    (out/'使用说明.txt').write_text('''Starport 成品

Windows：打开 Windows/starport_game.exe，或双击“开始游戏.cmd”。
保持 starport.spak 与 EXE 在同一目录；运行时无需 Python 或编译器。
Enter 开始/确认，WASD/方向键移动，Shift 冲刺，Space 爆发，P 暂停，Esc 取消暂停。
R 在结算后返回标题，F11 全屏。普通敌人上限 96，保留完整武器升级和五分钟终局 Boss。

FPGA：当前加速板已经写入并读回验证本版本，正常启动进入标题。
重新固化时按 manifest.json：ti60_board_top.hex -> 0，application.hex -> 0x380000，
starport_assets.hex -> 0x400000。使用 Efinity 的 Ti60 JTAG Flash 桥接流程。
电脑控制台仍通过 Engine/web/controller/启动控制台.cmd 打开，连接加速板 UART。
选择 Starport 页面，在“游戏指令”中直接选择刷怪、无敌、武器、升级、进化或 Boss 操作后执行。
敌人数和升级级数也可直接选择，无需输入英文指令。执行是否成功以该区的 FPGA 回包为准。
Xbox：A 确认，B 取消暂停，X 爆发，Y 冲刺，Menu 暂停，View 结算后重开。

ESP32：已编译控制固件，尚未连接实物烧录。推荐在相邻 ESP32S3 工程执行
pio run -t upload --upload-port <ESP32 实际串口>。
随包镜像地址：bootloader.bin 0x0，partitions.bin 0x8000，boot_app0.bin 0xe000，firmware.bin 0x10000。

Preview：PC 参考画面，以及 fpga_boss_readback.png（真实 FPGA 帧缓冲读回）。
验收：51 项回归、7200 步核心对照、完整五分钟模拟流程、串口端到端检查，
两个完整 FPGA 画面各 518400 像素与标量参考一致。Boss 实机验收使用临时 RAM 测试设置，
结束后已清除并返回正常标题；未把人工断电重启或 ESP32 无线链路写成已验证。
详见 Engine/docs/starport.md 和 Engine/results/2026-10-22/starport/summary.json。
“验收记录.json”为原游戏移植记录；“指令功能验收.json”记录此次新增控制功能和当前固件哈希。
''',encoding='utf-8-sig')
    files={str(f.relative_to(out)).replace('\\','/'):digest(f) for f in out.rglob('*') if f.is_file() and f.name!='SHA256.json'}
    (out/'SHA256.json').write_text(json.dumps(files,indent=2)+'\n',encoding='utf-8')
    print('STARPORT_RELEASE_READY',out)

if __name__=='__main__':main()
