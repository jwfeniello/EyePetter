from pathlib import Path
import csv
import sys
import struct
import xml.etree.ElementTree as ET

def numbers(text):
    return bytes(int(x) for x in text.split("|") if x.strip())

for p in Path("raw").rglob("*.hair"):
    xml=ET.parse(p)
    data=numbers(xml.findtext(".//HairData/HairData"))
    n=int(xml.findtext(".//NumHairs"))
    assert len(data)==n*64
    out=Path("converted")/p
    out.mkdir(parents=True,exist_ok=True)
    (out/"records.bin").write_bytes(data)
    with (out/"records.csv").open("w",newline="") as f:
        w=csv.writer(f)
        w.writerow(["index"]+[f"float_{i:02x}" for i in range(0,40,4)]+["bytes_28_to_3f"])
        for i in range(n):
            w.writerow([i,*struct.unpack_from(">10f",data,i*64),data[i*64+40:(i+1)*64].hex()])
    base=xml.find(".//BaseTexture")
    if base is not None:
        w,h=(int(base.findtext(x)) for x in ("Width","Height"))
        pixels=numbers(base.findtext("BaseTexture"))
        assert len(pixels)==((w+3)//4)*((h+3)//4)*8 and int(base.findtext("Format"))==0x0600aae4
        hdr=struct.pack("<7I",124,0x81007,h,w,len(pixels),0,0)+bytes(44)
        hdr+=struct.pack("<II4s5I",32,4,b"DXT1",0,0,0,0,0)+struct.pack("<5I",4096,0,0,0,0)
        (out/"base.dds").write_bytes(b"DDS "+hdr+pixels)

disc = Path(sys.argv[1]) if len(sys.argv) > 1 else Path("work/disc")
p = next((f for f in disc.rglob("*") if f.suffix.lower() == ".trp"), None)
if p is None:
    sys.exit(0)
out=Path("converted/trophies")
out.mkdir(exist_ok=True,parents=True)
b=p.read_bytes()
n,stride=struct.unpack_from(">II",b,16)
for i in range(n):
    t=64+stride*i
    name=b[t:t+32].split(b"\0")[0].decode()
    off,length=struct.unpack_from(">QQ",b,t+32)
    assert off+length<=len(b) and Path(name).name==name
    (out/name).write_bytes(b[off:off+length])
