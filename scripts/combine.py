"""Build a standalone textured model with an exported animation matched by joint hash."""
import base64
import csv
import copy
import json
import struct
import sys
from pathlib import Path
from urllib.parse import unquote
from gltf_skin import chunks


def combine(model,animation,dest):
    binary=model.read_bytes()
    size=struct.unpack_from("<I",binary,12)[0]
    doc=json.loads(binary[20:20+size])
    blob=bytearray(binary[28+size:])
    clip=json.loads(animation.read_bytes())
    by_name={n.get("name"):i for i,n in enumerate(doc["nodes"])}
    for im in doc.get("images",[]):
        img=(model.parent/unquote(im.pop("uri"))).read_bytes()
        blob.extend(bytes(-len(blob)%4))
        im.update(mimeType="image/png",bufferView=len(doc["bufferViews"]))
        doc["bufferViews"].append({"buffer":0,"byteOffset":len(blob),"byteLength":len(img)})
        blob.extend(img)
    blob.extend(bytes(-len(blob)%4))
    start=len(blob)
    blob.extend(base64.b64decode(clip["buffers"][0]["uri"].split(",",1)[1]))
    views=len(doc["bufferViews"]);access=len(doc["accessors"])
    for v in clip["bufferViews"]:
        v["byteOffset"]=v.get("byteOffset",0)+start
        doc["bufferViews"].append(v)
    for a in clip["accessors"]:
        a["bufferView"]+=views
        doc["accessors"].append(a)
    for act in clip["animations"]:
        for sampler in act["samplers"]:
            sampler["input"]+=access
            sampler["output"]+=access
        channels=[]
        for ch in act["channels"]:
            n=clip["nodes"][ch["target"]["node"]]["name"]
            if n in by_name:
                ch["target"]["node"]=by_name[n]
                channels.append(ch)
        act["channels"]=channels
        doc.setdefault("animations",[]).append(act)
    names=Path("bone_names.csv")
    if names.exists():
        with names.open(encoding="utf8") as stream:
            lookup={r["joint_id"]:r["matched_names"] for r in csv.DictReader(stream)}
        for node in doc["nodes"]:
            name=node.get("name","")
            if name.startswith("joint_") and lookup.get(name[6:]) and "|" not in lookup[name[6:]]:
                node.setdefault("extras",{})["sourceHash"]=name[6:]
                node["name"]=lookup[name[6:]]
    doc["buffers"][0]["byteLength"]=len(blob)
    blob.extend(bytes(-len(blob)%4))
    dest.write_bytes(chunks(doc,blob))

if __name__=="__main__":
    combine(*map(Path,sys.argv[1:4]))
