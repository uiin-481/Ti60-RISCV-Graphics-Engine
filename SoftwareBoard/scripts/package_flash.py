"""打包软件板当前位流与固件，供独立上电启动。

镜像布局与加速板相同：Flash 0 为 FPGA 位流，0x380000 为“小端 4 字节长度 + 固件 BIN”，
启动 RAM 中的 Flash 启动程序（install_flash_boot.py 装入）把固件拷到 DDR 0x1000 运行。
软件板没有资源包。输出格式可直接交给 Engine/scripts/program_starport_flash.py 写入。
"""
import argparse
import hashlib
import json
import shutil
import struct
from pathlib import Path

ROOT=Path(__file__).resolve().parents[1]
ENGINE=ROOT.parent/'Engine'
APPLICATION_FLASH=0x380000
FLASH_BYTES=8*1024*1024

def digest(path):return hashlib.sha256(Path(path).read_bytes()).hexdigest()
def verify(entries):
    for name,expected in entries.items():
        if digest(name)!=expected:raise RuntimeError('输入或输出已变，请重新编译：'+name)

def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--output',type=Path,default=ROOT/'build/flash/software_board')
    args=parser.parse_args()
    board=ROOT/'build/board';firmware=ROOT/'build/download/software_board'
    pnr=json.loads((board/'pnr_summary.json').read_text(encoding='utf-8'))
    pgm=json.loads((board/'pgm_summary.json').read_text(encoding='utf-8'))
    boot=json.loads((ENGINE/'build/flash_boot/summary.json').read_text(encoding='utf-8'))
    fw=json.loads((firmware/'manifest.json').read_text(encoding='utf-8'))
    if pnr['status']!='PASS' or not pnr['timing']['passed'] or pgm['status']!='PASS':
        raise RuntimeError('当前位流须通过时序与生成')
    if pnr['source_sha256']!=pgm['source_sha256']:raise RuntimeError('PNR 与位流的源文件不一致')
    verify(pnr['source_sha256']);verify(pnr['output_sha256']);verify(pgm['output_sha256'])
    verify(boot['source_sha256'])
    verify(fw['firmware_source']['source_sha256'])
    verify({str(firmware/p):h for p,h in fw['sha256'].items()})
    # 位流必须是装入 Flash 启动程序后编译的：启动 RAM 文件与启动程序镜像一致。
    lanes=[ROOT/f'EfxSapphireSoc.v_toplevel_system_ramA_logic_ram_symbol{i}.bin' for i in range(4)]
    image=(ENGINE/'build/flash_boot/flash_boot.bin').read_bytes().ljust(boot['ram_bytes'],b'\0')
    for lane,path in enumerate(lanes):
        if path.read_text()!='\n'.join(f'{b:08b}' for b in image[lane::4])+'\n':
            raise RuntimeError('启动 RAM 不是 Flash 启动程序，先运行 install_flash_boot.py 并重新编译')
        if str(path) not in pgm['source_sha256']:raise RuntimeError('位流编译记录未包含启动 RAM：'+str(path))
    program=(firmware/'software_board.bin').read_bytes()
    elf=(firmware/'software_board.elf').read_bytes()
    if not program or len(program)>0x200000-0x1000:raise RuntimeError('固件超出 DDR 应用区')
    if struct.unpack_from('<I',elf,24)[0]!=0x1000:raise RuntimeError('固件入口不是 0x1000')
    # ELF 中所有带初值的段都必须包含在 BIN 里。
    shoff=struct.unpack_from('<I',elf,32)[0];shsize,count=struct.unpack_from('<HH',elf,46)
    for i in range(count):
        _,kind,flags,address,offset,size,*_=struct.unpack_from('<10I',elf,shoff+i*shsize)
        if kind==1 and flags&2 and size:
            relative=address-0x1000
            if relative<0 or program[relative:relative+size]!=elf[offset:offset+size]:
                raise RuntimeError('ELF 初始化段不在 Flash 载荷内')
    bitstream=bytes.fromhex((board/'ti60_board_top.hex').read_text())
    if len(bitstream)>APPLICATION_FLASH:raise RuntimeError('位流与应用区重叠')
    application=struct.pack('<I',len(program))+program
    if APPLICATION_FLASH+len(application)>FLASH_BYTES:raise RuntimeError('应用超出 Flash 容量')
    out=args.output.resolve();out.mkdir(parents=True,exist_ok=True)
    (out/'application.hex').write_text(''.join(f'{b:02X}\n' for b in application),encoding='ascii')
    for source in (board/'ti60_board_top.hex',board/'ti60_board_top.bit',firmware/'software_board.elf',
                   firmware/'software_board.bin',ENGINE/'build/flash_boot/flash_boot.bin'):
        shutil.copy2(source,out/source.name)
    for name,record in (('pnr',pnr),('pgm',pgm),('boot',boot),('firmware',fw)):
        (out/(name+'_manifest.json')).write_text(json.dumps(record,indent=2)+'\n')
    inputs={**pgm['source_sha256'],**boot['source_sha256'],**fw['firmware_source']['source_sha256']}
    inputs[str(Path(__file__).resolve())]=digest(Path(__file__))
    record=dict(status='FLASH_IMAGE_READY',app='software_board',hardware_tested=False,flash_written=False,
        startup='上电 -> Flash 0 配置 FPGA -> DDR 校准 -> 启动 RAM 把 Flash 0x380004 的固件拷到 DDR 0x1000 -> 接收加速板 HDMI 并显示',
        flash_bytes=FLASH_BYTES,
        images=[dict(file='ti60_board_top.hex',offset=0,bytes=len(bitstream)),
                dict(file='application.hex',offset=APPLICATION_FLASH,bytes=len(application))],
        bitstream_bytes=len(bitstream),application_bytes=len(program),
        application_flash_offset=APPLICATION_FLASH,application_entry=0x1000,
        payload_format='little-endian uint32 byte count followed by production BIN',
        source_sha256=inputs,
        output_sha256={p.name:digest(p) for p in out.iterdir() if p.is_file() and p.name!='manifest.json'})
    (out/'manifest.json').write_text(json.dumps(record,indent=2,ensure_ascii=False)+'\n',encoding='utf-8')
    print(f'FLASH_IMAGE_READY {out}; FPGA {len(bitstream)} bytes + application {len(application)} bytes')

if __name__=='__main__':main()
