"""Build formal SDC from Interface Designer plus explicit CDC endpoint rules.

Run after map. Never disable whole clock domains: handshake payloads have
bounded delay, synchronizer first-stage D pins alone receive false paths.
"""
import hashlib,json,re
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]
OUT=ROOT/'build/board'

def main():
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
        if '<' in line:raise RuntimeError(f'Unresolved template: {line}')
        lines.append(line)
    evidence=[]
    def names(pattern):
        found=[n for n in cells if re.fullmatch(pattern,n)]
        if not found:raise RuntimeError(f'No mapped endpoint: {pattern}')
        return found
    def obj(kind,ns):return '[get_'+kind+' {'+' '.join(ns)+'}]'
    def first(pattern,reason):
        found=names(pattern)
        lines.append('# '+reason)
        lines.append('set_false_path -to '+obj('pins',[n+'|D' for n in found]))
        evidence.append(dict(rule='first-stage D',reason=reason,cells=found))
    prefix=r'graphics/system_core/'
    first(prefix+r'platform/sync1\[\d+\]~FF','External active-low buttons, inverted before 2FF synchronizers.')
    first(prefix+r'(display_control/(request_sync|response_sync)|display_memory/(request_sync|complete_sync)|urgency_sync)\[0\]~FF',
          'Handshake toggles and FIFO urgency: only stage 1 is asynchronous.')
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
        b=[n for n,body in cells.items() if pin(body,'D') in q]
        if not b or {pin(cells[n],'D') for n in b}!=q:
            raise RuntimeError('Bundled-data direct capture endpoints changed: '+src)
        lines.append('# '+reason)
        lines.append(f'set_max_delay -from {obj("cells",a)} -to {obj("cells",b)} {delay:.3f}')
        lines.append(f'set_min_delay -from {obj("cells",a)} -to {obj("cells",b)} 0.000')
        evidence.append(dict(rule='bundled-data',reason=reason,max_ns=delay,source=a,destination=b))
    payload(r'display_control/request_hold\[\d+\]~FF',r'display_control/p_(paddr|pwrite|pwdata|render_busy|render_completed|render_result)(\[\d+\])?~FF',
            10,'Held until round-trip acknowledgement; capture follows two pixel-clock synchronizer stages.')
    payload(r'display_control/response_hold\[\d+\]~FF',r'display_control/s_(prdata|pslverr)(\[\d+\])?~FF',
            10,'Response held until next request; capture follows two core-clock synchronizer stages.')
    payload(r'display_memory/request_hold\[\d+\]~FF',r'display_memory/m_ar(addr|id|len|size|burst)(\[\d+\])?~FF',
            10,'Read descriptor held until burst consumption; capture follows two core-clock synchronizer stages.')
    bridge=r'cpu/system_hardJtag_debug_logic_jtagBridge/'
    sync=names(prefix+bridge+r'flowCCUnsafeByToggle_1/inputArea_target_buffercc/i\d+_2')
    if len(sync)!=1 or ".A({3'b110})" not in re.sub(r'\s','',cells[sync[0]]):
        raise RuntimeError('Vendor JTAG two-stage SRL synchronizer changed')
    first(prefix+bridge+r'flowCCUnsafeByToggle_1/inputArea_target_buffercc/i\d+_2',
          'Vendor two-stage toggle synchronizer maps to async_reg EFX_SRL8, tap 110 (two stages); cut only its asynchronous D input.')
    payload(bridge+r'flowCCUnsafeByToggle_1/inputArea_data_(last|fragment\[0\])~FF','',
            10,'Vendor JTAG command payload held for >=166.667ns; capture follows the two core-clock toggle synchronizers.')
    a=names(prefix+bridge+r'system_rsp_(valid|payload_error|payload_data\[\d+\])~FF')
    b=names(prefix+bridge+r'jtag_readArea_full_shifter\[\d+\]~FF')
    if len(a)!=34 or len(b)!=34:raise RuntimeError('Vendor JTAG response width changed')
    lines += ['# Vendor JTAG response snapshot; host polls valid before consuming the response.',
              '# Bound the entire response bundle to one 100MHz core period (well below 6MHz TCK).',
              f'set_max_delay -from {obj("cells",a)} -to {obj("cells",b)} 10.000',
              f'set_min_delay -from {obj("cells",a)} -to {obj("cells",b)} 0.000']
    evidence.append(dict(rule='vendor JTAG response bundle',source=a,destination=b,max_ns=10,
                         protocol='USER1 response-valid polling; not a synchronous clock relationship'))
    lines += ['# External reset and PLL lock loss assert resets asynchronously.',
              'set_false_path -from [get_ports {reset_n pll_locked user_pll_locked pixel_pll_locked}]',
              '# UART TX is asynchronous to the receiver; constrain the pin path within one core cycle.',
              'set_output_delay -clock core_clk -max 0.000 [get_ports {uart_tx}]',
              'set_output_delay -clock core_clk -min 0.000 [get_ports {uart_tx}]',
              '# DDR reset is a static initialization control, asserted for 3ms, not cycle sampled.',
              'set_false_path -to [get_ports {ddr_reset_n}]']
    target=ROOT/'board/ti60f225/board_timing.sdc'
    target.write_text('\n'.join(lines)+'\n',encoding='utf-8')
    result=dict(status='MAPPED_ENDPOINTS_CHECKED_PENDING_STA',rules=evidence,unused_interface_template_lines=omitted,
        source_sha256={str(p):hashlib.sha256(p.read_bytes()).hexdigest() for p in [template,netlist,target,Path(__file__)]},
        remaining=['Vendor CPU/DDR CDC and reset release paths reviewed with STA report','Post-route timing coverage','Hardware signal integrity'])
    (OUT/'constraint_review.json').write_text(json.dumps(result,ensure_ascii=False,indent=2),encoding='utf-8')
    print(f'Generated {len(lines)} SDC lines; mapped endpoints checked; STA still required.')

if __name__=='__main__':main()
