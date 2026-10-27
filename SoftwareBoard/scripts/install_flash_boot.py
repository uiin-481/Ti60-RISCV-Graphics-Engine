"""把加速板已编译的 Flash 启动程序装入软件板的四个启动 RAM 文件。

两块板 CPU、SPI Flash 与应用入口相同，启动程序直接复用 Engine/build/flash_boot
的产物（先用 Engine/scripts/build_flash_boot.py 生成）。装入后需重新编译位流。
Flash 无有效应用时停在 0x50 的等待循环，JTAG 加载仍可用；Flash 有应用时 CPU
会直接运行它，此时 load_board.py 的启动检查不再通过。
"""
import hashlib
import json
from pathlib import Path

ROOT=Path(__file__).resolve().parents[1]
ENGINE=ROOT.parent/'Engine'

def main():
    summary=json.loads((ENGINE/'build/flash_boot/summary.json').read_text(encoding='utf-8'))
    boot=ENGINE/'build/flash_boot/flash_boot.bin'
    for name,expected in summary['source_sha256'].items():
        if hashlib.sha256(Path(name).read_bytes()).hexdigest()!=expected:
            raise RuntimeError('Flash 启动程序源文件已变，请先重新编译：'+name)
    if hashlib.sha256(boot.read_bytes()).hexdigest()!=summary['output_sha256'][str(boot)]:
        raise RuntimeError('flash_boot.bin 与编译记录不符')
    data=boot.read_bytes()
    lanes=[ROOT/f'EfxSapphireSoc.v_toplevel_system_ramA_logic_ram_symbol{i}.bin' for i in range(4)]
    ram_size=len(lanes[0].read_text().splitlines())*4
    if ram_size!=summary['ram_bytes'] or len(data)>4096-512:
        raise RuntimeError('启动 RAM 容量或启动程序大小不符')
    image=data.ljust(ram_size,b'\0')
    for lane,path in enumerate(lanes):
        path.write_text('\n'.join(f'{b:08b}' for b in image[lane::4])+'\n',encoding='ascii')
    print(f'FLASH_BOOT_INSTALLED {len(data)} bytes into {ram_size} RAM bytes')

if __name__=='__main__':main()
