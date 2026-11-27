from pathlib import Path
import csv,json
import numpy as np
import trimesh as tm

def surface(objects,ref):
    o=objects[ref["ref"]]
    t,f=o["class"],o["fields"]
    if t=="hkpSimpleMeshShape":
        return tm.Trimesh(vertices=np.asarray(f["vertices"])[:,:3],faces=[[v["a"],v["b"],v["c"]] for v in f["triangles"]],process=False)
    if t=="hkpConvexVerticesShape":
        pts=[v for group in f["rotatedVertices"] for v in zip(group["x"],group["y"],group["z"])]
        return tm.convex.convex_hull(pts[:f["numVertices"]])
    if t=="hkpBoxShape":return tm.creation.box(2*np.asarray(f["halfExtents"][:3]))
    if t=="hkpSphereShape":return tm.creation.icosphere(subdivisions=2,radius=f["radius"])
    if t in ("hkpCapsuleShape","hkpCylinderShape"):
        a,b=np.asarray(f["vertexA"][:3]),np.asarray(f["vertexB"][:3])
        if t=="hkpCylinderShape":return tm.creation.cylinder(radius=f["cylRadius"],segment=[a,b],sections=20)
        delta=b-a
        mesh=tm.creation.capsule(height=np.linalg.norm(delta),radius=f["radius"],count=[12,16])
        mesh.apply_transform(tm.geometry.align_vectors([0,0,1],delta))
        mesh.apply_translation((a+b)*.5)
        return mesh
    if t=="hkpConvexTranslateShape":
        mesh=surface(objects,f["childShape"]["childShape"])
        mesh.apply_translation(f["translation"][:3])
        return mesh
    if t=="hkpMoppBvTreeShape":return surface(objects,f["child"]["childShape"])
    if t=="hkpListShape":return tm.util.concatenate([surface(objects,c["shape"]) for c in f["childInfo"]])
    if t=="hkpConvexTransformShape":
        mesh=surface(objects,f["childShape"]["childShape"])
        mesh.apply_transform(np.array(f["transform"]).reshape(4,4).T)
        return mesh
    raise ValueError(t)

with open("collision_status.csv","w",newline="") as status:
    log=csv.writer(status);log.writerow(("source","body","result"))
    for p in Path("converted/raw").rglob("*.hkb.json"):
        objs={o["id"]:o for o in json.loads(p.read_bytes())["objects"]}
        scene=tm.Scene()
        for idx,o in objs.items():
            if o["class"]!="hkpRigidBody":continue
            f=o["fields"]
            try:
                mesh=surface(objs,f["collidable"]["shape"])
                transform=np.array(f["motion"]["motionState"]["transform"]).reshape(4,4).T
                mesh.apply_transform(transform)
                scene.add_geometry(mesh,geom_name=f["name"] or str(idx))
                log.writerow((p,idx,"ok"))
            except (ValueError,KeyError,TypeError) as e:log.writerow((p,idx,str(e)))
        if len(scene.geometry):
            p.with_suffix(".collision.obj").write_text(scene.export(file_type="obj"))
