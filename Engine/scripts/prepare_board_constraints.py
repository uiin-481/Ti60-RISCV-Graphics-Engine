"""Build formal SDC from Interface Designer plus explicit CDC endpoint rules.

Run after map. Never disable whole clock domains: handshake payloads have
bounded delay, synchronizer first-stage D pins alone receive false paths.
"""
import hashlib,json,os,re
import xml.etree.ElementTree as ET
from pathlib import Path
from board_clock import core_frequency, cpu_frequency
ROOT=Path(__file__).resolve().parents[1]
# 测试工程副本可用环境变量指定自己的map输出目录与SDC，默认仍为正式工程。
OUT=Path(os.environ.get('BOARD_BUILD_DIR',ROOT/'build/board'))

def main():
    software_board=(ROOT/'board/board.json').exists()
    pll=next(n for n in ET.parse(ROOT/'ti60_board_top.peri.xml').iter() if n.get('pll_def')=='PLL_TL0')
    clocks={n.get('name'):n for n in pll if n.tag.rsplit('}',1)[-1]=='comp_output_clock'}
    profile=json.loads((ROOT/('board/board.json' if software_board else 'board/ti60f225/board.json')).read_text())
    if tuple(pll.get(k) for k in ('multiplier','pre_divider','post_divider'))!=('4','1','1') or clocks['ddr_core_clk'].get('out_divider')!='30':
        raise RuntimeError('System PLL no longer matches the fixed 3 GHz clock model')
    for name,key in [('core_clk','core_clock_divider'),('cpu_clk','cpu_clock_divider')]:
        n=clocks[name]
        if n.get('out_divider')!=str(profile[key]) or n.get('phase_setting')!='0' or n.get('is_inverted')!='false':
            raise RuntimeError('PLL output differs from board.json: '+name)
    core_period=float(1_000_000_000/core_frequency(profile))
    cpu_period=float(1_000_000_000/cpu_frequency(profile))
    template=OUT/'ti60_board_top.pt.sdc';netlist=OUT/'ti60_board_top.map.v'
    text=netlist.read_text(encoding='utf-8')
    cells={m[1]:m[2] for m in re.finditer(r'EFX_(?:FF|SRL8)\s+\\(\S+)\s+\((.*?)\)\s*/\*([^;]*);',text,re.S)}
    if not cells: raise RuntimeError('No mapped flip-flops')
    lines=['# Interface timing retained verbatim except external 25 MHz / 6 MHz clocks.',
        '# CDC rules below are endpoint-specific; no clock-domain-wide cuts.',
        'create_clock -name jtag_tck -period 166.666666667 [get_ports {jtag_tck}]']
    omitted=[]
    for line in template.read_text(encoding='utf-8').splitlines():
        line=line.strip()
        if not line or line.startswith('#'):continue
        # These template interface ports have no implemented fabric path:
        # HDMI feedback is internal to the PLL, and the Sapphire bridge does
        # not consume TAP reset/update in this configuration.
        if any('[get_ports {'+p+'}]' in line for p in ('hdmi_feedback','jtag_reset','jtag_update')):
            omitted.append(line);continue
        if line.startswith('create_clock') and '-name clk_25m ' in line:
            line='create_clock -name clk_25m -period 40.000 [get_ports {clk_25m}]'
        if line.startswith('create_clock') and '-name core_clk ' in line:
            # Interface Designer rounds periods to 1 ps; use the exact PLL ratio.
            line=f'create_clock -name core_clk -period {core_period:.9f} [get_ports {{core_clk}}]'
        if line.startswith('create_clock') and '-name cpu_clk ' in line:
            line=f'create_clock -name cpu_clk -period {cpu_period:.9f} [get_ports {{cpu_clk}}]'
        if '<' in line:raise RuntimeError(f'Unresolved template: {line}')
        lines.append(line)
    evidence=[]
    def names(pattern):
        found=[n for n in cells if re.fullmatch(pattern,n)]
        if not found:raise RuntimeError(f'No mapped endpoint: {pattern}')
        return found
    def obj(kind,ns):return '[get_'+kind+' {'+' '.join(ns)+'}]'
    def cell_pin(body,pin):
        m=re.search(r'\.'+pin+r'\((.*?)\)',body)
        return re.sub(r'[\\\s]','',m[1]) if m else None
    def first(pattern,reason):
        found=names(pattern)
        lines.append('# '+reason)
        lines.append('set_false_path -to '+obj('pins',[n+'|D' for n in found]))
        evidence.append(dict(rule='first-stage D',reason=reason,cells=found))
    prefix=r'graphics/system_core/'
    monitor=r'startup_monitor/dff_\d+/i\d+_2'
    monitor_sync=names(monitor)
    if len(monitor_sync)!=13 or any(".A({3'b110})" not in re.sub(r'\s','',cells[n]) for n in monitor_sync):
        raise RuntimeError('Startup status two-stage synchronizers changed')
    first(monitor,'Read-only startup status: two-stage TCK synchronizers; only asynchronous stage-1 D is exempt.')
    first(prefix+r'platform/sync1\[\d+\]~FF','External active-low buttons, inverted before 2FF synchronizers.')
    first(prefix+r'(display_control/(request_sync|response_sync)|display_memory/request_sync|urgency_sync)\[0\]~FF',
          'Handshake toggles and FIFO urgency: only stage 1 is asynchronous.')
    display_bound=min(core_period,1e9/148500000)
    memories=[r'display_memory']+([r'receiver\.video/remote_memory'] if software_board else [])
    for memory in memories:
        display_gray=names(prefix+memory+r'/(read_gray_sync1|write_gray_sync1)\[\d+\]~FF')
        if len(display_gray)!=10:raise RuntimeError('Display return FIFO Gray pointer width changed')
        second=[]
        for first_stage in display_gray:
            second_stage=first_stage.replace('_sync1[','_sync2[')
            clock='core_clk' if '/read_gray_' in first_stage else 'pixel_clk'
            if (second_stage not in cells or
                    cell_pin(cells[first_stage],'CLK')!=clock or
                    cell_pin(cells[second_stage],'CLK')!=clock or
                    cell_pin(cells[first_stage],'Q')!=cell_pin(cells[second_stage],'D')):
                raise RuntimeError('Display Gray two-stage synchronizer changed: '+first_stage)
            second.append(second_stage)
        lines += ['# Display return FIFO Gray pointers: bound first samples to the faster period; stage 2 stays timed.',
            f'set_max_delay -to {obj("pins",[n+"|D" for n in display_gray])} {display_bound:.9f}',
            f'set_min_delay -to {obj("pins",[n+"|D" for n in display_gray])} 0.000']
        evidence.append(dict(rule='display return Gray stage-1 bound',cells=display_gray,max_ns=display_bound,
                             verified_second_stage=second))
    first(r'graphics/startup/calibration\[0\]~FF','DDR calibration status crosses from fixed 100MHz to the CPU/Engine clock through two FFs.')
    first(r'graphics/startup/cpu_reset_sync\[0\]~FF','CPU reset status crosses through two core-clock FFs.')
    ddr_reset=names(r'graphics/ddr_reset_release\[[01]\]~FF')
    # Async reset must not be decoded from multiple binary state bits. Check
    # the mapped connection itself: both DDR synchronizer SR pins must be
    # driven directly by the held release flip-flop's Q, with no LUT between.
    release=names(r'startup_status\[4\]~FF')
    if len(release)!=1:raise RuntimeError('DDR reset release register changed')
    def reset_pin(body,pin):
        match=re.search(r'\.'+pin+r'\((.*?)\)',body)
        return re.sub(r'[\\\s]','',match[1]) if match else None
    release_net=reset_pin(cells[release[0]],'Q')
    if not release_net or any(reset_pin(cells[n],'SR')!=release_net for n in ddr_reset):
        raise RuntimeError('DDR asynchronous reset is not driven directly by its release register')
    evidence.append(dict(rule='registered DDR reset source',source=release,net=release_net,destination=ddr_reset))
    lines.append('# DDR reset asserts asynchronously; two 100MHz FFs release it synchronously.')
    lines.append('set_false_path -to '+obj('pins',[n+'|SR' for n in ddr_reset]))
    evidence.append(dict(rule='DDR asynchronous reset SR only',cells=ddr_reset))
    # These encrypted IP registers are hidden in map.v. Post-route STA proved
    # rst_d1 -> rst_d2 -> rst_d3 (fanout 1), and calibration_1dly -> one LUT
    # -> areset_1dly. Only the asynchronous first sample is exempt; subsequent
    # core-clock stages and reset distribution retain setup/hold checks.
    vendor_first=['graphics/ddr/axi_clk_rst_d1~FF',
        'graphics/ddr/u_axi4_bus_ctl/mc_init_complete_1dly~FF']
    lines.append('# Vendor DDR status/reset first samples; downstream core-clock stages stay timed.')
    lines.append('set_false_path -to '+obj('pins',[n+'|D' for n in vendor_first]))
    evidence.append(dict(rule='vendor first-stage D',cells=vendor_first,
        verification='Post-route STA fanout audit, documented in docs/frequency_optimization_20260930.md'))
    first(prefix+r'cpu/system_uart_0_io_logic/uartCtrl_1/rx/io_rxd_buffercc/buffers_0~FF',
          'UART asynchronous serial receive first-stage synchronizer.')
    reset=names(r'graphics/(system_core/pixel_reset_release\[0\]|pixel_rst_n)~FF')
    if len(reset)!=2:raise RuntimeError('Pixel reset release endpoints changed')
    lines += ['# Pixel reset asserts asynchronously; deassertion uses two pixel-clock FFs.',
              'set_false_path -to '+obj('pins',[n+'|SR' for n in reset])]
    evidence.append(dict(rule='asynchronous reset SR only',cells=reset))
    def payload(src,dst,delay,reason):
        a=names(prefix+src)
        def pin(body,p):
            m=re.search(r'\.'+p+r'\((.*?)\)',body)
            return re.sub(r'[\\\s]','',m[1]) if m else None
        q={pin(cells[n],'Q') for n in a}
        if src.startswith('display_control/response_hold'):
            # Synthesis may move the held response FFs before the read-data
            # mux. The entire mux result remains held by the same handshake
            # enable, and is captured by the core response registers.
            if ({pin(cells[n],'CLK') for n in a}!={'pixel_clk'} or
                    len({pin(cells[n],'CE') for n in a})!=1):
                raise RuntimeError('Response bundle no longer shares one pixel-clock hold enable')
            b=names(prefix+r'(display_data\[\d+\]|display_error|display_control/s_(prdata(\[\d+\])?|pslverr))~FF')
            if {pin(cells[n],'CLK') for n in b}!={'core_clk'}:
                raise RuntimeError('Response capture clock changed')
        else:
            b=[n for n,body in cells.items() if pin(body,'D') in q]
            if not b or {pin(cells[n],'D') for n in b}!=q:
                raise RuntimeError('Bundled-data direct capture endpoints changed: '+src)
        lines.append('# '+reason)
        lines.append(f'set_max_delay -from {obj("cells",a)} -to {obj("cells",b)} {delay:.3f}')
        lines.append(f'set_min_delay -from {obj("cells",a)} -to {obj("cells",b)} 0.000')
        evidence.append(dict(rule='bundled-data',reason=reason,max_ns=delay,source=a,destination=b))
    payload(r'display_control/request_hold\[\d+\]~FF',r'display_control/p_(paddr|pwrite|pwdata|render_busy|render_completed|render_result)(\[\d+\])?~FF',
            core_period,'Held until round-trip acknowledgement; capture follows two pixel-clock synchronizer stages.')
    payload(r'display_control/response_hold\[\d+\]~FF(_rt_\d+)?',r'display_control/s_(prdata|pslverr)(\[\d+\])?~FF',
            core_period,'Response held until next request; capture follows two core-clock synchronizer stages.')
    payload(r'display_memory/request_hold\[\d+\]~FF',r'display_memory/m_ar(addr|id|len|size|burst)(\[\d+\])?~FF',
            core_period,'Read descriptor held until burst consumption; capture follows two core-clock synchronizer stages.')
    if software_board:
        receiver=prefix+r'receiver\.video/'
        first(receiver+r'(remote_memory/(request_sync|complete_sync)|capture/(completion_sync|error_sync))\[0\]~FF',
              'Remote read request/completion and capture completion/error: asynchronous first stage only.')
        gray=names(receiver+r'capture/(read_gray_meta|write_gray_meta)\[\d+\]~FF')
        if len(gray)!=12:raise RuntimeError('Video capture FIFO Gray pointer width changed')
        bound=min(core_period,1e9/148500000)
        lines += ['# Video capture FIFO Gray pointers: one faster-clock-period bound, stage 2 stays timed.',
            f'set_max_delay -to {obj("pins",[n+"|D" for n in gray])} {bound:.9f}',
            f'set_min_delay -to {obj("pins",[n+"|D" for n in gray])} 0.000']
        evidence.append(dict(rule='capture Gray pointer bound',cells=gray,max_ns=bound))
        payload(r'receiver\.video/remote_memory/request_hold\[\d+\]~FF','',core_period,
                'Remote display read descriptor held until returned burst has been consumed.')
    cpu=r'graphics/system_core/cpu/'
    cgray=names(cpu+r'system_ddr_ddrLogic_cc_fifo/io_(input_cmd|output_rsp)_queue/(pushToPopGray|popToPushGray)_buffercc/buffers_0\[\d+\]~FF')
    if len(cgray)!=28: raise RuntimeError('CPU DDR FIFO Gray pointer width changed')
    faster=min(cpu_period,core_period)
    lines += ['# CPU DDR FIFO: bound each first Gray sample to the faster period.',
              f'set_max_delay -to {obj("pins",[n+"|D" for n in cgray])} {faster:.9f}',
              f'set_min_delay -to {obj("pins",[n+"|D" for n in cgray])} 0.000']
    evidence.append(dict(rule='CPU DDR Gray stage-1 bound',cells=cgray,max_ns=faster))
    first(cpu+r'system_bridge_bmb_crossClock/io_(input_cmd|output_rsp)_ccToggle/(pushArea_target|outHitSignal)_buffercc/buffers_0~FF',
          'CPU/peripheral handshake: only first-stage D is asynchronous; payload held until acknowledgement.')
    first(cpu+r'bufferCC_29/i\d+_2','CPU software interrupt uses a two-stage synchronizer.')
    irq=names(cpu+r'(system_cores_0_externalInterrupt_plic_target_iep_regNext|system_clint_logic_io_timerInterrupt\[0\])~FF')
    for source in irq:
        q=cell_pin(cells[source],'Q');sync=[]
        for n,b in cells.items():
            if cell_pin(b,'D')!=q or cell_pin(b,'CLK')!='cpu_clk':continue
            tap=re.fullmatch(r"\{3'b([01]{3})\}",cell_pin(b,'A') or '')
            if tap and 8-int(tap[1],2)>=2:sync.append(n)
        if len(sync)!=1:raise RuntimeError('CPU interrupt synchronizer changed: '+source)
        lines.append('set_false_path -to '+obj('pins',[n+'|D' for n in sync]))
        evidence.append(dict(rule='CPU interrupt first-stage D only',source=[source],cells=sync))
    for direction,clock in [('input_cmd','core_clk'),('output_rsp','cpu_clk')]:
        held=names(cpu+r'system_bridge_bmb_crossClock/io_'+direction+r'_ccToggle/pushArea_data_.*~FF')
        lines += ['# Native handshake data is held through the acknowledgement.',
                  f'set_max_delay -from {obj("cells",held)} -to [get_clocks {{{clock}}}] {faster:.9f}',
                  f'set_min_delay -from {obj("cells",held)} -to [get_clocks {{{clock}}}] 0.000']
        evidence.append(dict(rule='CPU peripheral held payload',source=held,destination_clock=clock,max_ns=faster))
    sr=names(cpu+r'.*(asyncAssertSyncDeassert_buffercc(/buffers_[01]|_io_dataOut)|system_bridge_bmb_crossClock_toplevel_peripheralCd_logic_outputReset_synchronized_1)~FF')
    lines.append('# Vendor reset synchronizers: asynchronous SR assertion, synchronous two-stage release.')
    lines.append('set_false_path -to '+obj('pins',[n+'|SR' for n in sr]))
    evidence.append(dict(rule='CPU reset synchronizer asynchronous SR',cells=sr))
    # The vendor's three asynchronous FIFOs exchange registered Gray pointers.
    # Limit each input path to the faster clock period: bits cannot overlap
    # successive Gray transitions. The second synchronizer stage remains timed.
    fifo=r'graphics/ddr/lb2_axi_clk\.u_lb2_axi_clk/u[123]_(cmd|din|dout)_fifo/u_efx_fifo_top/'
    gray_sync=names(fifo+r'xefx_fifo_ctl/genblk7\.(xrd2wr|wr2rd)_addr_sync/dff_5/i\d+_2')
    # Command queue: 16 entries => two 5-bit Gray pointers. Write and return
    # payload queues: 256 entries => four 9-bit pointers. Total 46 first taps.
    if len(gray_sync)!=46 or any(".A({3'b110})" not in re.sub(r'\s','',cells[n]) for n in gray_sync):
        raise RuntimeError('Vendor async FIFO Gray synchronizers changed')
    bound=min(core_period,10)
    lines += ['# Vendor DDR async FIFO Gray bus: one faster-clock-period bound on stage-1 D.',
        f'set_max_delay -to {obj("pins",[n+"|D" for n in gray_sync])} {bound:.3f}',
        f'set_min_delay -to {obj("pins",[n+"|D" for n in gray_sync])} 0.000']
    evidence.append(dict(rule='DDR Gray pointer stage-1 input bound',cells=gray_sync,max_ns=bound,stages=2))
    fifo_reset=names(fifo+r'genblk2\.(wr|rd)_rst\[[01]\]~FF')
    if len(fifo_reset)!=12: raise RuntimeError('Vendor async FIFO reset synchronizers changed')
    lines.append('# Vendor FIFO async reset assertion; release goes through two FFs in each domain.')
    lines.append('set_false_path -to '+obj('pins',[n+'|SR' for n in fifo_reset]))
    evidence.append(dict(rule='DDR FIFO asynchronous reset SR only',cells=fifo_reset))
    bridge_release=names(r'graphics/ddr/lb2_axi_clk\.u_lb2_axi_clk/(axi_release|core_release)\[[01]\]~FF')
    if len(bridge_release)!=4:raise RuntimeError('DDR clock bridge reset release endpoints changed')
    lines.append('# Clock bridge reset asserts asynchronously; each domain releases through two FFs.')
    lines.append('set_false_path -to '+obj('pins',[n+'|SR' for n in bridge_release]))
    evidence.append(dict(rule='DDR bridge asynchronous reset SR only',cells=bridge_release))
    bridge=r'cpu/system_hardJtag_debug_logic_jtagBridge/'
    sync=names(prefix+bridge+r'flowCCUnsafeByToggle_1/inputArea_target_buffercc/i\d+_2')
    if len(sync)!=1 or ".A({3'b110})" not in re.sub(r'\s','',cells[sync[0]]):
        raise RuntimeError('Vendor JTAG two-stage SRL synchronizer changed')
    first(prefix+bridge+r'flowCCUnsafeByToggle_1/inputArea_target_buffercc/i\d+_2',
          'Vendor two-stage toggle synchronizer maps to async_reg EFX_SRL8, tap 110 (two stages); cut only its asynchronous D input.')
    payload(bridge+r'flowCCUnsafeByToggle_1/inputArea_data_(last|fragment\[0\])~FF','',
            cpu_period,'Vendor JTAG command payload held for >=166.667ns; capture follows the two CPU-clock toggle synchronizers.')
    a=names(prefix+bridge+r'system_rsp_(valid|payload_error|payload_data\[\d+\])~FF')
    b=names(prefix+bridge+r'jtag_readArea_full_shifter\[\d+\]~FF')
    if len(a)!=34 or len(b)!=34:raise RuntimeError('Vendor JTAG response width changed')
    lines += ['# Vendor JTAG response snapshot; host polls valid before consuming the response.',
              '# Bound the entire response bundle to one core period (well below 6MHz TCK).',
              f'set_max_delay -from {obj("cells",a)} -to {obj("cells",b)} {cpu_period:.3f}',
              '# Core and TCK have no phase relationship. The held response is sampled by valid polling;',
              '# cut only these asynchronous hold checks, retaining the maximum bundle delay above.',
              f'set_false_path -hold -from {obj("cells",a)} -to {obj("cells",b)}']
    evidence.append(dict(rule='vendor JTAG response bundle',source=a,destination=b,max_ns=cpu_period,
                         hold='asynchronous bundle endpoints only',
                         protocol='USER1 response-valid polling; payload held until another response; not a synchronous clock relationship'))
    lines += ['# External reset and PLL lock loss assert resets asynchronously.',
              'set_false_path -from [get_ports {reset_n pll_locked user_pll_locked pixel_pll_locked}]',
              '# UART TX is asynchronous to the receiver; constrain the pin path within one core cycle.',
              'set_output_delay -clock core_clk -max 0.000 [get_ports {uart_tx}]',
              'set_output_delay -clock core_clk -min 0.000 [get_ports {uart_tx}]',
              '# DDR reset is a static initialization control, asserted for 3ms, not cycle sampled.',
              'set_false_path -to [get_ports {ddr_reset_n}]']
    target=Path(os.environ.get('BOARD_TIMING_SDC',ROOT/('board/board_timing.sdc' if software_board else 'board/ti60f225/board_timing.sdc')))
    target.write_text('\n'.join(lines)+'\n',encoding='utf-8')
    result=dict(status='MAPPED_ENDPOINTS_CHECKED_PENDING_STA',rules=evidence,unused_interface_template_lines=omitted,
        source_sha256={str(p):hashlib.sha256(p.read_bytes()).hexdigest() for p in [template,netlist,target,Path(__file__)]},
        remaining=['Vendor CPU/DDR CDC and reset release paths reviewed with STA report','Post-route timing coverage','Hardware signal integrity'])
    (OUT/'constraint_review.json').write_text(json.dumps(result,ensure_ascii=False,indent=2),encoding='utf-8')
    print(f'Generated {len(lines)} SDC lines; mapped endpoints checked; STA still required.')

if __name__=='__main__':main()
