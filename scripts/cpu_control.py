"""Equivalent combinational look-ahead for the generated VexRiscv stall cone."""
import hashlib
import re


class BooleanCone:
    """Expand the actual scalar RTL cone; retain pipeline-local halts as inputs."""
    def __init__(self, text):
        self.drivers=dict(re.findall(r'^  assign (\w+) = ([^;]+);',text,re.M))
        for name,condition in re.findall(
                r"always @\(\*\) begin\s+(\w+) = 1'b0;\s+if\((\w+)\) begin\s+"
                r"\1 = 1'b1;\s+end\s+end",text):
            self.drivers[name]=condition
        self.primary={f'{stage}_arbitration_{kind}'
                      for stage in ('decode','execute','memory','writeBack')
                      for kind in ('haltItself','haltByOther')}
        self.primary.update(('IBusCachedPlugin_fetchPc_booted',
                             'IBusCachedPlugin_fetchPc_correction',
                             'IBusCachedPlugin_iBusRsp_stages_1_halt',
                             'IBusCachedPlugin_iBusRsp_stages_2_halt'))
        self.memo={}

    @staticmethod
    def combine(op,a,b):
        if op=='and':
            if a==0 or b==0: return 0
            if a==1: return b
            if b==1: return a
        if op=='or':
            if a==1 or b==1: return 1
            if a==0: return b
            if b==0: return a
        if a==b: return a
        return (op,a,b)

    def signal(self,name):
        if name in self.memo: return self.memo[name]
        if name in self.primary or name not in self.drivers: return ('input',name)
        result=self.parse(self.drivers[name])
        self.memo[name]=result
        return result

    def parse(self,expression):
        tokens=re.findall(r"1'b[01]|\|\||&&|[!|(){},]|\w+",expression)
        if ''.join(tokens)!=re.sub(r'\s+','',expression):
            raise RuntimeError('Unsupported control expression: '+expression)
        position=0

        def unary():
            nonlocal position
            token=tokens[position]; position+=1
            if token=='!':
                value=unary()
                return 1-value if isinstance(value,int) else ('not',value)
            if token=='(':
                value=disjunction()
                if tokens[position]!=')': raise RuntimeError('Unbalanced control expression')
                position+=1
                return value
            if token=='|':
                if tokens[position]!='{': raise RuntimeError('Expected reduction concatenation')
                position+=1
                value=disjunction()
                while tokens[position]==',':
                    position+=1; value=self.combine('or',value,disjunction())
                if tokens[position]!='}': raise RuntimeError('Unbalanced control reduction')
                position+=1
                return value
            if token in ("1'b0","1'b1"): return int(token[-1])
            return self.signal(token)

        def conjunction():
            nonlocal position
            value=unary()
            while position<len(tokens) and tokens[position]=='&&':
                position+=1; value=self.combine('and',value,unary())
            return value

        def disjunction():
            nonlocal position
            value=conjunction()
            while position<len(tokens) and tokens[position]=='||':
                position+=1; value=self.combine('or',value,conjunction())
            return value

        result=disjunction()
        if position!=len(tokens): raise RuntimeError('Unconsumed control expression')
        return result


def prove(before,after,targets):
    old,new=BooleanCone(before),BooleanCone(after)
    cones=[(name,old.signal(name),new.signal(name)) for name in targets]
    inputs=set()
    def collect(node):
        if isinstance(node,int): return
        if node[0]=='input': inputs.add(node[1]); return
        for part in node[1:]: collect(part)
    for _,a,b in cones: collect(a); collect(b)
    names=sorted(inputs)
    if len(names)>16: raise RuntimeError('Control cone grew beyond the reviewed 16-input bound')
    cases=1<<len(names); mask=(1<<cases)-1
    columns={}
    for i,name in enumerate(names):
        block=1<<i; pattern=(1<<block)-1
        columns[name]=sum(pattern<<start for start in range(block,cases,2*block))
    def evaluate(node):
        if isinstance(node,int): return mask if node else 0
        if node[0]=='input': return columns[node[1]]
        if node[0]=='not': return mask^evaluate(node[1])
        a,b=evaluate(node[1]),evaluate(node[2])
        return a&b if node[0]=='and' else a|b
    for name,a,b in cones:
        difference=evaluate(a)^evaluate(b)
        if difference:
            index=(difference&-difference).bit_length()-1
            witness={name:bool(index&(1<<i)) for i,name in enumerate(names)}
            raise RuntimeError(f'CPU control equivalence failed for {name}: {witness}')
    return dict(status='PASS',inputs=names,combinations=cases,targets=list(targets),
                scope='Exhaustive two-state equivalence of the actual scalar RTL cones; '
                      'no added registers, pipeline cycles, ISA or cache protocol changes.')


def optimize_control(netlist):
    match=re.search(r'^module VexRiscv\s*\(.*?^endmodule',netlist,re.S|re.M)
    if match is None: raise RuntimeError('Generated VexRiscv module changed')
    before=match[0]; after=before
    marker='  wire                when_Fetcher_l160;'
    declarations='''  // Compute local holds before the late data-cache writeback stall arrives.
  (* keep, syn_keep *) wire cpu_execute_local_hold;
  (* keep, syn_keep *) wire cpu_decode_local_hold;
  (* keep, syn_keep *) wire cpu_fetch_local_ready;
'''
    if after.count(marker)!=1: raise RuntimeError('Fetcher declaration changed')
    after=after.replace(marker,declarations+marker)
    original={
        'execute_arbitration_isStuck':'(execute_arbitration_haltItself || execute_arbitration_isStuckByOthers)',
        'decode_arbitration_isStuck':'(decode_arbitration_haltItself || decode_arbitration_isStuckByOthers)',
        'when_Fetcher_l160':'(IBusCachedPlugin_fetchPc_booted && ((IBusCachedPlugin_fetchPc_output_ready || IBusCachedPlugin_fetchPc_correction) || IBusCachedPlugin_fetchPc_pcRegPropagate))',
    }
    replacements={
        'execute_arbitration_isStuck':'(cpu_execute_local_hold || writeBack_arbitration_haltItself)',
        'decode_arbitration_isStuck':'(cpu_decode_local_hold || writeBack_arbitration_haltItself)',
        'when_Fetcher_l160':'((IBusCachedPlugin_fetchPc_booted && IBusCachedPlugin_fetchPc_correction) || (cpu_fetch_local_ready && (! writeBack_arbitration_haltItself)))',
    }
    helpers='''  assign cpu_execute_local_hold = |{execute_arbitration_haltItself, execute_arbitration_haltByOther,
    memory_arbitration_haltItself, memory_arbitration_haltByOther, writeBack_arbitration_haltByOther};
  assign cpu_decode_local_hold = |{decode_arbitration_haltItself, decode_arbitration_haltByOther,
    execute_arbitration_haltItself, execute_arbitration_haltByOther,
    memory_arbitration_haltItself, memory_arbitration_haltByOther, writeBack_arbitration_haltByOther};
  assign cpu_fetch_local_ready = (IBusCachedPlugin_fetchPc_booted && (! cpu_decode_local_hold) &&
    (! IBusCachedPlugin_iBusRsp_stages_1_halt) && (! IBusCachedPlugin_iBusRsp_stages_2_halt));
'''
    for name,expression in original.items():
        statement=f'  assign {name} = {expression};'
        if after.count(statement)!=1: raise RuntimeError('CPU control driver changed: '+name)
        after=after.replace(statement,f'  assign {name} = {replacements[name]};')
    anchor='  assign when_Fetcher_l160 = '
    after=after.replace(anchor,helpers+anchor,1)
    proof=prove(before,after,original)
    # Only these three combinational drivers and their helper wires may change.
    restored=after.replace(declarations,'').replace(helpers,'')
    for name,expression in replacements.items():
        restored=restored.replace(f'  assign {name} = {expression};',
                                  f'  assign {name} = {original[name]};')
    if restored!=before: raise RuntimeError('Unreviewed CPU mutation outside the control cone')
    proof.update(before_sha256=hashlib.sha256(before.encode()).hexdigest(),
                 after_sha256=hashlib.sha256(after.encode()).hexdigest(),
                 unrelated_rtl_unchanged=True)
    return netlist[:match.start()]+after+netlist[match.end():],proof
