"""AC11 packed curve records. Vectors and derivatives share a 12-byte declaration."""
import math
import struct
import numpy as np


def relative(data, pos):
    return pos+struct.unpack_from(">I",data,pos)[0]


def packed_values(b, track, first_bit, count):
    desc_id=struct.unpack_from(">H",b,relative(b,68)+2*track)[0]
    fmt=relative(b,64)+12*desc_id
    flags,stride=b[fmt:fmt+2]
    layout=int.from_bytes(b[fmt+2:fmt+12],"big")
    transform=struct.unpack_from(">H",b,relative(b,76)+2*track)[0]
    tr=relative(b,72)+48*transform
    matrix=np.frombuffer(b,">i2",16,tr).reshape(4,4)/32767.
    offset=np.frombuffer(b,">f4",4,tr+32)
    sizes=[]
    for j in range(8):
        word=(layout>>(70-10*j))&1023
        sizes.append((word>>9,word>>5&15,word&31))
    if sum(sum(v) for v in sizes)!=stride:
        raise ValueError("Packed stride mismatch")
    data_pos=relative(b,60)*8+first_bit
    decoded=np.zeros((count,8))
    for k in range(count):
        for j,(s,e,m) in enumerate(sizes):
            width=s+e+m
            if not width:continue
            end=data_pos+width
            value=(int.from_bytes(b[data_pos//8:(end+7)//8],"big")>>(-end%8))&((1<<width)-1)
            data_pos=end
            if e:
                exponent=(value>>m)&((1<<e)-1)
                mag=(1+(value&((1<<m)-1))/2**m)*2**(exponent-((1<<(e-1))-1))
                decoded[k,j]=-mag if value>>(e+m) else mag
            else:
                signed=value-(1<<width) if s and value>>m else value
                decoded[k,j]=signed/max(1,(1<<m)-1)
    decoded[:,:4]=decoded[:,:4]@matrix+offset
    decoded[:,4:]=decoded[:,4:]@matrix
    mask=flags&30
    if flags&32 and mask in (2,4,8,16):
        axis=4-(mask.bit_length()-1)
        others=[i for i in range(4) if i!=axis]
        value=np.sqrt(np.maximum(0,1-(decoded[:,others]**2).sum(axis=1)))
        decoded[:,axis]=np.copysign(value,decoded[:,axis])
    return decoded.tolist()
