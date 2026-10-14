"""读取暂停CPU后导出的0xA00000帧日志，输出CSV和分模式统计；不连接开发板。"""
import argparse
import csv
import json
import math
import struct
from pathlib import Path

FIELDS="serial logical_frame kind instances references work logic_ticks spawn_ticks collision_ticks build_ticks submit_ticks render_ticks present_wait_ticks estimate_ticks deadline_ticks miss cause visual_objects visual_max_error_q8 repeat_frames underflow_frames read_errors".split()
PERF="cycles render_busy engine_ar_wait engine_aw_wait engine_w_wait engine_r_wait engine_b_wait engine_r_beats engine_w_beats ddr_ar ddr_aw ddr_r ddr_w ddr_r_backpressure ddr_w_wait cpu_ar_wait cpu_aw_wait display_ar_wait display_r display_urgent read_full write_full read_occupied write_occupied cpu_r cpu_w engine_r_error engine_b_error ddr_ar_wait ddr_aw_wait submits completions".split()
RECORD=struct.Struct("<54I2Q6I")
NAMES=FIELDS+["perf_"+p for p in PERF]+["accepted_time","presented_time","objects","bullet_density","export_ticks","visual_work_ticks","binning_ticks","flush_ticks"]
MODES={0:"native",1:"interpolated",2:"predicted",3:"stress"}

def decode(path):
    data=path.read_bytes()
    if len(data)<64: raise ValueError("缺少日志头")
    magic,size,capacity,total,hz,width,height,pixel_hz=struct.unpack_from("<8I",data)
    if magic!=0x46524d37 or size!=RECORD.size or not hz or not pixel_hz or not capacity or len(data)<64+capacity*size:
        raise ValueError("日志版本、记录大小、时钟或导出范围不符")
    if total==0: raise ValueError("没有已提交日志")
    # Runtime serial zero is reserved; export before the 32-bit serial wraps.
    count=min(total,capacity); first=total-count+1; rows=[]
    for serial in range(first,total+1):
        row=dict(zip(NAMES,RECORD.unpack_from(data,64+((serial-1)%capacity)*size)))
        if row["serial"]!=serial or row["kind"] not in MODES: raise ValueError("环形日志不完整；暂停CPU并完成缓存回写后再导出")
        row["mode"]=MODES[row["kind"]]
        row["render_ms"]=row["render_ticks"]*1000/hz
        row["cpu_ms"]=(row["logic_ticks"]+row["build_ticks"]+row["submit_ticks"]+row["flush_ticks"])*1000/hz
        row["present_wait_ms"]=row["present_wait_ticks"]*1000/hz
        rows.append(row)
    return rows,dict(width=width,height=height,core_clock_hz=hz,pixel_clock_hz=pixel_hz,first_serial=first,last_serial=total)

def summarize(rows,metadata):
    output=dict(metadata=metadata,modes={})
    for kind,name in MODES.items():
        group=[r for r in rows if r["kind"]==kind]
        if not group: continue
        submitted=len(group)
        if kind==0:
            group=[r for i,r in enumerate(group) if i==0 or r["logical_frame"]!=group[i-1]["logical_frame"]]
        samples=sorted(r["render_ms"]+r["cpu_ms"] for r in group)
        def p(q): return samples[max(0,math.ceil(len(samples)*q)-1)]
        output["modes"][name]=dict(submitted_frames=submitted,distinct_state_frames=len(group),mean_work_ms=sum(samples)/len(samples),p95_work_ms=p(.95),
            p99_work_ms=p(.99),max_work_ms=samples[-1],deadline_risk_misses=sum(r["miss"] for r in group),
            max_display_authority_error_px=max(r["visual_max_error_q8"] for r in group)/256,
            note="CPU与渲染可重叠，work_ms之和仅为工作量指标，不能直接换算端到端FPS。")
        # Presentation intervals, rather than sums of overlapping pipeline stages.
        gaps=[(b["presented_time"]-a["presented_time"])*1000/metadata["pixel_clock_hz"] for a,b in zip(group,group[1:])]
        if gaps and min(gaps)>0:
            worst=sorted(gaps)[-max(1,math.ceil(len(gaps)*.01)):]
            output["modes"][name].update(presentation_fps=1000*len(gaps)/sum(gaps),one_percent_low=1000/(sum(worst)/len(worst)))
    output["repeat_frames_delta"]=(rows[-1]["repeat_frames"]-rows[0]["repeat_frames"])&0xffffffff
    output["underflow_frames_delta"]=(rows[-1]["underflow_frames"]-rows[0]["underflow_frames"])&0xffffffff
    output["read_errors_delta"]=(rows[-1]["read_errors"]-rows[0]["read_errors"])&0xffffffff
    output["native_logical_transitions"]=sum(b["kind"]==0 and b["logical_frame"]!=a["logical_frame"] for a,b in zip(rows,rows[1:]))
    output["claim_boundary"]="按模式分组，插值/预测不计入原生帧；单份日志不自动证明稳定60FPS或输入延迟。"
    return output

if __name__=="__main__":
    parser=argparse.ArgumentParser(); parser.add_argument("dump",type=Path); parser.add_argument("output_prefix",type=Path)
    args=parser.parse_args(); rows,meta=decode(args.dump); args.output_prefix.parent.mkdir(parents=True,exist_ok=True)
    with args.output_prefix.with_suffix(".csv").open("w",encoding="utf-8-sig",newline="") as f:
        writer=csv.DictWriter(f,fieldnames=list(rows[0])); writer.writeheader(); writer.writerows(rows)
    args.output_prefix.with_suffix(".json").write_text(json.dumps(summarize(rows,meta),ensure_ascii=False,indent=2)+"\n",encoding="utf-8")
