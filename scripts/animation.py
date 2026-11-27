"""Export AC11 float and constant keys. Preserve custom channels in a JSON companion."""
import base64
import copy
import csv
import json
import math
import struct
from collections import defaultdict
from pathlib import Path
import numpy as np
from packed_keys import packed_values

TRS = {0xb5ef9c88:("translation",3),0xc876adf3:("rotation",4),0x13b9da7b:("scale",3)}


def rel(data, offset):
    return offset + struct.unpack_from(">I",data,offset)[0]


def read_clip(b):
    duration,items,blocks,channels = struct.unpack_from(">f3H",b,8)
    counts = struct.unpack_from(">5H",b,80)
    if b[:4]!=b"AC11" or sum(counts)!=channels:
        raise ValueError("Unsupported channel layout")
    bindings = {}
    for i in range(items):
        record = rel(b,36)+12*i
        item,count = struct.unpack_from(">II",b,record)
        mapping = rel(b,record+8)
        for j in range(count):
            name,track = struct.unpack_from(">BH",b,mapping+3*j)
            name = struct.unpack_from(">I",b,rel(b,40)+4*name)[0]
            bindings[track] = (item,name)
    curves = []
    for i in range(counts[0]+counts[1]):
        index = i if i<counts[0] else struct.unpack_from(">H",b,rel(b,24)+2*(i-counts[0]))[0]
        curves.append({0.:struct.unpack_from(">4f",b,rel(b,20)+index*16)})
    dynamic = sum(counts[2:])
    curves.extend({} for _ in range(dynamic))
    for j in range(blocks):
        entry = rel(b,28)+12*j
        table = rel(b,entry+4)
        mode,count,origin,step = struct.unpack_from(">HHff",b,table)
        if count!=dynamic or mode not in (0,1,2):
            raise ValueError("Unexpected time block")
        times = (table+16+8*count+15)&~15
        for i in range(dynamic):
            field = table+16+8*i
            intervals, start = struct.unpack_from(">HH",b,field)
            first = int.from_bytes(b[field-4:field-1],"big")
            track = counts[0]+counts[1]+i
            if i >= counts[2]+counts[3]:
                bit_index=struct.unpack_from(">I",b,field-4)[0]
                values=packed_values(b,i-counts[2]-counts[3],bit_index,intervals+1)
            for k in range(intervals+1):
                fmt = (">f",">B",">H")[mode]
                tick = struct.unpack_from(fmt,b,times+(start+k)*struct.calcsize(fmt))[0]
                time = tick if mode==0 else origin+step*tick
                if i<counts[2]:
                    val = struct.unpack_from(">8f",b,rel(b,52)+32*(first+k))
                elif i<counts[2]+counts[3]:
                    val = struct.unpack_from(">8e",b,rel(b,56)+16*(first+k))
                else:
                    val = values[k]
                curves[track][round(time,5)] = val
    return duration,counts,bindings,curves


def rigs():
    unique = {}
    for p in Path("converted/raw").rglob("*.skel.gltf"):
        doc = json.loads(p.read_bytes())
        keys = tuple(node["name"] for node in doc["nodes"])
        if keys not in unique:
            unique[keys] = (set(int(k[6:],16) for k in keys),[])
        unique[keys][1].append(p)
    return list(unique.values())


def export(p, pool):
    duration,counts,bindings,curves = read_clip(p.read_bytes())
    target = (Path("converted")/p).with_suffix(".anim")
    target.parent.mkdir(parents=True,exist_ok=True)
    bone_ids = {bone for bone,prop in bindings.values() if prop in TRS}
    best_score = max((len(bone_ids & ids) for ids,_ in pool),default=0)
    candidates = [path for ids,paths in pool if best_score and len(bone_ids & ids)==best_score for path in paths]
    def rank(q):
        a,b=p.as_posix().lower().split("/"),q.as_posix().lower().split("/")[1:]
        common=0
        for x,y in zip(a,b):
            if x!=y:break
            common+=1
        return (q.name.lower()==p.stem.lower()+".skel.gltf", q.name.lower()=="pet1_child.skel.gltf" and "pet1_child" in a, common, -len(q.parts))
    rig = max(candidates,key=rank) if candidates else None
    doc = json.loads(rig.read_bytes()) if rig else dict(asset={"version":"2.0"},nodes=[],scene=0,scenes=[{"nodes":[]}])
    nodes = {int(node["name"][6:],16):i for i,node in enumerate(doc["nodes"])}
    blob=bytearray()
    tracks=[]
    samplers=[]
    custom=[]
    views=[]
    access=[]
    def append(vals,kind):
        data=np.asarray(vals,dtype="<f4")
        views.append(dict(buffer=0,byteOffset=len(blob),byteLength=data.nbytes))
        blob.extend(data.tobytes())
        a=dict(bufferView=len(views)-1,componentType=5126,type=kind,count=len(vals))
        if kind=="SCALAR":
            a.update(min=[float(data.min())],max=[float(data.max())])
        access.append(a)
        return len(access)-1
    for idx,(bone,prop) in bindings.items():
        curve=curves[idx]
        if not curve:continue
        if prop not in TRS:
            custom.append(dict(item=f"{bone:08x}",channel=f"{prop:08x}",keys=sorted(curve.items())))
            continue
        name,dim=TRS[prop]
        if bone not in nodes:
            nodes[bone]=len(doc["nodes"])
            doc["scenes"][0]["nodes"].append(nodes[bone])
            doc["nodes"].append(dict(name=f"joint_{bone:08x}"))
        keyframes=sorted(curve.items())
        times=[t for t,_ in keyframes]
        vals=np.array([v[:dim] for _,v in keyframes])
        if not np.isfinite(vals).all():
            raise ValueError("Nonfinite key")
        if name=="rotation":
            lengths=np.linalg.norm(vals,axis=1)
            invalid=np.nonzero(lengths<0.0001)[0]
            if len(invalid):
                good=np.nonzero(lengths>=0.0001)[0]
                for k in invalid:
                    vals[k]=vals[good[np.argmin(abs(np.asarray(times)[good]-times[k]))]] if len(good) else doc["nodes"][nodes[bone]].get("rotation",[0,0,0,1])
                lengths=np.linalg.norm(vals,axis=1)
                doc.setdefault("extras",{}).setdefault("approximatedRotationKeys",[]).append({"joint":f"{bone:08x}","times":[times[k] for k in invalid]})
            vals/=lengths[:,None]
        if min(times)<0:
            raise ValueError("Negative key time")
        samplers.append(dict(input=append(times,"SCALAR"),output=append(vals,"VEC"+str(dim)),interpolation="LINEAR"))
        tracks.append(dict(sampler=len(samplers)-1,target=dict(node=nodes[bone],path=name)))
    recover=sum(bool(v) for v in curves)
    packed=counts[3]+counts[4]
    if custom:
        target.with_suffix(".anim.custom.json").write_text(json.dumps(custom,separators=(",",":"),allow_nan=False))
    if tracks:
        doc.update(animations=[dict(name=p.stem,channels=tracks,samplers=samplers)],accessors=access,bufferViews=views,
                   buffers=[dict(byteLength=len(blob),uri="data:application/octet-stream;base64,"+base64.b64encode(blob).decode())])
        target.with_suffix(".anim.gltf").write_text(json.dumps(doc,separators=(",",":"),allow_nan=False))
    return (duration,len(bindings),recover,packed,len(tracks),rig or "")


if __name__=="__main__":
    pool=rigs()
    with open("animation_status.csv","w",newline="") as out:
        w=csv.writer(out)
        w.writerow(("source","duration","bindings","decoded","packed","exported_trs","inferred_rig","error"))
        for p in Path("raw").rglob("*.anim"):
            try:w.writerow((p,*export(p,pool),""))
            except (ValueError,IndexError,KeyError,struct.error) as err:w.writerow((p,"","","","","","",str(err)))
