from pathlib import Path
import json,struct
import numpy as np


def finalize(doc,blob):
    for skin in doc.get("skins",[]):
        joint_set=set(skin["joints"])
        roots=[i for i in doc["scenes"][0]["nodes"] if i in joint_set]
        if len(roots)>1:
            index=len(doc["nodes"])
            doc["nodes"].append(dict(name="skeleton_root",children=roots))
            doc["scenes"][0]["nodes"]=[i for i in doc["scenes"][0]["nodes"] if i not in roots]+[index]
            skin["skeleton"]=index
    def read(num,dtype):
        a=doc["accessors"][num];v=doc["bufferViews"][a["bufferView"]]
        return np.frombuffer(blob,dtype,a["count"]*4,v.get("byteOffset",0)+a.get("byteOffset",0)).reshape(-1,4)
    for m in doc.get("meshes",[]):
        for p in m["primitives"]:
            a=p["attributes"]
            if "JOINTS_0" in a:
                read(a["JOINTS_0"],"<u2")[read(a["WEIGHTS_0"],"<f4")==0]=0


def chunks(doc,blob):
    j=json.dumps(doc,separators=(",",":"),allow_nan=False).encode()
    j+=b" "*(-len(j)%4)
    return struct.pack("<4sII",b"glTF",2,28+len(j)+len(blob))+struct.pack("<I4s",len(j),b"JSON")+j+struct.pack("<I4s",len(blob),b"BIN\0")+blob


if __name__=="__main__":
    for line in Path("gltf_validation.jsonl").read_text().splitlines():
        row=json.loads(line)
        if not row["file"].endswith(".glb") or not row["codes"]:continue
        p=Path(row["file"]);data=p.read_bytes()
        length=struct.unpack_from("<I",data,12)[0]
        doc=json.loads(data[20:20+length])
        blob=bytearray(data[28+length:])
        finalize(doc,blob)
        p.write_bytes(chunks(doc,blob))
