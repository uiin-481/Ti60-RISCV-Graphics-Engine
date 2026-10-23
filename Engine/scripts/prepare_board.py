"""仅生成独立板级源工程；不启动Efinity、编译、仿真、综合或下载。"""
import argparse
from copy import deepcopy
from fractions import Fraction
import hashlib
import json
from pathlib import Path
import re
import shutil
import xml.etree.ElementTree as ET

from build_board_reference import REFERENCE, PROJECT
from build_system import HDMI_REFERENCE, HDMI_SOURCES
from board_clock import core_clock_hz, core_frequency

ROOT=Path(__file__).resolve().parents[1]
BOARD=ROOT/'board/ti60f225'
PN='http://www.efinixinc.com/peri_design_db'
EN='http://www.efinixinc.com/enf_proj'
P=lambda name: '{'+PN+'}'+name
E=lambda name: '{'+EN+'}'+name


def resource_pads(resource, io_standard=''):
    # A differential assignment occupies both physical members of the pair.
    if '_PN_' in resource:
        return {resource.replace('_PN_','_P_'),resource.replace('_PN_','_N_')}
    if 'Differential' in io_standard and '_P_' in resource:
        return {resource,resource.replace('_P_','_N_')}
    return {resource}


def rename_pins(root, mapping):
    # Update exact pin names and indexed bus names, never arbitrary substrings.
    for node in root.iter():
        for key,value in list(node.attrib.items()):
            match=re.fullmatch(r'([^\[]+)(\[\d+\])?',value)
            if match and match[1] in mapping:
                node.set(key,mapping[match[1]]+(match[2] or ''))


def peripheral(profile):
    tree=ET.parse(REFERENCE/PROJECT/'ddr_demo_ti60.peri.xml')
    root=tree.getroot(); root.set('name','ti60_board_top')
    root.attrib.pop('last_change_date',None)
    gpio=root.find(P('gpio_info'))
    # DDR has 14 address pins in this controller/part. Unused soft-JTAG GPIOs
    # are not connected by graphics_soc; hardware JTAG_USER1 is retained.
    removed={'ddr_addr[14]','ddr_addr[15]','io_jtag_tck','io_jtag_tdi','io_jtag_tdo','io_jtag_tms',
             'soc_gpio','soc_gpio[0]','soc_gpio[1]','soc_gpio[2]','soc_gpio[3]'}
    for node in list(gpio):
        if node.get('name') in removed: gpio.remove(node)
        elif node.tag==P('bus') and node.get('name')=='ddr_addr': node.set('msb','13')
    names={'i_arstn':'reset_n','system_uart_0_io_rxd':'uart_rx','system_uart_0_io_txd':'uart_tx',
           'soc_gpio_IN':'gpio_in','soc_gpio_OUT':'gpio_out','soc_gpio_OE':'gpio_oe',
           'system_spi_0_io_sclk_write':'spi_clk','system_spi_0_io_ss':'spi_cs',
           'system_spi_0_io_data_0_IN':'spi_d0_in','system_spi_0_io_data_1_IN':'spi_d1_in',
           'system_spi_0_io_data_0_OUT':'spi_d0_out','system_spi_0_io_data_1_OUT':'spi_d1_out',
           'system_spi_0_io_data_0_OE':'spi_d0_oe','system_spi_0_io_data_1_OE':'spi_d1_oe',
           'jtag_inst1_TCK':'jtag_tck','jtag_inst1_TDI':'jtag_tdi','jtag_inst1_TDO':'jtag_tdo',
           'jtag_inst1_SEL':'jtag_enable','jtag_inst1_CAPTURE':'jtag_capture',
           'jtag_inst1_SHIFT':'jtag_shift','jtag_inst1_UPDATE':'jtag_update','jtag_inst1_RESET':'jtag_reset'}
    rename_pins(root,names)
    # Reuse the Sapphire UART on the QSE connector; no second UART or mux.
    for direction in ('rx','tx'):
        entry=profile['uart'][direction]
        node=next(n for n in gpio if n.get('name')=='uart_'+direction)
        node.set('gpio_def',entry['resource'])
        node.set('io_standard',entry['io_standard'])
    for node in root.findall('./'+P('jtag_info')+'/'+P('jtag')+'/'+P('gen_pin')+'/'+P('pin')):
        if node.get('type_name') in ('DRCK','RUNTEST','TMS'): node.set('name','')
    plls=root.find(P('pll_info'))
    core=next(n for n in plls if n.get('pll_def')=='PLL_TL0')
    # Output 0 supplies the fixed 100 MHz DDR controller and PLL feedback.
    # CLKOUT0 is limited to four times the reference; output 2 drives CPU/Engine.
    if (core.get('multiplier'),core.get('pre_divider'),core.get('post_divider'))!=('4','1','2'):
        raise ValueError('参考CPU PLL配置变化，不能继续生成')
    c0=core.find(P('comp_output_clock'))
    if c0.get('name')!='core_clk' or c0.get('out_divider')!='27':
        raise ValueError('参考CPU反馈分频变化')
    core.set('post_divider','1')
    for pll in plls:
        pll.set('reset_name','clock_pll_reset_n' if pll is core else 'ddr_pll_reset_n')
    c1=deepcopy(c0)
    c1.attrib.update(name='hdmi_ref_clk',number='1',out_divider='100')
    core.insert(list(core).index(c0)+1,c1)
    core_frequency(profile)
    c2=deepcopy(c0)
    c2.attrib.update(name='core_clk',number='2',out_divider=str(profile['core_clock_divider']))
    c0.attrib.update(name='ddr_core_clk',conn_type='gclk',out_divider='30')
    core.find(P('adv_prop')).attrib.update(feedback_clock_name='ddr_core_clk',feedback_mode='core')
    core.insert(list(core).index(c1)+1,c2)
    c3=deepcopy(c0)
    c3.attrib.update(name='cpu_clk',number='3',out_divider=str(profile['cpu_clock_divider']))
    core.insert(list(core).index(c2)+1,c3)
    hdmi=ET.parse(HDMI_REFERENCE/'hdmi_tx.peri.xml').getroot()
    pixel=deepcopy(hdmi.find('./'+P('pll_info')+'/'+P('pll')))
    pixel.attrib.update(ref_clock_name='hdmi_ref_clk',ref_clock_freq='30.0000',
                        multiplier='1',pre_divider='1',post_divider='1',
                        reset_name='pixel_pll_reset_n',locked_name='pixel_pll_locked')
    for c in pixel.findall(P('comp_output_clock')):
        c.set('out_divider',{'0':'99','1':'20','2':'4'}[c.get('number')])
        # Two half-VCO steps give the 90-degree serializer phase at C=4.
        if c.get('number')=='2': c.set('phase_setting','2')
    rename_pins(pixel,{'FB':'hdmi_feedback','hdmi_tx_slow_clk':'pixel_clk','hdmi_tx_fast_clk':'hdmi_fast_clk'})
    plls.append(pixel)
    lvds=root.find(P('lvds_info'))
    used=set()
    for n in list(gpio)+list(lvds):
        resource=n.get('gpio_def') or n.get('lvds_def')
        if resource: used.update(resource_pads(resource,n.get('io_standard','')))
    for original in hdmi.findall('./'+P('lvds_info')+'/'+P('lvds')):
        node=deepcopy(original); resource=node.get('lvds_def')
        if resource_pads(resource)&used: raise ValueError('串行接口资源冲突: '+resource)
        used.update(resource_pads(resource))
        rename_pins(node,{'hdmi_tx_slow_clk':'pixel_clk','hdmi_tx_fast_clk':'hdmi_fast_clk',
            node.get('name')+'_TX_OE':node.get('name')+'_oe',
            node.get('name')+'_TX_RST':node.get('name')+'_reset'})
        lvds.append(node)
    entries=profile['buttons']
    if sorted(e['bit'] for e in entries)!=list(range(7)): raise ValueError('物理按键位必须完整覆盖0..6')
    pending=[]; active_low=0
    template=next(n for n in gpio if n.get('name')=='reset_n')
    for entry in entries:
        bit=entry['bit']; resource=entry['resource']
        if resource is None or entry['io_standard'] is None or entry['active_low'] is None:
            pending.append(bit); continue
        if not isinstance(entry['active_low'],bool): raise ValueError('active_low必须为布尔值')
        if not resource or resource_pads(resource)&used: raise ValueError('按键资源为空或冲突: '+str(resource))
        used.update(resource_pads(resource))
        node=deepcopy(template); name=f'buttons_raw[{bit}]'
        node.attrib.update(name=name,gpio_def=resource,mode='input',bus_name='buttons_raw',io_standard=entry['io_standard'])
        rename_pins(node,{'reset_n':name})
        cfg=node.find(P('input_config'))
        cfg.attrib.update(name=name,conn_type='normal',pull_option='none',is_register='false',clock_name='')
        first_bus=next((i for i,n in enumerate(gpio) if n.tag!=P('comp_gpio')),len(gpio))
        gpio.insert(first_bus,node); active_low|=int(entry['active_low'])<<bit
    if not pending: ET.SubElement(gpio,P('bus'),dict(name='buttons_raw',mode='input',msb='6',lsb='0'))
    # V4 board manual PDF p9 and schematic p3: HDMI bank 3A is wired to
    # 1.8 V; DDR banks 3B/4A/4B remain at 1.5 V. The DDR-only reference
    # leaves its unused bank 3A at 1.5 V, which is wrong for this board.
    bank3a=root.find('.//'+P('iobank')+"[@name='3A']")
    bank3a.set('iostd','1.8 V LVCMOS')
    pixel_hz=Fraction(25_000_000*4*30,100)*99/20
    fast_hz=Fraction(25_000_000*4*30,100)*99/4
    if pixel_hz!=148_500_000 or fast_hz!=742_500_000: raise ValueError('时钟算式不匹配')
    # Write Interface Designer's explicit defaults so regeneration preserves
    # the checked circuit, including new PLL outputs, in a single pass.
    for clock in root.iter(P('comp_output_clock')):
        clock.attrib.setdefault('conn_type','gclk')
        for pins in list(clock.findall(P('gen_pin'))):
            if not len(pins) and not pins.attrib: clock.remove(pins)
    return tree,pending,active_low


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--profile',type=Path,default=BOARD/'board.json')
    parser.add_argument('--output',type=Path,default=ROOT/'build/board_source')
    args=parser.parse_args(); output=args.output.resolve(); profile=json.loads(args.profile.read_text(encoding='utf-8'))
    if profile['device']!='Ti60F225' or profile['timing_model']!='I3': raise ValueError('此生成器只支持当前Ti60F225/I3配置')
    for forbidden in ((ROOT.parent/'Ti60F225_DemoBoard_v4').resolve(),):
        if output==forbidden or output.is_relative_to(forbidden): raise ValueError('禁止写入原厂参考目录')
    peri,pending,active_low=peripheral(profile)
    output.mkdir(parents=True,exist_ok=True)
    sources=[ROOT/'Engine.v',*sorted((ROOT/'rtl').rglob('*.v')),BOARD/'ti60_board_top.v']
    reference=ET.parse(REFERENCE/PROJECT/'ddr_demo_ti60.xml')
    vendor=[]
    for n in reference.findall('.//'+E('design_file')):
        p=(REFERENCE/PROJECT/n.get('name')).resolve()
        if p.name=='lb2_axi_clk.v':continue  # Current implementation is in rtl/bus.
        if p.is_relative_to(REFERENCE/'rtl/ddr3_controller') or p==REFERENCE/'rtl/common/simple_dual_port_ram.v': vendor.append(p)
    cpu=ROOT/'vendor/cpu'
    vendor+=[cpu/'EfxSapphireSoc.v',*sorted((cpu/'source_efinity').glob('*.v')),*HDMI_SOURCES]
    headers=sorted((ROOT/'rtl/include').glob('*.vh'))
    files=sources+vendor+headers+[BOARD/'clocks.sdc']
    copied={}; hashes={}
    for path in files:
        if path.is_relative_to(ROOT): relative=Path('source/engine')/path.relative_to(ROOT)
        elif path in HDMI_SOURCES: relative=Path('source/vendor/hdmi')/path.relative_to(HDMI_REFERENCE)
        else: relative=Path('source/vendor/soc_ddr')/path.relative_to(REFERENCE)
        target=output/relative; target.parent.mkdir(parents=True,exist_ok=True); shutil.copyfile(path,target)
        copied[path]=relative.as_posix(); hashes[str(path)]=hashlib.sha256(path.read_bytes()).hexdigest()
    boot=sorted(ROOT.glob('EfxSapphireSoc.v_toplevel_system_ramA_logic_ram_symbol*.bin'))
    if len(boot)!=4: raise ValueError('缺少启动RAM的四个初始化文件，请先生成CPU')
    for p in boot:
        shutil.copyfile(ROOT/p.name,output/p.name); hashes[str(p)]=hashlib.sha256(p.read_bytes()).hexdigest()
    include=output/'source/engine/rtl/include/board_config.vh'
    include.write_text(f"// Generated from board.json; unassigned inputs are listed in manifest.json.\nlocalparam [6:0] BUTTON_ACTIVE_LOW=7'h{active_low:02x};\nlocalparam CORE_CLOCK_HZ={core_clock_hz(profile)};\n",encoding='utf-8')
    ET.register_namespace('efx',EN);ET.register_namespace('efxpt',PN)
    ET.register_namespace('xsi','http://www.w3.org/2001/XMLSchema-instance')
    project=ET.parse(ROOT/'Engine.xml'); root=project.getroot();root.set('name','ti60_board_top')
    design=root.find(E('design_info'));design.find(E('top_module')).set('name','ti60_board_top')
    for n in list(design.findall(E('design_file'))):design.remove(n)
    for i,path in enumerate(sources+vendor,1):design.insert(i,ET.Element(E('design_file'),dict(name=copied[path],version='default',library='default')))
    root.find(E('sim_info')).clear()
    root.find(E('interface_info')).find(E('default_peri_file')).set('name','ti60_board_top.peri.xml')
    constraint=root.find(E('constraint_info'));constraint.clear()
    ET.SubElement(constraint,E('sdc_file'),dict(name=copied[BOARD/'clocks.sdc']))
    ET.SubElement(constraint,E('inter_file'),dict(name=''))
    root.find('.//'+E('param')+"[@name='include']").set('value','source/engine/rtl/include')
    project.write(output/'ti60_board_top.xml',encoding='utf-8',xml_declaration=True)
    peri.write(output/'ti60_board_top.peri.xml',encoding='utf-8',xml_declaration=True)
    for p in (args.profile.resolve(),Path(__file__).resolve(),ROOT/'Engine.xml',
              ROOT/'scripts/build_system.py',ROOT/'scripts/build_board_reference.py',
              REFERENCE/PROJECT/'ddr_demo_ti60.peri.xml',REFERENCE/PROJECT/'ddr_demo_ti60.xml',HDMI_REFERENCE/'hdmi_tx.peri.xml'):
        hashes[str(p)]=hashlib.sha256(p.read_bytes()).hexdigest()
    manifest=dict(status='SOURCE_PREPARED_INPUTS_PENDING' if pending else 'SOURCE_PREPARED',
        project='ti60_board_top.xml',profile=profile,unassigned_button_bits=pending,
        frequencies_hz=dict(reference=25000000,core=float(core_frequency(profile)),ddr_controller=100000000,hdmi_reference=30000000,pixel=148500000,serializer=742500000),
        source_sha256=hashes,interface_checked=False,compiled=False,simulated=False,synthesized=False,
        timing_constraints_complete=False,hardware_tested=False,
        pending=(['控制器接线/电平/引脚'] if pending else [])+
                ['接口资源与电气DRC','接口生成DDR/HSIO时序及CDC约束','布局后时序与实板验收'])
    (output/'manifest.json').write_text(json.dumps(manifest,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
    print(f"已生成源工程: {output}; 未分配按键位: {pending}; 未启动任何编译/仿真/综合。")


if __name__=='__main__': main()
