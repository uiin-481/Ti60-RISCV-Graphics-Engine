"""将实时输入日志转为事件回放文件和CSV；不运行游戏或硬件。"""
import argparse
import csv
import json
import struct
from pathlib import Path


def decode(data):
    if len(data)<64:
        raise ValueError("缺少输入日志头")
    magic,seed,capacity,count,overflow,hz=struct.unpack_from("<6I",data)
    if magic!=0x494e5035 or hz!=60 or count>capacity or overflow or not count:
        raise ValueError("日志版本、频率、数量无效，或录制已溢出；不能生成完整回放")
    if len(data)<64+count*16:
        raise ValueError("导出范围未包含全部已记录输入")
    records=[]
    for i in range(count):
        sequence,held,pressed,released=struct.unpack_from("<4I",data,64+i*16)
        if sequence!=i or (held|pressed|released)&~511:
            raise ValueError("输入序号或按键掩码损坏")
        records.append((held,pressed,released))
    return seed,hz,records


def main():
    parser=argparse.ArgumentParser()
    parser.add_argument("dump",type=Path)
    parser.add_argument("output_prefix",type=Path)
    args=parser.parse_args()
    seed,hz,records=decode(args.dump.read_bytes())
    args.output_prefix.parent.mkdir(parents=True,exist_ok=True)
    with args.output_prefix.with_suffix(".gme").open("wb") as out:
        out.write(struct.pack("<4I",0x31454d47,seed,len(records),hz))
        for record in records:
            out.write(struct.pack("<3I",*record))
    with args.output_prefix.with_suffix(".csv").open("w",encoding="utf-8-sig",newline="") as out:
        writer=csv.writer(out)
        writer.writerow(("input_tick","held","pressed","released"))
        writer.writerows((i,*r) for i,r in enumerate(records))
    args.output_prefix.with_suffix(".json").write_text(json.dumps({
        "format":"GME1", "seed":seed,"samples":len(records),"logic_hz":hz,
        "note":"输入按固定逻辑步采样；不包含原始物理边沿时间，不能据此报告输入延迟。"
    },ensure_ascii=False,indent=2)+"\n",encoding="utf-8")


if __name__=="__main__":
    main()
