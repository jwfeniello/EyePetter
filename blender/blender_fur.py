"""Build the Blender coat from the original child pet's baked triangle attachments."""
from pathlib import Path
import struct
import bpy
import numpy as np
from mathutils import Vector, kdtree

import sys
root = Path(sys.argv[sys.argv.index("--") + 1]).resolve() if "--" in sys.argv else Path.cwd()
out = root / 'converted'
pet = Path('raw/release/pets/pet1_child')
bpy.ops.wm.read_factory_settings(use_empty=True)
bpy.ops.import_scene.gltf(filepath=str(out / 'EyePet-walk.glb'))
body = bpy.data.objects['Mesh_0']
scene = bpy.context.scene
scene.frame_start, scene.frame_end = 0, 8
scene.frame_set(1)
raw = (root / pet / 'models/pet1_child.model').read_bytes()
def rel(p):
    return p + struct.unpack_from('>I', raw, p)[0]
record = rel(32)
_, index_count, _, nv, stride, _, attributes, _ = struct.unpack_from('>8I', raw, record)
xyz = np.ndarray((nv,3), '>f4', raw, rel(record+20), (stride,4)).astype(float)[:,[0,2,1]]
xyz[:,1] *= -1
hair = (out / pet / 'models/pet1_child_fur_default.hair/records.bin').read_bytes()
f = np.frombuffer(hair, '>f4').reshape(-1,16)
tri = np.frombuffer(hair, '>u2').reshape(-1,32)[:,21:24]
w = np.column_stack((1-f[:,4]-f[:,5], f[:,5], f[:,4]))
tree = kdtree.KDTree(len(body.data.vertices))
for v in body.data.vertices:
    tree.insert(v.co, v.index)
tree.balance()
mapping = [tree.find(Vector(p)) for p in xyz]
assert max(mapping[i][2] for i in np.unique(tri)) < 0.0001
inds = np.array([x[1] for x in mapping])[tri]
coords = np.array([v.co[:] for v in body.data.vertices])
normals = np.array([v.normal[:] for v in body.data.vertices])
def unit(x):
    return x / np.maximum(np.linalg.norm(x,axis=-1,keepdims=True),1e-12)
rng = np.random.default_rng(196)
steps = 5
# Sample by triangle area across the coat, including triangles with no baked guide.
surface = np.frombuffer(raw, '>u2', index_count, rel(record+8)).reshape(-1,3)
for j in range(attributes):
    semantic, offset, fmt, dim, _ = struct.unpack_from('>IBBBB',raw,rel(record+28)+8*j)
    if semantic == 0xdeeff4cc and fmt == 2 and dim == 2:
        fur_uv = np.ndarray((nv,2), '>f4', raw, rel(record+20)+offset, (stride,4))
        break
else:
    raise ValueError('Missing fur texture coordinates')

def mask_at(name, uv):
    path = out / pet / 'fur/default/textures' / (name + '.dds')
    image = bpy.data.images.load(str(path))
    image.colorspace_settings.name = 'Non-Color'
    width, height = image.size
    rgba = np.empty(width*height*4, np.float32)
    image.pixels.foreach_get(rgba)
    x = np.clip((uv[:,0]*width).astype(int),0,width-1)
    y = np.clip((uv[:,1]*height).astype(int),0,height-1)
    values = rgba.reshape(height,width,4)[height-1-y,x,0]
    bpy.data.images.remove(image)
    return values

guide_tree = kdtree.KDTree(len(w))
for i, pt in enumerate((xyz[tri]*w[:,:,None]).sum(1)):
    guide_tree.insert(Vector(pt),i)
guide_tree.balance()
# The guide triangle normals distinguish nearby surfaces such as ear and scalp.
guide_normal = unit((normals[inds]*w[:,:,None]).sum(1))
vertex_length = np.empty(nv)
vertex_distance = np.empty(nv)
for i, pt in enumerate(xyz):
    near = guide_tree.find_n(Vector(pt),8)
    normal_i = normals[mapping[i][1]]
    compatible = [(j,d) for _,j,d in near if guide_normal[j]@normal_i > .25]
    if compatible:
        js, ds = map(np.array,zip(*compatible))
        vertex_length[i] = np.average(f[js,8],weights=1/(.012+ds)**2)
        vertex_distance[i] = ds.min()
    else:
        vertex_length[i], vertex_distance[i] = .03, 1

a,b,c = xyz[surface].transpose(1,0,2)
area = np.linalg.norm(np.cross(b-a,c-a),axis=1)
chosen = rng.choice(len(surface),size=210000,p=area/area.sum())
triangle = surface[chosen]
samples = rng.dirichlet([1,1,1],len(triangle))
uv = (fur_uv[triangle]*samples[:,:,None]).sum(1)
shell = mask_at('shellbaldness',uv)
ribbon = mask_at('ribbonbaldness',uv)
distance = (vertex_distance[triangle]*samples).sum(1)
coverage = np.clip((shell-.12)/.65,0,1)*np.clip(ribbon/.16,0,1)
coverage *= np.clip((.145-distance)/.055,0,1)
keep = rng.random(len(samples)) < coverage
surface_ids = np.array([m[1] for m in mapping])[triangle[keep]]
idx = np.concatenate([inds,surface_ids])
weights = np.concatenate([w,samples[keep]])
length = np.concatenate([f[:,8], (vertex_length[triangle[keep]]*samples[keep]).sum(1)])
# Layer short, dense fibers under the longer guard hairs.
long_hair = rng.random(len(idx)) < .29
long_hair[:len(w)] = True
length = np.clip(length,.014,.24)*np.where(long_hair,rng.uniform(.79,1.12,len(idx)),
                                           rng.uniform(.36,.72,len(idx)))
print('Groom',len(idx),'strands on',len(np.unique(chosen[keep])),'surface triangles')
p = coords[idx]
roots = (p*weights[:,:,None]).sum(1)
normal = unit((normals[idx]*weights[:,:,None]).sum(1))
ab,ac = p[:,1]-p[:,0],p[:,2]-p[:,0]
face = unit(np.cross(ab,ac))
tangent = unit(ab)
side = np.cross(face,tangent)
sweep = np.broadcast_to([0,.65,-1.0],normal.shape).copy()
# Comb the crown forward over the brow so its tips lie in one direction.
crown = (np.clip((roots[:,2]-1.82)/.30,0,1) *
         np.clip((.24-roots[:,1])/.22,0,1))[:,None]
forward = np.cross(np.broadcast_to([1,0,0],normal.shape),normal)
forward[:,0] += .42
length *= 1 - .24*crown[:,0]
sweep = (1-crown)*sweep + crown*forward
sweep += rng.normal(0,.16,sweep.shape)
sweep = unit(sweep-(sweep*normal).sum(1)[:,None]*normal)
t = np.linspace(0,1,steps)[None,:,None]
delta = length[:,None,None]*(normal[:,None,:]*(.93*t-.45*t*t)+sweep[:,None,:]*(.18*t+.64*t*t))
pos = roots[:,None,:]+delta
data = bpy.data.hair_curves.new('Child pet groom')
data.add_curves([steps]*len(idx))
data.position_data.foreach_set('vector',pos.astype('f').ravel())
def attr(name,typ,domain,values):
    a = data.attributes.get(name) or data.attributes.new(name,typ,domain)
    a.data.foreach_set('value',np.ascontiguousarray(values,dtype='i' if typ=='INT' else 'f').ravel())
for i in range(3):
    attr('corner'+str(i),'INT','CURVE',idx[:,i])
    attr('weight'+str(i),'FLOAT','CURVE',weights[:,i])
for name,axis in [('along',tangent),('across',side),('outward',face)]:
    attr(name,'FLOAT','POINT',(delta*axis[:,None,:]).sum(2))
attr('radius','FLOAT','POINT',rng.uniform(.0016,.0027,(len(idx),1))*np.array([[1,.89,.68,.40,.055]]))
coat = bpy.data.objects.new('EyePet | Fur',data)
scene.collection.objects.link(coat)
mat = bpy.data.materials.new('EyePet | Chestnut coat')
mat.diffuse_color=(.21,.094,.033,1)
mat.use_nodes=True
nodes=mat.node_tree.nodes
links=mat.node_tree.links
shader=nodes.get('Principled BSDF')
shader.inputs['Roughness'].default_value=.69
ramp=nodes.new('ShaderNodeValToRGB')
ramp.color_ramp.elements[0].color=(.044,.015,.005,1)
ramp.color_ramp.elements[1].color=(.39,.19,.067,1)
links.new(nodes.new('ShaderNodeHairInfo').outputs['Random'],ramp.inputs[0])
links.new(ramp.outputs[0],shader.inputs['Base Color'])
data.materials.append(mat)
group=bpy.data.node_groups.new('Attach strands to animated skin triangles','GeometryNodeTree')
for io in ['INPUT','OUTPUT']:
    group.interface.new_socket(name='Geometry',in_out=io,socket_type='NodeSocketGeometry')
N=group.nodes.new
def wire(a,b):
    group.links.new(a,b)
def field(name,typ):
    n=N('GeometryNodeInputNamedAttribute')
    n.data_type=typ
    n.inputs['Name'].default_value=name
    return n.outputs['Attribute']
def vec(op,a,b=None):
    n=N('ShaderNodeVectorMath')
    n.operation=op
    wire(a,n.inputs[0])
    if b is not None:
        wire(b,n.inputs['Scale' if op=='SCALE' else 1])
    return n.outputs['Vector']
obj=N('GeometryNodeObjectInfo')
obj.transform_space='RELATIVE'
obj.inputs['Object'].default_value=body
corners=[]
for i in range(3):
    sample=N('GeometryNodeSampleIndex')
    sample.data_type='FLOAT_VECTOR'
    wire(obj.outputs['Geometry'],sample.inputs['Geometry'])
    wire(N('GeometryNodeInputPosition').outputs[0],sample.inputs['Value'])
    wire(field('corner'+str(i),'INT'),sample.inputs['Index'])
    corners.append(sample.outputs['Value'])
parts=[vec('SCALE',corner,field('weight'+str(i),'FLOAT')) for i,corner in enumerate(corners)]
edge=vec('NORMALIZE',vec('SUBTRACT',corners[1],corners[0]))
fn=vec('NORMALIZE',vec('CROSS_PRODUCT',edge,vec('SUBTRACT',corners[2],corners[0])))
for axis,name in [(edge,'along'),(vec('CROSS_PRODUCT',fn,edge),'across'),(fn,'outward')]:
    parts.append(vec('SCALE',axis,field(name,'FLOAT')))
location=parts.pop(0)
for term in parts:
    location=vec('ADD',location,term)
setpos=N('GeometryNodeSetPosition')
wire(N('NodeGroupInput').outputs['Geometry'],setpos.inputs['Geometry'])
wire(location,setpos.inputs['Position'])
wire(setpos.outputs[0],N('NodeGroupOutput').inputs['Geometry'])
coat.modifiers.new('Follow animated skin','NODES').node_group=group
# Arrange the attachment graph in dependency order for inspection.
depth={}
def layer(n):
    if n not in depth:
        depth[n]=max((layer(l.from_node)+1 for s in n.inputs for l in s.links),default=0)
    return depth[n]
rows={}
for node in group.nodes:
    d=layer(node)
    node.location=(d*205,-rows.get(d,0)*190)
    rows[d]=rows.get(d,0)+1
def aim(o,target):
    o.rotation_euler=(Vector(target)-o.location).to_track_quat('-Z','Y').to_euler()
def light(name,loc,power,size):
    lamp=bpy.data.lights.new(name,'AREA')
    lamp.energy=power
    lamp.shape='DISK'
    lamp.size=size
    o=bpy.data.objects.new(name,lamp)
    scene.collection.objects.link(o)
    o.location=loc
    aim(o,(0,0,1.1))
light('Softbox',(-3,-4,5),470,4)
light('Fill',(3,-2,3),260,3)
light('Rim',(1,3,4),430,3)
world=bpy.data.worlds.new('Studio')
world.use_nodes=True
world.node_tree.nodes['Background'].inputs[0].default_value=(.24,.27,.32,1)
scene.world=world
bpy.ops.object.camera_add(location=(2.1,-6,2.45))
cam=bpy.context.object
aim(cam,(0,-.1,.85))
cam.data.type='ORTHO'
cam.data.ortho_scale=2.65
scene.camera=cam
scene.render.engine='CYCLES'
scene.cycles.samples=12
scene.cycles.use_denoising=True
scene.render.resolution_x=640
scene.render.resolution_y=640
scene.render.resolution_percentage=100
for area in bpy.context.screen.areas:
    if area.type=='VIEW_3D':
        area.spaces.active.region_3d.view_perspective='CAMERA'
        area.spaces.active.overlay.show_overlays=False
        area.spaces.active.shading.type='MATERIAL'
bpy.ops.object.select_all(action='DESELECT')
coat.select_set(True)
bpy.context.view_layer.objects.active=coat
scene.render.filepath='//EyePet-fur.png'
bpy.ops.file.pack_all()
bpy.context.preferences.filepaths.save_version=0
bpy.ops.wm.save_as_mainfile(filepath=str(out/'EyePet-fur.blend'),compress=True)
bpy.ops.render.render(write_still=True)
