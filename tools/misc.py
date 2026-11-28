from pathlib import Path
import csv
import struct
import json
import re
import math
from PIL import Image
import numpy as np


def font(p,out):
    b=p.read_bytes()
    n,k,w,h=struct.unpack_from(">4I",b,12)
    modern=b[8]==2
    columns=k
    if modern:
        columns,w,h=struct.unpack_from(">3I",b,20)
    header=68 if modern else 64
    stride=28 if modern else 20
    lookup=struct.unpack_from(">I",b,header-4)[0]
    start=header+4*lookup
    if len(b)!=start+stride*n+4*k*columns:
        raise ValueError("font layout")
    record=[]
    for i in range(n):
        code,index,offset,width,bearing,advance=struct.unpack_from(">HHIIff",b,start+stride*i)
        record.append(dict(unicode=code,index=index,stripOffset=offset,width=width,bearing=bearing,advance=advance))
        if modern:record[-1]["kerningIndices"]=struct.unpack_from(">ii",b,start+stride*i+20)
    out.mkdir(exist_ok=True,parents=True)
    (out/"glyphs.json").write_text(json.dumps({"textureWidth":w,"textureHeight":h,"glyphs":record,"lookup":np.frombuffer(b,">i4",lookup,header).tolist()}))
    if k:
        np.savetxt(out/"kerning.csv",np.frombuffer(b,">f4",k*columns,start+stride*n).reshape(k,columns),delimiter=",",fmt="%.6g")
    texture=(Path("converted")/p).with_suffix(".dds")
    if not texture.exists():texture=p.with_suffix(".dds")
    if texture.exists():
        try:
            with Image.open(texture) as im:im.save(out/"atlas.png")
        except NotImplementedError:
            d=texture.read_bytes()
            if struct.unpack_from("<I",d,80)[0]!=2 or struct.unpack_from("<I",d,88)[0]!=8:raise
            Image.frombytes("L",(w,h),d[128:128+w*h]).save(out/"atlas.png")


def shaders(p,out):
    b=p.read_bytes()
    magic,version,n,links=struct.unpack_from(">4I",b)
    if magic!=0xabab:raise ValueError("shader dictionary")
    out.mkdir(exist_ok=True,parents=True)
    pos=16
    for i in range(n):
        ident,size=struct.unpack_from(">II",b,pos)
        payload=b[pos+8:pos+8+size]
        if payload[:3]!=b"SHO" or len(payload)!=size:raise ValueError("shader member")
        (out/f"{i:04}_{ident:08x}.sho").write_bytes(payload)
        pos+=8+size
    width=8 if version==5 else 12
    if len(b)-pos!=links*width:raise ValueError("shader bindings")
    with (out/"bindings.csv").open("w",newline="") as stream:
        w=csv.writer(stream);w.writerow([f"word{i}" for i in range(width//4)]);w.writerows(struct.iter_unpack(">"+"I"*(width//4),b[pos:]))


def main():
    with open("misc_status.csv","w",newline="") as out:
        log=csv.writer(out);log.writerow(("source","result"))
        for r in csv.DictReader(open("manifest.csv")):
            p=Path("raw")/r["path"]
            dest=Path("converted")/p
            try:
                if p.suffix==".dict":shaders(p,dest)
                elif p.suffix==".fnt":font(p,dest)
                elif p.suffix==".raw":
                    b=p.read_bytes();size=re.search(r"(\d+)x(\d+)",p.stem)
                    w,h=map(int,size.groups()) if size else (math.isqrt(len(b)),)*2
                    if len(b) not in (w*h,w*h+1):raise ValueError("marker dimensions")
                    dest.parent.mkdir(exist_ok=True,parents=True)
                    Image.frombytes("L",(w,h),b[:w*h]).save(dest.with_suffix(".raw.png"))
                else:continue
                log.writerow((p,"ok"))
            except (ValueError,struct.error,OSError) as e:log.writerow((p,str(e)))

if __name__=="__main__":main()
