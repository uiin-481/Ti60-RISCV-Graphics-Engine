"""Generate the software board project from shared CPU/DDR sources and V4 RX pins.

No vendor reference files are modified. The two projects share source files;
neither project consumes copied build snapshots from the other. The software
board's four source boot ROM files remain its own inputs.
"""
from copy import deepcopy
import json
from pathlib import Path
import sys
import xml.etree.ElementTree as ET

ROOT=Path(__file__).resolve().parents[1]
ENGINE=ROOT.parent/'Engine'
sys.path.insert(0,str(ENGINE/'scripts'))
from prepare_board import peripheral,PN,EN,rename_pins

RX=ROOT.parent/'Ti60F225_DemoBoard_v4/02_Ti60F225_hdmi_demo/02_Ti60F225_hdmi_rx2tx_loop_v19/efinity_project'
P=lambda n:'{'+PN+'}'+n
E=lambda n:'{'+EN+'}'+n

def main():
    boot=[ROOT/f'EfxSapphireSoc.v_toplevel_system_ramA_logic_ram_symbol{i}.bin' for i in range(4)]
    missing=[str(file) for file in boot if not file.is_file()]
    if missing:raise RuntimeError('Missing software-board source boot ROM: '+', '.join(missing))
    profile=json.loads((ENGINE/'board/ti60f225/board.json').read_text(encoding='utf-8'))
    tree,pending,polarity=peripheral(profile)
    if pending:raise RuntimeError('Unassigned board pins')
    root=tree.getroot();rx=ET.parse(RX/'DDR3_MC.peri.xml').getroot()
    plls=root.find(P('pll_info'))
    plls.remove(next(n for n in plls if n.get('pll_def')=='PLL_BR0'))
    # RX clock pin is physically connected to TR0. Move DDR's core-fed PLL
    # to BL0; retain every DDR output divider and dynamic phase connection.
    next(n for n in plls if n.get('pll_def')=='PLL_TR0').set('pll_def','PLL_BL0')
    receiver=deepcopy(next(n for n in rx.find(P('pll_info')) if n.get('name')=='hdmi_rx_pll'))
    rename_pins(receiver,{'hdmi_rx_slow_clk':'pixel_clk','hdmi_tx_fast_clk':'hdmi_fast_clk',
        'fb':'hdmi_feedback','hdmi_rx_pll_RSTN':'pixel_pll_reset_n','hdmi_rx_pll_LOCKED':'pixel_pll_locked'})
    plls.append(receiver)
    for n in rx.find(P('lvds_info')):
        if n.get('ops_type')=='rx':
            n=deepcopy(n);rename_pins(n,{'hdmi_rx_slow_clk':'pixel_clk'})
            # 原厂配置中 d2 静态延迟为 0、d0/d1 为 16，V4 板实测红色通道对不齐；
            # 上板对照三路统一为 8 时解码最稳定（时钟通道仍为动态延迟扫描）。
            if n.get('name')!='hdmi_rx_clk':
                for info in n.iter(P('adv_lrx_info')):info.set('delay','8')
            root.find(P('lvds_info')).append(n)
    for n in rx.find(P('gpio_info')):
        if n.get('name') in ('HPD_N','HDMI_5V_N'):
            root.find(P('gpio_info')).insert(0,deepcopy(n))
    # The shared TX serializers now use the recovered RX pixel/serial clocks.
    root.set('name','ti60_board_top')
    ET.register_namespace('efxpt',PN);ET.register_namespace('efx',EN)
    tree.write(ROOT/'ti60_board_top.peri.xml',encoding='utf-8',xml_declaration=True)
    project=ET.parse(ENGINE/'ti60_board_top.xml')
    for n in project.findall('.//'+E('design_file')):
        old=(ENGINE/n.get('name')).resolve()
        if old==ENGINE/'board/ti60f225/ti60_board_top.v': n.set('name','board/ti60_board_top.v')
        else:n.set('name',old.as_posix())
    design=project.getroot().find(E('design_info'))
    files=sorted((ROOT/'rtl').glob('*.v'))+sorted((RX/'source/hdmi_src/dvi_rx').glob('*.v'))
    files=[p for p in files if not p.name.endswith('_encrypted.v')]
    for file in files:
        design.insert(1,ET.Element(E('design_file'),name=file.as_posix(),version='default',library='default'))
    for n in project.findall('.//'+E('param')+"[@name='include']"):
        n.set('value',(ENGINE/'rtl/include').as_posix())
    for n in project.findall('.//'+E('sdc_file')):n.set('name','board/board_timing.sdc')
    project.write(ROOT/'ti60_board_top.xml',encoding='utf-8',xml_declaration=True)
    (ROOT/'board/board.json').write_text(json.dumps({**profile,'role':'software','frame_width':960,'frame_height':1080,
        'game_frame_width':960,'game_frame_height':540,
        'output_width':1920,'output_height':1080,'pixel_clock_hz':148500000,'pixel_clock_source':'HDMI_RX_PLL_TR0',
        'ddr_pll':'PLL_BL0'},ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
    print('Prepared software board: shared CPU/DDR, RX recovered clock, no Engine instance.')

if __name__=='__main__':main()
