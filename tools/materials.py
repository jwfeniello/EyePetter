from pathlib import Path
import os
import re
from urllib.parse import quote
from PIL import Image


def bind_color(doc, output):
    for idx, material in enumerate(doc.get("materials",[])):
        paths=material["extras"]["textures"]
        if not paths:continue
        name=paths[0].replace("\\","/").lower()
        if not name.endswith(".dds") or any(t in name for t in ("normal","_norm","spec","shadow","reflection","_nrm","_occ","cubemap")):continue
        if not any(p.get("material")==idx and "TEXCOORD_0" in p["attributes"] for mesh in doc["meshes"] for p in mesh["primitives"]):continue
        source=Path("converted/raw")/name
        if not source.is_file():source=Path("raw")/name
        if not source.is_file():continue
        png=(Path("converted/base_color")/name).with_suffix(".png")
        if not png.is_file():
            try:
                with Image.open(source) as im:
                    png.parent.mkdir(parents=True,exist_ok=True)
                    im.convert("RGBA").save(png,compress_level=2)
            except (OSError,ValueError,NotImplementedError):
                continue
        uri=quote(os.path.relpath(png,output.parent).replace("\\","/"))
        images=doc.setdefault("images",[])
        textures=doc.setdefault("textures",[])
        images.append(dict(uri=uri))
        textures.append(dict(source=len(images)-1))
        material["pbrMetallicRoughness"]["baseColorTexture"]=dict(index=len(textures)-1)
