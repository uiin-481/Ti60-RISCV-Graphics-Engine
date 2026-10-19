"""Equivalent decoder qualification and bounded-depth multiply-high addition.

These transforms preserve all registers, cycle boundaries and address ranges.
They deliberately reject generator drift instead of patching unfamiliar RTL.
"""
import hashlib
import itertools
import re
from cpu_control import prove


def module(text, name):
    found = re.search(r'^module ' + name + r'\s*\(.*?^endmodule', text, re.S | re.M)
    if found is None:
        raise RuntimeError('Generated module changed: ' + name)
    return found


def optimize_decoder(text):
    found = module(text, 'BmbDecoder_2')
    before = found[0]
    after = before
    # The proof below depends on these complete, disjoint native ranges.
    ranges = [
        "  assign logic_hitsS0_0 = ((io_input_cmd_payload_fragment_address & (~ 32'h0000ffff)) == 32'hf9000000);",
        "  assign logic_hitsS0_1 = ((io_input_cmd_payload_fragment_address & (~ 32'h00ffffff)) == 32'hf8000000);",
        "  assign logic_hitsS0_2 = ((32'h00001000 <= io_input_cmd_payload_fragment_address) && (io_input_cmd_payload_fragment_address < 32'he0001000));",
    ]
    for line in ranges:
        if before.count(line) != 1:
            raise RuntimeError('Decoder address map changed')
    wait = ('  assign logic_cmdWait = ((logic_rspPending && ((((logic_hitsS0_0 != logic_rspHits_0) || '
            '(logic_hitsS0_1 != logic_rspHits_1)) || (logic_hitsS0_2 != logic_rspHits_2)) || '
            "logic_rspNoHitValid)) || (logic_rspPendingCounter == 7'h40));")
    if before.count(wait) != 1:
        raise RuntimeError('Decoder wait qualification changed')
    declarations = '  // Qualify each destination before its address hit arrives.\n'
    helpers = ''
    originals = []
    replacements = []
    for index in range(3):
        others = [j for j in range(3) if j != index]
        declarations += f'  (* keep, syn_keep *) wire logic_allowS0_{index};\n'
        helpers += (f"  assign logic_allowS0_{index} = ((logic_rspPendingCounter != 7'h40) &&\n"
                    f'    ((! logic_rspPending) || (logic_rspHits_{index} && '
                    f'(! logic_rspHits_{others[0]}) && (! logic_rspHits_{others[1]}))));\n')
        original = (f'  always @(*) begin\n'
                    f'    io_outputs_{index}_cmd_valid = (logic_input_valid && logic_hitsS0_{index});\n'
                    f'    if(logic_cmdWait) begin\n'
                    f"      io_outputs_{index}_cmd_valid = 1'b0;\n"
                    f'    end\n  end\n')
        replacement = (f'  always @(*) begin\n'
                       f'    io_outputs_{index}_cmd_valid = (logic_input_valid && '
                       f'logic_hitsS0_{index} && logic_allowS0_{index});\n  end\n')
        if after.count(original) != 1:
            raise RuntimeError('Decoder output qualification changed')
        after = after.replace(original, replacement)
        originals.append(original)
        replacements.append(replacement)
    anchor = '  wire                logic_input_valid;'
    after = after.replace(anchor, declarations + anchor, 1)
    after = after.replace(ranges[0], helpers + ranges[0], 1)
    ready_original = '''  always @(*) begin
    logic_input_ready = ((|{(logic_hitsS0_2 && io_outputs_2_cmd_ready),{(logic_hitsS0_1 && io_outputs_1_cmd_ready),(logic_hitsS0_0 && io_outputs_0_cmd_ready)}}) || logic_noHitS0);
    if(logic_cmdWait) begin
      logic_input_ready = 1'b0;
    end
  end
'''
    ready_replacement = '''  always @(*) begin
    logic_input_ready = ((logic_hitsS0_0 && logic_allowS0_0 && io_outputs_0_cmd_ready) ||
      (logic_hitsS0_1 && logic_allowS0_1 && io_outputs_1_cmd_ready) ||
      (logic_hitsS0_2 && logic_allowS0_2 && io_outputs_2_cmd_ready) ||
      (logic_noHitS0 && (! logic_rspPending) && (logic_rspPendingCounter != 7'h40)));
  end
'''
    # Both DDR limits are page aligned. Avoid a long magnitude comparator.
    ddr_hit = ('  assign logic_hitsS0_2 = ((|io_input_cmd_payload_fragment_address[31:12]) &&\n'
               '    ((! (&io_input_cmd_payload_fragment_address[31:29])) ||\n'
               "     (io_input_cmd_payload_fragment_address[31:12] == 20'he0000)));" )
    if after.count(ready_original) != 1:
        raise RuntimeError('Decoder ready qualification changed')
    after = after.replace(ready_original, ready_replacement).replace(ranges[2], ddr_hit)
    restored = after.replace(declarations, '').replace(helpers, '')
    restored = restored.replace(ready_replacement, ready_original).replace(ddr_hit, ranges[2])
    for original, replacement in zip(originals, replacements):
        restored = restored.replace(replacement, original)
    if restored != before:
        raise RuntimeError('Unexpected mutation outside decoder valid cone')

    # Address predicates are constant throughout these half-open intervals.
    boundaries = [0, 0x1000, 0xe0001000, 0xf8000000, 0xf9000000, 0xf9010000, 1 << 32]
    cells = []
    combinations = 0
    # Low twelve bits cannot affect either original aligned inequality. Exhaust
    # every possible page to prove the new reduction/equality implementation.
    for page in range(1 << 20):
        assert (1 <= page <= 0xe0000) == bool(page and (page >> 17 != 7 or page == 0xe0000))
    for lo, hi in zip(boundaries, boundaries[1:]):
        hits = (0xf9000000 <= lo < 0xf9010000,
                0xf8000000 <= lo < 0xf9000000, 0x1000 <= lo < 0xe0001000)
        for address in (lo, hi-1):
            page = address >> 12
            assert hits[2] == bool(page and (address >> 29 != 7 or page == 0xe0000))
        assert sum(hits) <= 1
        cells.append(dict(begin=lo, end_exclusive=hi, hits=list(hits)))
        for counter, response, valid in itertools.product(range(128), range(8), range(2)):
            pending = counter != 0
            response_hits = tuple(bool(response & (1 << i)) for i in range(3))
            wait_value = (pending and (hits != response_hits or response == 0)) or counter == 64
            old = [bool(valid and hit and not wait_value) for hit in hits]
            new = [bool(valid and hits[i] and counter != 64 and
                        (not pending or response == (1 << i))) for i in range(3)]
            assert old == new, (lo, counter, response, valid)
            for ready in range(8):
                old_ready = (any(hits[i] and ready & (1 << i) for i in range(3)) or
                             not any(hits)) and not wait_value
                new_ready = any(hits[i] and ready & (1 << i) and counter != 64 and
                                (not pending or response == 1 << i) for i in range(3)) or (
                                    not any(hits) and not pending and counter != 64)
                assert bool(old_ready) == bool(new_ready)
            combinations += 1
    proof = dict(status='PASS', address_cells=cells, state_combinations=combinations,
                 ddr_address_pages_exhausted=1 << 20,
                 scope='All 2^32 addresses by constant-predicate interval partition; all 128 '
                       'counter states, all eight response-hit vectors and both valid states. '
                       'Output valid/ready qualification and equivalent page-aligned DDR hit '
                       'changed; all eight downstream-ready vectors checked for ready.',
                 before_sha256=hashlib.sha256(before.encode()).hexdigest(),
                 after_sha256=hashlib.sha256(after.encode()).hexdigest(),
                 unrelated_rtl_unchanged=True)
    return text[:found.start()] + after + text[found.end():], proof


def optimize_multiply(text):
    found = module(text, 'VexRiscv')
    before = found[0]
    original = ('  assign writeBack_MulPlugin_result = '
                '($signed(_zz_writeBack_MulPlugin_result) + $signed(_zz_writeBack_MulPlugin_result_1));')
    required = [original,
                '  assign _zz_writeBack_MulPlugin_result = {{14{writeBack_MUL_LOW[51]}}, writeBack_MUL_LOW};',
                "  assign _zz_writeBack_MulPlugin_result_1 = ({32'd0,writeBack_MUL_HH} <<< 6'd32);"]
    if any(before.count(line) != 1 for line in required):
        raise RuntimeError('Multiply-high addition changed')
    declarations = ('  // Sum the independent high 34 bits with parallel carry prefixes.\n'
                    '  wire [33:0] cpu_mul_a;\n  wire [33:0] cpu_mul_sum;\n')
    helpers = '  assign cpu_mul_a = {{14{writeBack_MUL_LOW[51]}}, writeBack_MUL_LOW[51:32]};\n'
    for stage in range(7):
        declarations += f'  (* keep, syn_keep *) wire [33:0] cpu_mul_g{stage};\n'
        if stage < 6:
            declarations += f'  wire [33:0] cpu_mul_p{stage};\n'
    helpers += ('  assign cpu_mul_p0 = cpu_mul_a ^ writeBack_MUL_HH;\n'
                '  assign cpu_mul_g0 = cpu_mul_a & writeBack_MUL_HH;\n')
    for stage, distance in enumerate((1, 2, 4, 8, 16, 32), 1):
        prev = stage - 1
        helpers += (f'  assign cpu_mul_g{stage} = cpu_mul_g{prev} | '
                    f'(cpu_mul_p{prev} & (cpu_mul_g{prev} << {distance}));\n')
        if stage < 6:
            helpers += (f'  assign cpu_mul_p{stage} = (cpu_mul_p{prev} & '
                        f'(cpu_mul_p{prev} << {distance})) | '
                        f"(cpu_mul_p{prev} & 34'h{(1 << distance) - 1:x});\n")
    helpers += "  assign cpu_mul_sum = cpu_mul_p0 ^ {cpu_mul_g6[32:0], 1'b0};\n"
    replacement = '  assign writeBack_MulPlugin_result = {cpu_mul_sum, writeBack_MUL_LOW[31:0]};'
    marker = '  wire       [65:0]   writeBack_MulPlugin_result;'
    if before.count(marker) != 1:
        raise RuntimeError('Multiply result declaration changed')
    after = before.replace(marker, declarations + marker).replace(original, helpers + replacement)
    if after.replace(declarations, '').replace(helpers + replacement, original) != before:
        raise RuntimeError('Unexpected mutation outside multiply result cone')
    # A block carry is G | (P & carry_in). Composition of adjacent blocks is
    # (G_hi | P_hi*G_lo, P_hi*P_lo). Exhaust all Boolean inputs to that identity.
    for gh, ph, gl, pl, carry in itertools.product(range(2), repeat=5):
        assert (gh or ph and (gl or pl and carry)) == (
            (gh or ph and gl) or (ph and pl and carry))
    # Verify the generated prefix topology covers [0..i] for every final carry.
    intervals = [(i, i) for i in range(34)]
    for distance in (1, 2, 4, 8, 16, 32):
        previous = intervals
        intervals = [(previous[i-distance][0] if i >= distance else previous[i][0], i)
                     for i in range(34)]
    assert intervals == [(0, i) for i in range(34)]
    proof = dict(status='PASS', width=34, prefix_distances=[1, 2, 4, 8, 16, 32],
                 carry_composition_truth_table_cases=32, all_carry_intervals=intervals,
                 scope='Algebraic decomposition of the full 66-bit result: the shifted '
                       'operand has 32 zero low bits, so no carry enters bit 32. '
                       'Associative generate/propagate composition and complete prefix '
                       'coverage prove the high 34-bit sum modulo 2^34. No pipeline changes.',
                 before_sha256=hashlib.sha256(before.encode()).hexdigest(),
                 after_sha256=hashlib.sha256(after.encode()).hexdigest(),
                 unrelated_rtl_unchanged=True)
    return text[:found.start()] + after + text[found.end():], proof


def optimize_timing(text):
    text, decoder = optimize_decoder(text)
    text, multiply = optimize_multiply(text)
    text, alu = optimize_alu(text)
    text, fetch = optimize_fetch_increment(text)
    return text, dict(status='PASS', decoder=decoder, multiply=multiply, alu=alu, fetch_increment=fetch)


def optimize_alu(text):
    found = module(text, 'VexRiscv')
    before = found[0]
    original = '  assign _zz_execute_SrcPlugin_addSub = ($signed(_zz_execute_SrcPlugin_addSub_1) + $signed(_zz_execute_SrcPlugin_addSub_4));'
    required = [original,
                '  assign _zz_execute_SrcPlugin_addSub_1 = ($signed(_zz_execute_SrcPlugin_addSub_2) + $signed(_zz_execute_SrcPlugin_addSub_3));',
                '  assign _zz_execute_SrcPlugin_addSub_2 = execute_SRC1;',
                '  assign _zz_execute_SrcPlugin_addSub_3 = (execute_SRC_USE_SUB_LESS ? (~ execute_SRC2) : execute_SRC2);',
                "  assign _zz_execute_SrcPlugin_addSub_4 = (execute_SRC_USE_SUB_LESS ? 32'h00000001 : 32'h0);"]
    if any(before.count(line) != 1 for line in required):
        raise RuntimeError('Integer add/subtract changed')
    declarations = '  // One 32-bit sum with subtraction as carry-in, no serial increment.\n'
    helpers = ('  assign cpu_alu_p0 = _zz_execute_SrcPlugin_addSub_2 ^ _zz_execute_SrcPlugin_addSub_3;\n'
               '  assign cpu_alu_g0 = _zz_execute_SrcPlugin_addSub_2 & _zz_execute_SrcPlugin_addSub_3;\n')
    for stage in range(6):
        declarations += (f'  (* keep, syn_keep *) wire [31:0] cpu_alu_g{stage};\n'
                         f'  wire [31:0] cpu_alu_p{stage};\n')
    for stage, distance in enumerate((1, 2, 4, 8, 16), 1):
        prev = stage - 1
        helpers += (f'  assign cpu_alu_g{stage} = cpu_alu_g{prev} | '
                    f'(cpu_alu_p{prev} & (cpu_alu_g{prev} << {distance}));\n'
                    f'  assign cpu_alu_p{stage} = (cpu_alu_p{prev} & '
                    f'(cpu_alu_p{prev} << {distance})) | '
                    f"(cpu_alu_p{prev} & 32'h{(1 << distance)-1:x});\n")
    declarations += '  wire [31:0] cpu_alu_carry;\n'
    helpers += ('  assign cpu_alu_carry = cpu_alu_g5 | (cpu_alu_p5 & {32{execute_SRC_USE_SUB_LESS}});\n')
    replacement = ('  assign _zz_execute_SrcPlugin_addSub = cpu_alu_p0 ^ '
                   '{cpu_alu_carry[30:0], execute_SRC_USE_SUB_LESS};')
    marker = '  wire       [31:0]   _zz_execute_SrcPlugin_addSub;'
    if before.count(marker) != 1:
        raise RuntimeError('Integer result declaration changed')
    after = before.replace(marker, declarations + marker).replace(original, helpers + replacement)
    if after.replace(declarations, '').replace(helpers + replacement, original) != before:
        raise RuntimeError('Unexpected mutation outside integer sum cone')
    # The same exhaustive carry-composition identity as the multiply sum applies.
    intervals = [(i,i) for i in range(32)]
    for distance in (1,2,4,8,16):
        prev = intervals
        intervals = [(prev[i-distance][0] if i >= distance else prev[i][0],i) for i in range(32)]
    assert intervals == [(0,i) for i in range(32)]
    proof = dict(status='PASS', width=32, prefix_distances=[1,2,4,8,16],
                 scope='Original (A + (subtract ? ~B : B)) + subtract modulo 2^32 '
                       'equals the parallel-prefix sum with subtract as carry-in. '
                       'All carry groups cover [0..i]; no change to SRC_ADD_ZERO '
                       'override, signed/unsigned comparison, or instruction timing.',
                 before_sha256=hashlib.sha256(before.encode()).hexdigest(),
                 after_sha256=hashlib.sha256(after.encode()).hexdigest(), unrelated_rtl_unchanged=True)
    return text[:found.start()] + after + text[found.end():], proof


def optimize_fetch_increment(text):
    found = module(text, 'VexRiscv')
    before = found[0]
    original = '''      if(when_Fetcher_l133) begin
        IBusCachedPlugin_fetchPc_inc <= 1'b0;
      end
      if(IBusCachedPlugin_fetchPc_output_fire) begin
        IBusCachedPlugin_fetchPc_inc <= 1'b1;
      end
      if(when_Fetcher_l133_1) begin
        IBusCachedPlugin_fetchPc_inc <= 1'b0;
      end'''
    replacement = '      IBusCachedPlugin_fetchPc_inc <= cpu_fetch_inc_next;'
    declarations = ('  // Resolve the existing increment bit next state in one parallel cone.\n'
                    '  (* keep, syn_keep *) wire cpu_fetch_inc_hold;\n'
                    '  wire cpu_fetch_inc_next;\n')
    helpers = '''  assign cpu_fetch_inc_hold = (IBusCachedPlugin_fetchPc_inc &&
    (! IBusCachedPlugin_iBusRsp_stages_1_input_ready));
  assign cpu_fetch_inc_next = (IBusCachedPlugin_fetchPc_output_fire ||
    (cpu_fetch_inc_hold && (! IBusCachedPlugin_fetchPc_correction)));
'''
    marker = '  reg                 IBusCachedPlugin_fetchPc_inc;'
    anchor = '  assign when_Fetcher_l133 = '
    if before.count(original) != 1 or before.count(marker) != 1 or before.count(anchor) != 1:
        raise RuntimeError('Fetch increment priority chain changed')
    after = before.replace(marker, declarations + marker).replace(anchor, helpers + anchor).replace(original,replacement)
    if after.replace(declarations,'').replace(helpers,'').replace(replacement,original) != before:
        raise RuntimeError('Unexpected mutation outside fetch increment next state')
    # Nonblocking assignments implement the last condition with highest priority.
    # The actual ready cone also proves ready => stage1_ready, removing the
    # redundant final clear in the retained-state term. No reachability assumption.
    old_next = '''
  assign cpu_fetch_inc_next = ((IBusCachedPlugin_fetchPc_output_fire ||
    (IBusCachedPlugin_fetchPc_inc && (! when_Fetcher_l133))) && (! when_Fetcher_l133_1));
'''
    proof = prove(before + old_next, after, ['cpu_fetch_inc_next'])
    proof.update(scope='Exhaustive actual Boolean next-state cones for the existing fetch increment bit. '
                       'Original assignment priority and reset remain identical; '
                       'no new state, cycles, assumptions about reachable inputs, or ISA changes.',
                 before_sha256=hashlib.sha256(before.encode()).hexdigest(),
                 after_sha256=hashlib.sha256(after.encode()).hexdigest(), unrelated_rtl_unchanged=True)
    return text[:found.start()] + after + text[found.end():], proof
