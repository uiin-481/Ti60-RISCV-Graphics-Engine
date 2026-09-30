"""统计场景实际素材大小、引用频率、透明率和128字节工作集，不运行渲染。"""
import argparse
import json
import struct
from pathlib import Path
from collections import Counter

def analyze(path):
    doc=json.loads(path.read_text(encoding="utf-8"))
    uses=Counter(int(i["asset"],0) if isinstance(i["asset"],str) else i["asset"] for i in doc["instances"])
    assets=[]
    for index,entry in enumerate(doc["assets"]):
        meta_path=(path.parent/entry["metadata"]).resolve()
        m=json.loads(meta_path.read_text(encoding="utf-8")); data=meta_path.with_suffix(".bin").read_bytes()
        w,h,stride=m["width"],m["height"],m["stride"]
        if w<=0 or h<=0 or stride<w*2 or stride%16 or len(data)!=((stride*h+127)&~127):
            raise ValueError(f"素材布局不合法: {meta_path}")
        transparent=sum(struct.unpack_from("<H",data,y*stride+x*2)[0]==m["color_key"] for y in range(h) for x in range(w))
        assets.append(dict(asset=index,metadata=entry["metadata"],references=uses[index],width=w,height=h,
                           pixel_bytes=w*h*2,allocation_bytes=len(data),cache_lines=len(data)//128,
                           transparent_pixels=transparent,transparent_ratio=transparent/(w*h),
                           row_read_beats=(w*2+15)//16*h))
    ranked=sorted(assets,key=lambda a:(-a["references"],a["asset"]))
    pinned=[]; used=0
    for a in ranked:
        if not a["references"] or used+a["allocation_bytes"]>32768: break
        pinned.append(a["asset"]); used+=a["allocation_bytes"]
    return dict(source=str(path),cache_bytes=32768,assets=assets,
                total_allocated_bytes=sum(a["allocation_bytes"] for a in assets),
                referenced_working_set_bytes=sum(a["allocation_bytes"] for a in assets if a["references"]),
                hot_first_order=[a["asset"] for a in ranked],pin_candidates=pinned,pinned_bytes=used,
                boundary="引用次数来自该场景，不是长期实测频率；未测缓存冲突、帧率或图集净收益。")

if __name__=="__main__":
    parser=argparse.ArgumentParser(); parser.add_argument("scene",type=Path); parser.add_argument("output",type=Path)
    args=parser.parse_args(); result=analyze(args.scene)
    args.output.parent.mkdir(parents=True,exist_ok=True)
    args.output.write_text(json.dumps(result,ensure_ascii=False,indent=2)+"\n",encoding="utf-8")
