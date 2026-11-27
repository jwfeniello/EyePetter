from pathlib import Path
import re
import struct
import io
import numpy as np
from PIL import Image


def relative(b,field):
    return field+struct.unpack_from(">I",b,field)[0]


def skin_data(b,t,nv,bones):
    if not int.from_bytes(b[t+40:t+44],"big"):
        return None
    s=relative(b,t+40)
    n,_,_,_,wc,_,ic,_=struct.unpack_from(">8I",b,s)
    if not 0<n<=bones or wc!=1 or ic not in (1,2):
        return None
    palette=np.frombuffer(b,">u2",n,relative(b,s+4))
    weights=np.frombuffer(b,">i2",nv*4,relative(b,s+8)).reshape(nv,4).astype("<f4")
    indices=np.frombuffer(b,"u1",nv*ic*4,relative(b,s+12)).reshape(nv,ic*4)[:,:4]
    if indices.max()>=n or palette.max()>=bones or weights.min()<0:
        return None
    sums=weights.sum(axis=1,keepdims=True)
    if sums.min()==0:return None
    return palette[indices].astype("<u2"),weights/sums


def material(b,t):
    m=relative(b,t+32)
    def string(field):
        start=relative(b,field)
        end=b.index(0,start,start+512)
        return b[start:end].decode("ascii")
    try:
        shader=string(m)
        count=struct.unpack_from(">I",b,m+24)[0]
        if count>32:return None
        textures=[string(relative(b,m+32)+24*i) for i in range(count)]
        return dict(shader=shader,textures=textures)
    except (ValueError,struct.error,IndexError):
        return None
