"""Compare a binning candidate with the frozen original and bucket oracle."""
import ctypes as ct
import hashlib
import json
from pathlib import Path
import random
import struct
import subprocess
import sys

OUT=Path(__file__).resolve().parent; ROOT=OUT.parents[2]
sys.path.insert(0,str(ROOT/'tools'))
from scene_format import asset_bytes,instance_bytes,bins,HEADER
from generate_scene_fixtures import c_bins
functions=[];hashes={}
for name,source in [('original',OUT/'baseline_source/software/drivers/scene_bins.c'),('candidate',ROOT/'software/drivers/scene_bins.c')]:
    dll=OUT/(name+'_bins.dll')
    subprocess.run(['C:/msys64/ucrt64/bin/gcc.exe','-std=c11','-O2','-Wall','-Wextra','-Werror','-shared','-I',str(ROOT/'software/include'),str(source),'-o',str(dll)],check=True)
    f=ct.CDLL(str(dll)).engine_build_tiles
    f.argtypes=[ct.c_void_p,ct.c_uint32,ct.c_void_p,ct.c_uint32,ct.c_uint32,ct.c_uint32,ct.c_void_p,ct.c_uint32,ct.c_void_p,ct.c_uint32,ct.c_void_p,ct.c_uint32,ct.c_void_p,ct.c_void_p,ct.c_void_p,ct.c_void_p]
    f.restype=ct.c_int;functions.append(f);hashes[name]=hashlib.sha256(source.read_bytes()).hexdigest()
rng=random.Random(0x145cc)
for case in range(240):
    w,h=rng.choice([(1,1),(67,37),(1280,720)])
    aa=[dict(address=0x10000+k*0x10000,width=rng.randrange(1,100),height=rng.randrange(1,100),stride=208,mode=rng.randrange(4),alpha=rng.choice([0,1,128,255])) for k in range(64)]
    ii=[dict(x=rng.randrange(-100,w+100),y=rng.randrange(-100,h+100),asset=rng.randrange(64),draw_order=k//3,alpha=rng.choice([0,1,128,255])) for k in range(rng.choice([0,1,32,1000,2048]))]
    hh,rr=bins(aa,ii,w,h)
    expected=(0,len(rr),b''.join(HEADER.pack(*x) for x in hh),rr)
    for f in functions:assert c_bins(f,aa,ii,len(rr),w,h)==expected
    for f in functions:assert c_bins(f,aa,ii,0,w,h)[:2]==((-4,0) if rr else (0,0))
# The cache must not hide malformed descriptors, flags, order, or high indices.
bad_cases=0
for index in (0,31,32,63):
    for field in ('width','height','mode','address','stride','reserved','flags','order','index'):
        aa=bytearray(b''.join(asset_bytes(dict(address=0x10000+k*128,width=8,height=8,stride=16)) for k in range(64)))
        ii=bytearray(b''.join(instance_bytes(dict(x=0,y=0,asset=index),k) for k in range(40)))
        if field in ('width','height'):struct.pack_into('<H',aa,index*32+(8 if field=='width' else 10),0)
        elif field=='mode':aa[index*32+14]=4
        elif field in ('address','stride','reserved'):struct.pack_into('<I',aa,index*32+{'address':0,'stride':4,'reserved':20}[field],1)
        elif field=='flags':ii[39*16+7]=2
        elif field=='order':struct.pack_into('<I',ii,39*16+8,0)
        else:struct.pack_into('<H',ii,39*16+4,64)
        results=[]
        for f in functions:
            a=ct.create_string_buffer(bytes(aa));v=ct.create_string_buffer(bytes(ii))
            t=(ct.c_uint32*2)();r=(ct.c_uint32*40)();s=(ct.c_uint32*81)();n=ct.c_uint32();work=ct.c_uint32()
            rc=f(a,64,v,40,32,32,t,1,r,40,s,81,ct.byref(n),ct.byref(work),None,None)
            results.append((rc,n.value,work.value,bytes(t),bytes(r),bytes(s)))
        assert results[0]==results[1] and results[1][0]==-2,(index,field,results)
        bad_cases+=1
result=dict(status='PASS',random_scenes=240,invalid_cases=bad_cases,source_sha256=hashes)
(OUT/'validation_cache_checks.json').write_text(json.dumps(result,indent=2)+'\n')
print(result)
