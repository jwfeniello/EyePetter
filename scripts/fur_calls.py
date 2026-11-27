from pathlib import Path
import re
import struct

b=Path("work/EBOOT.elf").read_bytes()
anchor=b.index(b"00004b48 Etc::Fur")
mapdata=b[b.rfind(b"\0",0,anchor)+1:b.index(b"\0",anchor)]
Path("fur_spu_symbols.txt").write_bytes(mapdata)
symbols={int(k,16):v.decode() for k,v in re.findall(rb"(?m)^([0-9a-f]{8}) ([^\r\n]+)",mapdata)}
base=0x1e68080
lines=[]
for addr in sorted(symbols):
    if "Etc::Fur::" not in symbols[addr]:continue
    end=min(x for x in symbols if x>addr)
    for pc in range(addr,end,4):
        op=struct.unpack_from(">I",b,base+pc)[0]
        if op>>24!=0x33:continue
        dest=pc+4*((((op>>7)&65535)^32768)-32768)
        if dest in symbols:
            lines.append(f"{pc:08x} {symbols[addr]} -> {dest:08x} {symbols[dest]}")
Path("fur_calls.txt").write_text("\n".join(lines)+"\n")
print("\n".join(x for x in lines if "->" in x and "::Fur::" in x.split("->")[1]))
