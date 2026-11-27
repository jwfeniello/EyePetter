"""Rebuild this disc's PPU ELF for offline inspection of asset readers."""
from pathlib import Path
import struct
import re
import zlib
from Crypto.Cipher import AES

b = Path("work/disc/PS3_GAME/USRDIR/EBOOT.BIN").read_bytes()
def u64(pos):
    return int.from_bytes(b[pos:pos+8],"big")
def ctr(key,iv,data):
    return AES.new(key,AES.MODE_CTR,nonce=b"",initial_value=int.from_bytes(iv,"big")).decrypt(data)

key,iv = re.search(r'0x0001, KEY_APP,\s*"(\w+)",\s*"(\w+)"',Path("work/key_vault.cpp").read_text()).groups()
p = 32+int.from_bytes(b[12:16],"big")
info = AES.new(bytes.fromhex(key),AES.MODE_CBC,bytes.fromhex(iv)).decrypt(b[p:p+64])
assert info[16:32]==bytes(16)
m = ctr(info[:16],info[32:48],b[p+64:u64(16)])
n = int.from_bytes(m[12:16],"big")
keys = m[32+48*n:]
elf = b[u64(0x30):u64(0x30)+64]
ph = u64(0x38)
sh = u64(0x40)
with open("work/EBOOT.elf","wb") as dest:
    dest.write(elf)
    dest.seek(int.from_bytes(elf[32:40],"big"))
    dest.write(b[ph:ph+56*int.from_bytes(elf[56:58],"big")])
    for i in range(n):
        off,size,typ,idx,hashed,sha,enc,k,v,comp = struct.unpack_from(">QQ8I",m,32+48*i)
        data=b[off:off+size]
        if enc==3:
            data=ctr(keys[16*k:16*k+16],keys[16*v:16*v+16],data)
        if comp==2:
            data=zlib.decompress(data)
        if typ==2:
            dest.seek(u64(ph+idx*56+8))
            dest.write(data)
    dest.seek(int.from_bytes(elf[40:48],"big"))
    dest.write(b[sh:sh+64*int.from_bytes(elf[60:62],"big")])
