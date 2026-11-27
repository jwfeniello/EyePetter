"""Decode this disc's 32-bit big-endian Havok packfiles using their own reflection tables."""
import csv
import json
import math
import struct
from pathlib import Path

class Packfile:
    def __init__(self,b):
        self.b=b
        if b[:8]!=bytes.fromhex("57e0e05710c0c010") or b[16:18]!=b"\x04\x00":
            raise ValueError("Unsupported packfile layout")
        sec=[struct.unpack_from(">7I",b,84+48*i) for i in range(self.u32(20))]
        self.ptr={}
        self.types={}
        self.objects={}
        for si,(base,loc,glob,virt,exp,imp,end) in enumerate(sec):
            for q in range(base+loc,base+glob-7,8):
                f,d=struct.unpack_from(">ii",b,q)
                if f>=0:self.ptr[base+f]=base+d
            for q in range(base+glob,base+virt-11,12):
                f,s,d=struct.unpack_from(">iii",b,q)
                if f>=0:self.ptr[base+f]=sec[s][0]+d
            for q in range(base+virt,base+exp-11,12):
                f,s,d=struct.unpack_from(">iii",b,q)
                if f<0:continue
                name=self.string(sec[s][0]+d)
                if si==1 and name=="hkClass":self.types[base+f]=None
                if si==2:self.objects[base+f]=name
        for p in self.types:
            fields=[]
            at=self.ptr.get(p+24)
            for j in range(self.u32(p+28)):
                m=at+24*j
                ty,sub,repeat,flags,off=struct.unpack_from(">BBHHH",b,m+12)
                fields.append((self.string(self.ptr[m]),ty,sub,repeat,off,self.ptr.get(m+4)))
            self.types[p]=(self.string(self.ptr[p]),self.ptr.get(p+4),self.u32(p+8),fields)
        self.by_name={t[0]:p for p,t in self.types.items()}

    def u32(self,p):return struct.unpack_from(">I",self.b,p)[0]
    def string(self,p):return self.b[p:self.b.index(0,p)].decode("utf8",errors="replace")
    formats={1:"?",2:"b",3:"b",4:"B",5:"h",6:"H",7:"i",8:"I",9:"q",10:"Q",11:"f",12:"4f",13:"4f",14:"12f",15:"12f",16:"12f",17:"16f",18:"16f",30:"I",32:"e"}

    def size(self,ty,cls,sub=0):
        if ty in self.formats:return struct.calcsize(">"+self.formats[ty])
        if ty in (24,31):return self.size(sub,cls)
        if ty==25:return self.types[cls][2]
        return {20:4,21:4,22:12,23:8,26:8,27:12,28:8,29:4,33:4}.get(ty,0)

    def value(self,p,ty,sub,cls):
        if ty==32:
            value=struct.unpack(">f",self.b[p:p+2]+bytes(2))[0]
            return value if math.isfinite(value) else str(value)
        if ty in self.formats:
            v=struct.unpack_from(">"+self.formats[ty],self.b,p)
            if "f" in self.formats[ty]:
                v=tuple(x if math.isfinite(x) else str(x) for x in v)
            return v[0] if len(v)==1 else list(v)
        if ty in (24,31):return self.value(p,sub,0,cls)
        if ty in (29,33):return self.string(self.ptr[p]) if p in self.ptr else None
        if ty in (20,21):return {"ref":self.ptr[p]} if p in self.ptr else None
        if ty==25:return self.structure(p,cls)
        if ty in (22,26):
            data=self.ptr.get(p);n=self.u32(p+4);stride=self.size(sub,cls)
            if not data or not n:return []
            if stride and data+n*stride<=len(self.b):
                return [self.value(data+i*stride,sub,0,cls) for i in range(n)]
            return {"data":data,"count":n,"elementType":sub}
        if ty==27:
            member=self.ptr.get(p)
            data=self.ptr.get(p+4)
            n=self.u32(p+8)
            if member in self.types and data:
                stride=self.types[member][2]
                if stride and data+n*stride<=len(self.b):
                    return [self.structure(data+i*stride,member) for i in range(n)]
            return {"class":member,"data":data,"count":n}
        if ty==28:return {"object":self.ptr.get(p),"type":self.ptr.get(p+4)}
        return {"fileOffset":p,"type":ty}

    def structure(self,p,cls):
        if cls not in self.types:return {"fileOffset":p}
        name,parent,_,fields=self.types[cls]
        out=self.structure(p,parent) if parent in self.types else {}
        for field,ty,sub,repeat,offset,membercls in fields:
            a=p+offset
            if repeat:
                stride=self.size(ty,membercls,sub)
                out[field]=[self.value(a+i*stride,ty,sub,membercls) for i in range(repeat)] if stride else {"fileOffset":a}
            else:out[field]=self.value(a,ty,sub,membercls)
        return out

    def export(self):
        return {"version":self.string(40),"classes":{name:{"parent":self.types[parent][0] if parent in self.types else None,"size":size,"fields":[dict(name=n,type=t,subtype=st,count=cnt,offset=off,cls=self.types[c][0] if c in self.types else None) for n,t,st,cnt,off,c in fields]} for name,parent,size,fields in self.types.values()},"objects":[{"id":pos,"class":name,"fields":self.structure(pos,self.by_name.get(name))} for pos,name in self.objects.items()]}

if __name__=="__main__":
    with open("havok_status.csv","w",newline="") as f:
        w=csv.writer(f);w.writerow(("source","classes","objects","detail"))
        for p in Path("raw").rglob("*.hkb"):
            try:
                hk=Packfile(p.read_bytes())
                doc=hk.export()
                out=(Path("converted")/p).with_suffix(".hkb.json")
                out.parent.mkdir(parents=True,exist_ok=True)
                out.write_text(json.dumps(doc,separators=(",",":"),allow_nan=False))
                w.writerow((p,len(doc["classes"]),len(doc["objects"]),""))
            except (struct.error,KeyError,ValueError,TypeError,RecursionError) as e:w.writerow((p,0,0,str(e)))
