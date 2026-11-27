"""Read MR09 primitive streams and SK08 bone tables in big endian order."""
from pathlib import Path
import csv
import json
import struct
import numpy as np
from materials import bind_color
from gltf_skin import finalize
from model_streams import relative, skin_data, material


def base():
    return {"asset":{"version":"2.0"}, "scene":0, "scenes":[{"nodes":[]}], "nodes":[]}


def skeleton(b):
    if b[:4] != b"SK08":
        raise ValueError("Skeleton version")
    n, hierarchy, trs, lookup = struct.unpack_from(">4I",b,8)
    doc = base()
    names = {}
    for i in range(n):
        hashed, index = struct.unpack_from(">II", b, 20+lookup+8*i)
        names[index] = f"joint_{hashed:08x}"
    for i in range(n):
        flags,parent,sibling,child = struct.unpack_from(">4h", b, 12+hierarchy+8*i)
        values = struct.unpack_from(">12f", b, 16+trs+48*i)
        node = dict(name=names.get(i,f"joint_{i}"), rotation=(np.asarray(values[:4])/np.linalg.norm(values[:4])).tolist(),
                    translation=values[4:7], scale=values[8:11])
        if parent == -1:
            doc["scenes"][0]["nodes"].append(i)
        elif 0 <= parent < i:
            doc["nodes"][parent].setdefault("children",[]).append(i)
        else:
            raise ValueError("Unexpected parent order")
        doc["nodes"].append(node)
    return json.dumps(doc,allow_nan=False).encode()


def mesh(b, rig=None, output=None):
    if b[:4] not in (b"MR09", b"MR06", b"MR05"):
        raise ValueError("Model version")
    count, table = struct.unpack_from(">II", b, 28)
    doc = base()
    blob = bytearray()
    doc.update(bufferViews=[],accessors=[],meshes=[{"primitives":[]}])
    doc["nodes"].append({"mesh":0})
    doc["scenes"][0]["nodes"] = [0]

    def accessor(a, component, shape, bounds=False):
        blob.extend(bytes(-len(blob)%4))
        view = len(doc["bufferViews"])
        doc["bufferViews"].append(dict(buffer=0,byteOffset=len(blob),byteLength=a.nbytes))
        blob.extend(a.tobytes())
        info = dict(bufferView=view,componentType=component,type=shape,count=len(a))
        if bounds:
            info.update(min=a.min(axis=0).tolist(),max=a.max(axis=0).tolist())
        doc["accessors"].append(info)
        return view

    bones = struct.unpack_from(">I",b,8)[0]
    skinned = False
    if rig:
        joint_nodes = rig["nodes"]
        doc["nodes"].extend(joint_nodes)
        for node in joint_nodes:
            if "children" in node:
                node["children"] = [idx+1 for idx in node["children"]]
        doc["scenes"][0]["nodes"].extend(idx+1 for idx in rig["scenes"][0]["nodes"])
    rigid = {}
    if rig and b[:4]==b"MR09":
        for obj in range(struct.unpack_from(">I",b,16)[0]):
            field=relative(b,20)+24*obj
            bone=struct.unpack_from(">i",b,field+8)[0]
            group=relative(b,field+20)
            first=relative(b,group+16)
            n=struct.unpack_from(">I",b,group+12)[0]
            if 0<=bone<bones and first>=32+table and (first-32-table)%52==0:
                for offset in range(min(n,count)):
                    rigid[first+52*offset]=bone
    material_ids = {}
    for i in range(count):
        t = 32+table+52*i
        mode,ni,ip,nv,stride,vp,nd,dp = struct.unpack_from(">8I",b,t)
        if mode!=5 or ni%3 or nd>32:
            raise ValueError(f"primitive {i} mode {mode}, indices {ni}, declarations {nd}")
        if not ni or not nv:
            continue
        indices = np.frombuffer(b,">u2",ni,t+8+ip).astype("<u2")
        if indices.max()>=nv:
            raise ValueError("Index out of range")
        attrs = {}
        for j in range(nd):
            name,off,fmt,dim,norm = struct.unpack_from(">IBBBB",b,t+28+dp+8*j)
            label = {0xb9d31b0a:"POSITION",0xde7a971b:"NORMAL",0x5508b4ba:"TEXCOORD_0"}.get(name)
            if label is None or fmt not in (1,2):
                continue
            dtype = ">f4" if fmt==2 else ">i2"
            a = np.ndarray((nv,dim),dtype,b,t+20+vp+off,(stride,np.dtype(dtype).itemsize)).astype("<f4")
            if fmt==1:
                a = np.maximum(a/32767,-1)
            if not np.isfinite(a).all():
                raise ValueError("Nonfinite vertex")
            attrs[label] = accessor(a,5126,f"VEC{dim}",label=="POSITION")
        if "POSITION" not in attrs:
            raise ValueError("Missing position stream")
        prim = dict(attributes=attrs,indices=accessor(indices,5123,"SCALAR"))
        if rig and b[:4]==b"MR09":
            data = skin_data(b,t,nv,bones)
            if data is not None:
                joints,weights=data
                attrs["JOINTS_0"]=accessor(joints,5123,"VEC4")
                attrs["WEIGHTS_0"]=accessor(weights,5126,"VEC4")
                skinned=True
        source_material=material(b,t)
        if source_material:
            key=relative(b,t+32)
            if key not in material_ids:
                materials=doc.setdefault("materials",[])
                material_ids[key]=len(materials)
                materials.append(dict(name=f"material_{key:x}",extras=source_material,
                                      pbrMetallicRoughness={"metallicFactor":0}))
            prim["material"]=material_ids[key]
        if t in rigid and "JOINTS_0" not in attrs:
            mesh_index=len(doc["meshes"])
            doc["meshes"].append({"primitives":[prim]})
            bone_node=doc["nodes"][1+rigid[t]]
            bone_node.setdefault("children",[]).append(len(doc["nodes"]))
            doc["nodes"].append(dict(mesh=mesh_index))
        else:
            doc["meshes"][0]["primitives"].append(prim)
    if skinned:
        ibm=np.frombuffer(b,">f4",bones*16,relative(b,12)).astype("<f4").reshape(bones,16)
        doc["skins"]=[dict(joints=list(range(1,bones+1)),inverseBindMatrices=accessor(ibm,5126,"MAT4"))]
        doc["nodes"][0]["skin"]=0
    if not doc["meshes"][0]["primitives"]:
        if len(doc["meshes"])==1:raise ValueError("No triangle geometry")
        del doc["meshes"][0]
        doc["nodes"][0].pop("mesh",None)
        for node in doc["nodes"]:
            if "mesh" in node:node["mesh"]-=1
    finalize(doc,blob)
    if output:bind_color(doc,output)
    doc["buffers"] = [dict(byteLength=len(blob))]
    data = json.dumps(doc,separators=(",",":"),allow_nan=False).encode()
    data += b" " * (-len(data)%4)
    blob.extend(bytes(-len(blob)%4))
    return struct.pack("<4sII",b"glTF",2,28+len(data)+len(blob))+struct.pack("<I4s",len(data),b"JSON")+data+struct.pack("<I4s",len(blob),b"BIN\0")+blob


def main():
    matching={}
    for p in Path("raw").rglob("*.skel"):
        with p.open("rb") as f:
            matching.setdefault(f.read(12)[4:],p)
    with open("geometry_status.csv","w",newline="") as stream:
        writer = csv.writer(stream)
        writer.writerow(("source","result"))
        for root in (Path("raw"),Path("nested")):
            for ext,converter,out in (("model",mesh,".glb"),("skel",skeleton,".gltf")):
                for path in root.rglob("*."+ext):
                    dest=(Path("converted")/path).with_suffix("."+ext+out)
                    try:
                        source=path.read_bytes()
                        if ext=="model":
                            skel=path.with_suffix(".skel")
                            if not skel.exists() or skel.read_bytes()[4:12]!=source[4:12]:
                                skel=matching.get(source[4:12])
                            rig=json.loads(skeleton(skel.read_bytes())) if skel else None
                            data=mesh(source,rig,dest)
                        else:
                            data=converter(source)
                        dest.parent.mkdir(exist_ok=True,parents=True)
                        dest.write_bytes(data)
                        writer.writerow((path,dest))
                    except (ValueError,IndexError,struct.error, KeyError) as err:
                        writer.writerow((path,str(err)))


if __name__=="__main__":
    main()

