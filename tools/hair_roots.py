"""Recover baked hair-root locations and check the fur UV against the model stream."""
from pathlib import Path
import struct
import numpy as np

for folder in Path("converted/raw/release/pets/pet1_child/models").glob("*.hair"):
    source=Path("raw/release/pets/pet1_child/models")/folder.name.replace("_fur_default.hair",".model")
    b=source.read_bytes()
    rel=lambda p:p+struct.unpack_from(">I",b,p)[0]
    record=rel(32)
    _,nidx,_,nv,stride,_,nattr,_=struct.unpack_from(">8I",b,record)
    records=(folder/"records.bin").read_bytes()
    floats=np.frombuffer(records,">f4").reshape(-1,16)
    ids=np.frombuffer(records,">u2").reshape(-1,32)[:,21:24]
    tris=np.frombuffer(b,">u2",nidx,rel(record+8)).reshape(-1,3)
    known={tuple(t) for t in np.sort(tris,axis=1)}
    assert all(tuple(t) in known for t in np.sort(ids,axis=1))
    weights=np.column_stack((1-floats[:,4:6].sum(1),floats[:,5],floats[:,4]))
    streams={}
    for j in range(nattr):
        semantic,offset,fmt,dim,_=struct.unpack_from(">IBBBB",b,rel(record+28)+8*j)
        if fmt==2:
            v=np.ndarray((nv,dim),">f4",b,rel(record+20)+offset,(stride,4))
            streams[semantic]=(v[ids]*weights[:,:,None]).sum(1)
    err=np.abs(streams[0xdeeff4cc]-floats[:,6:8]).max()
    if err>2e-7:raise ValueError(f"Fur UV check failed: {err}")
    with (folder/"roots.ply").open("w") as out:
        out.write(f"ply\nformat ascii 1.0\nelement vertex {len(ids)}\n")
        for k in ("x","y","z","s","t"):out.write(f"property float {k}\n")
        out.write("end_header\n")
        np.savetxt(out,np.column_stack((streams[0xb9d31b0a],floats[:,6:8])),fmt="%.9g")
    print(source,len(ids),err)
