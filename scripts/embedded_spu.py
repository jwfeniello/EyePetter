from pathlib import Path
import re
import struct

out=Path("work/spu")
out.mkdir(exist_ok=True)
b=Path("work/EBOOT.elf").read_bytes()
for hit in re.finditer(b"\x7fELF\x01\x02\x01",b):
    o=hit.start()
    if b[o+18:o+20]!=b"\x00\x17":continue
    ph,sh=struct.unpack_from(">II",b,o+28)
    phsize,n,shsize,m=struct.unpack_from(">4H",b,o+42)
    end=max(52,ph+phsize*n,sh+shsize*m)
    for i in range(n):
        pos=o+ph+i*phsize
        end=max(end,int.from_bytes(b[pos+4:pos+8],"big")+int.from_bytes(b[pos+16:pos+20],"big"))
    for i in range(m):
        pos=o+sh+i*shsize
        if int.from_bytes(b[pos+4:pos+8],"big")!=8:
            off,size=struct.unpack_from(">II",b,pos+16)
            end=max(end,off+size)
    if o+end>len(b):raise ValueError(o)
    path=out/f"{o:08x}.elf"
    path.write_bytes(b[o:o+end])
    names=re.findall(rb"[ -~]{8,}",b[o:o+end])
    print(path,end,[s[:100] for s in names if b"Ribbon" in s or b"fur" in s.lower() or b"anim" in s.lower()][:4])
