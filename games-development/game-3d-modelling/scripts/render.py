"""Render a GLB turntable or an action with Blender Cycles, CPU only."""
import bpy, math, sys, argparse
from pathlib import Path
from mathutils import Vector
p=argparse.ArgumentParser()
p.add_argument("source",type=Path)
p.add_argument("out",type=Path)
p.add_argument("--frames",type=int,default=1)
p.add_argument("--size",type=int,default=512)
p.add_argument("--span",type=float,default=0,help="Fixed orthographic width in world units")
p.add_argument("--clip",default="")
p.add_argument("--elevation",type=float,default=14)
p.add_argument("--angle",type=float,default=25)
p.add_argument("--samples",type=int,default=6)
a=p.parse_args(sys.argv[sys.argv.index("--")+1:])
if not a.source.is_file() or min(a.frames,a.size,a.samples)<1:
    p.error("Supply a valid source and positive counts")
a.out.mkdir(exist_ok=True,parents=True)
bpy.ops.wm.read_factory_settings(use_empty=True)
bpy.ops.import_scene.gltf(filepath=str(a.source.resolve()))
s=bpy.context.scene
s.render.engine='CYCLES'
s.cycles.device='CPU'
s.cycles.samples=a.samples
s.cycles.use_denoising=False
s.render.film_transparent=True
s.render.image_settings.file_format='PNG'
s.render.image_settings.color_mode='RGBA'
s.render.resolution_x=s.render.resolution_y=a.size
s.render.resolution_percentage=100
s.view_settings.view_transform="AgX"
s.view_settings.look="AgX - Medium High Contrast"
s.world=bpy.data.worlds.new('Ambient')
s.world.color=(.54,.57,.68)
tracks=[t for ob in s.objects if ob.animation_data for t in ob.animation_data.nla_tracks]
if a.clip:
    matches=[t for t in tracks if t.name==a.clip]
    if not matches:
        raise ValueError("Choose a track from "+str(sorted(set(t.name for t in tracks))))
    for ob in s.objects:
        if ob.animation_data and ob.animation_data.nla_tracks:
            ob.animation_data.action=None
    for t in tracks:
        t.mute=t.name!=a.clip
    start=min(st.frame_start for t in matches for st in t.strips)
    end=max(st.frame_end for t in matches for st in t.strips)
else:
    start=end=0
def pose(f):
    s.frame_set(int(f),subframe=f-int(f))
    bpy.context.view_layer.update()
points=[]
for j in range(9 if a.clip else 1):
    pose(start+(end-start)*j/8)
    dg=bpy.context.evaluated_depsgraph_get()
    for obj in s.objects:
        if obj.type=='MESH':
            o=obj.evaluated_get(dg)
            points.extend(o.matrix_world@v.co for v in o.data.vertices)
low=Vector(map(min,zip(*points)))
high=Vector(map(max,zip(*points)))
center=(low+high)*.5
span=max((high-low).length,0.001)
bpy.ops.object.camera_add()
cam=s.camera=bpy.context.object
cam.data.type='ORTHO'
cam.data.clip_start=.001
cam.data.clip_end=span*20
def aim(o):
    o.rotation_euler=(center-o.location).to_track_quat('-Z','Y').to_euler()
for xyz,power,tint in [((-3,-4,5),510,(1,.88,.74)),((4,-1,3),230,(.69,.83,1)),((1,3,4),620,(.82,.92,1))]:
    bpy.ops.object.light_add(type='AREA',location=center+Vector(xyz)*span)
    light=bpy.context.object
    light.data.energy=power*span*span
    light.data.color=tint
    light.data.size=span*3
    aim(light)
def place(i):
    angle=math.radians(a.angle)+(0 if a.clip else 2*math.pi*i/a.frames)
    cam.location=center+Vector((math.sin(angle),-math.cos(angle),math.tan(math.radians(a.elevation))))*span*3
    aim(cam)
bounds=[Vector((x,y,z)) for x in (low.x,high.x) for y in (low.y,high.y) for z in (low.z,high.z)]
bound=0
for i in range(a.frames):
    place(i)
    inv=cam.rotation_euler.to_matrix().transposed()
    for v in bounds:
        x,y,z=inv@(v-center)
        bound=max(bound,abs(x),abs(y))
cam.data.ortho_scale=a.span if a.span>0 else max(.001,2.18*bound)
for i in range(a.frames):
    place(i)
    pose(start+(end-start)*i/max(1,a.frames-1))
    dest=a.out/f"{a.source.stem}_{i:04}.png"
    if dest.exists():
        raise FileExistsError(dest)
    s.render.filepath=str(dest.resolve())
    bpy.ops.render.render(write_still=True)
