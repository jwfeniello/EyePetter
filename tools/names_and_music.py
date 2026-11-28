from pathlib import Path
import csv
import json
import struct
import zlib
from collections import defaultdict

def recover_names():
    wanted=set()
    for p in Path("converted/raw").rglob("*.skel.gltf"):
        wanted.update(int(n["name"][6:],16) for n in json.loads(p.read_bytes())["nodes"])
    found=defaultdict(set)
    for p in Path("converted/raw").rglob("*.hkb.json"):
        doc=json.loads(p.read_bytes())
        for obj in doc["objects"]:
            name=obj["fields"].get("name")
            if not isinstance(name,str):continue
            parts=[name,name.rsplit("|",1)[-1],name.rsplit(":",1)[-1]]
            for part in parts:
                for key in (part.lower(),part):
                    h=zlib.crc32(key.encode())^0xffffffff
                    if h in wanted:found[h].add(key)
    with open("bone_names.csv","w",newline="",encoding="utf8") as f:
        writer=csv.writer(f);writer.writerow(("joint_id","matched_names"))
        for h in sorted(wanted):writer.writerow((f"{h:08x}","|".join(sorted(found[h]))))
    return found

def wacd():
    with open("music_status.csv","w",newline="") as f:
        w=csv.writer(f);w.writerow(("source","sections","unresolved"))
        for root in (Path("raw"),Path("nested")):
            for p in root.rglob("*.wacd"):
                b=p.read_bytes()
                off=int.from_bytes(b[-4:],"big")
                entries=[];errors=[]
                if off>=len(b) or (len(b)-4-off)%12:
                    w.writerow((p,0,"directory"));continue
                for k,pos,size in struct.iter_unpack(">4sII",b[off:-4]):
                    name=k.decode("ascii",errors="backslashreplace")
                    entry=dict(tag=name,offset=pos,size=size)
                    if pos+size<=off:
                        data=b[pos:pos+size]
                        entry["hex"]=data.hex()
                        if name=="STRL":
                            import re
                            entry["strings"]=[m.decode("ascii") for m in re.findall(rb"[ -~]{3,}",data)]
                    elif pos!=0xffffffff:errors.append(name)
                    entries.append(entry)
                dest=(Path("converted")/p).with_suffix(".wacd.json")
                dest.parent.mkdir(parents=True,exist_ok=True)
                dest.write_text(json.dumps(entries,separators=(",",":")))
                w.writerow((p,len(entries),",".join(errors)))

if __name__=="__main__":
    recover_names()
    wacd()
