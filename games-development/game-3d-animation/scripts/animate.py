"""Create rigid-weighted rigs and clips on the supplied example models.
Run with Blender's Python. Commands and coordinate conventions in SKILL.md.
"""
import json
import struct
import sys
from pathlib import Path
from math import pi, sin, cos, tau
import bpy
from mathutils import Vector, Euler

FPS = 30
# Clip frame intervals. Include both endpoints for a clean loop seam.
CLIPS = {
    "mage": {"Idle": 90, "Walk": 30, "Cast": 39},
    "golem": {"Idle": 108, "Walk": 48, "Slam": 54},
    "slime": {"Bounce": 30}, "ghost": {"Hover": 90},
    "spider": {"Skitter": 21}, "chest": {"Open": 30},
    "crystal": {"Float": 120}, "tree": {"Sway": 120}
}
CONTACT = {"Slam": 30, "Cast": 21}
ONCE = {"Slam", "Cast", "Open"}


def rig_model(kind):
    root = bpy.data.objects["Root"]
    parts = {obj.name: obj for obj in root.children if obj.type == 'EMPTY'}
    needed = {
        "mage": ("Head", "Body", "Arm.L", "Arm.R", "Leg.L", "Leg.R"),
        "chest": ("Base", "Lid"),
        "ghost": ("Body", "Arm.L", "Arm.R"),
        "spider": ("Body", *(f"Leg.{s}{i}" for s in "LR" for i in range(4))),
    }
    required = needed.get("mage" if kind == "golem" else kind, ("Body",))
    if not set(required) <= set(parts):
        raise ValueError(f"{kind}: missing groups {set(required)-set(parts)}")
    pivots = {n: p.matrix_world.translation.copy() for n, p in parts.items()}
    data = bpy.data.armatures.new("Rig")
    rig = bpy.data.objects.new("Rig", data)
    bpy.context.collection.objects.link(rig)
    bpy.context.view_layer.objects.active = rig
    rig.show_in_front = True
    data.display_type = "STICK"
    bpy.ops.object.mode_set(mode="EDIT")
    base = data.edit_bones.new("Root")
    base.head, base.tail = (0, 0, 0), (0, .15, 0)
    for name, pivot in pivots.items():
        b = data.edit_bones.new(name)
        b.head = pivot
        direction = (0, 0, .24)
        if name.startswith(("Leg", "Arm")):
            direction = (0, 0, -.33)
        if kind == "spider" and name.startswith("Leg"):
            direction = (.44 if ".L" in name else -.44, 0, -.14)
        if name == "Lid":
            direction = (0, -.32, 0)
        b.tail = pivot + Vector(direction)
        b.parent = base
    for name in parts:
        if name == "Head" or name.startswith("Arm"):
            data.edit_bones[name].parent = data.edit_bones["Body"]
    if kind in ("mage", "golem"):
        for side, sign in (("L",1), ("R",-1)):
            grip = data.edit_bones.new("Grip."+side)
            grip.parent = data.edit_bones["Arm."+side]
            grip.head = ((sign*.484,-.067,.644) if kind=="mage" else (sign*.992,-.058,1.036))
            grip.tail = grip.head+Vector((0,.1,0))
    bpy.ops.object.mode_set(mode="OBJECT")
    # Bake world transforms, assign full weights per rigid segment, preserve materials.
    meshes = []
    for name, part in parts.items():
        for obj in list(part.children_recursive):
            if obj.type != "MESH":
                continue
            if obj.modifiers or obj.vertex_groups:
                raise ValueError(f"Apply modelling modifiers and inspect old weights first: {obj.name}")
            world = obj.matrix_world.copy()
            obj.parent = None
            obj.data = obj.data.copy()
            obj.data.transform(world)
            obj.matrix_world = world.Identity(4)
            group = obj.vertex_groups.new(name=name)
            group.add(list(range(len(obj.data.vertices))), 1.0, "REPLACE")
            meshes.append(obj)
    stray = [o.name for o in bpy.context.scene.objects if o.type == "MESH" and o not in meshes]
    if not meshes or stray:
        raise ValueError(f"Inspect unassigned geometry {stray}")
    for obj in [*parts.values(), root]:
        bpy.data.objects.remove(obj, do_unlink=True)
    bpy.ops.object.select_all(action='DESELECT')
    for obj in meshes:
        obj.select_set(True)
    skin = meshes[0]
    bpy.context.view_layer.objects.active = skin
    if len(meshes) > 1:
        bpy.ops.object.join()
    skin.name = kind.title() + "Skin"
    skin.parent = rig
    skin.modifiers.new("Skin", "ARMATURE").object = rig
    if not all(len(v.groups) == 1 and abs(v.groups[0].weight-1)<1e-5 for v in skin.data.vertices):
        raise ValueError("Bad skin weights")
    bpy.context.view_layer.objects.active = rig
    feet = {}
    if kind in ("mage","golem"):
        for name in ["Leg.L","Leg.R"]:
            idx = skin.vertex_groups[name].index
            feet[name] = [(v.co.y, v.co.z-pivots[name].z) for v in skin.data.vertices
                          if v.groups[0].group == idx]
    return rig, pivots, feet


def ramp(t, a, b):
    s = max(0., min(1., (t-a)/(b-a)))
    return s*s*(3-2*s)


def poses(kind, clip, t, pivots, feet):
    # Local offsets and rotations expressed in the common rest-space axes.
    phase = t*tau
    pose = {}
    def put(b, loc=(0,0,0), rot=(0,0,0), scale=(1,1,1)):
        pose[b] = (Vector(loc), Euler(rot).to_quaternion(), Vector(scale))
    if clip in ("Idle","Walk","Cast","Slam"):
        h = pivots["Body"].z
        heavy = kind == "golem"
        if clip == "Idle":
            put("Body", (0, 0, .023*h*sin(phase)), (.026*sin(phase),0,.028*cos(phase)))
            put("Head", rot=(.04*sin(phase-.5),0,-.1*cos(phase)))
            for s, d in (("L",1),("R",-1)):
                put("Arm."+s, rot=(.045*cos(phase-.35),-d*.035*sin(phase-.28),0))
        elif clip == "Walk":
            swing = .34 if heavy else .46
            put("Body", (.06*h*cos(phase),0,.035*h*cos(2*phase)), (.07,.03*cos(phase),.105*sin(phase)))
            put("Head", rot=(-.06+.025*cos(2*phase-.45),0,-.09*sin(phase-.18)))
            for s,d in (("L",1),("R",-1)):
                # Keep the lowest point of each rigid boot on the floor in stance.
                a = swing*d*sin(phase)
                lift = max(0,-d*cos(phase))**2
                low = min(y*sin(a)+z*cos(a) for y,z in feet["Leg."+s])
                dz = pivots["Leg."+s].z*(.19*lift-1)-low
                put("Leg."+s, (0,0,dz), (a,0,0))
                put("Arm."+s, rot=(-.8*swing*d*sin(phase-.24),-.055*d,0))
        else:
            hit = CONTACT[clip] / CLIPS[kind][clip]
            prep = ramp(t,0,.38) - ramp(t,.38,hit)
            snap = ramp(t,.38,hit) - ramp(t,hit+.05,1)
            settle = ramp(t,hit,hit+.12) - ramp(t,hit+.12,1)
            put("Body",(0,.06*h*prep-.075*h*snap,-.07*h*prep-.09*h*settle),
                (-.17*prep+.29*snap,0,(.25*prep-.15*snap) if not heavy else 0))
            put("Head", rot=(.075*prep-.17*snap+.05*settle,0,0))
            for s,d in (("L",1),("R",-1)):
                a = (-2.7*prep-.85*snap) if heavy else (.45*prep-1.91*snap if d<0 else -1.1*prep-.72*snap)
                put("Arm."+s,rot=(a,-d*(.33*prep+.20*snap),0))
    elif clip == "Bounce":
        air = max(0, sin(pi*(t-.12)/.76)) if .12<t<.88 else 0
        z = 1 - .30*(.5+.5*cos(phase))**14 + .12*sin(phase)**4
        put("Body",(0,0,.46*air),scale=(z**-.5,z**-.5,z))
    elif clip == "Hover":
        put("Body",(0,0,.13*sin(phase)),(.045*cos(phase),.08*sin(phase),.12*cos(phase)))
        for s,d in (("L",1),("R",-1)):
            put("Arm."+s,rot=(-.25+.17*sin(phase-.55),-d*(.2+.125*cos(phase)),0))
    elif clip == "Skitter":
        put("Body",(.021*sin(phase),0,.028*cos(2*phase)),(0,.033*sin(phase),.025*sin(phase)))
        for s,d in (("L",1),("R",-1)):
            for i in range(4):
                p = phase+i*pi+(pi if d<0 else 0)
                put(f"Leg.{s}{i}",rot=(0,-d*.24*max(0,sin(p))**2,d*.29*cos(p)))
    elif clip == "Open":
        put("Lid",rot=(-1.87*ramp(t,.05,.62)+.22*ramp(t,.62,.84)-.035*ramp(t,.84,1),0,0))
    elif clip == "Float":
        put("Body",(0,0,.13*sin(phase*2)),(.105*cos(phase),.06*sin(phase),phase))
    elif clip == "Sway":
        put("Body",rot=(.02*sin(phase*2),.05*cos(phase),0))
    return pose


def bake(kind, rig, pivots, feet):
    ad = rig.animation_data_create()
    basis = {b.name: b.matrix_local.to_quaternion() for b in rig.data.bones}
    fallback = (Vector((0,0,0)),Euler().to_quaternion(),Vector((1,1,1)))
    actions = []
    for clip, frames in CLIPS[kind].items():
        action = bpy.data.actions.new(clip)
        actions.append(action)
        ad.action = action
        last = {}
        for frame in range(frames+1):
            sample = poses(kind, clip, frame/frames, pivots, feet)
            for b in rig.pose.bones:
                v,q,s = sample.get(b.name, fallback)
                inv = basis[b.name].inverted()
                b.location = inv @ v
                rot = inv @ q @ basis[b.name]
                if b.name in last and last[b.name].dot(rot)<0:
                    rot.negate()
                last[b.name] = rot.copy()
                b.rotation_mode = "QUATERNION"
                b.rotation_quaternion = rot
                b.scale = (s.x,s.z,s.y) if kind=="slime" and b.name=="Body" else (1,1,1)
                for key in ("location","rotation_quaternion","scale"):
                    b.keyframe_insert(data_path=key,frame=frame,group=b.name)
        action.use_fake_user = True
    ad.action = actions[0]
    return actions


def run(src,dest):
    kind = src.stem
    bpy.ops.wm.open_mainfile(filepath=str(src), load_ui=False, use_scripts=False)
    bpy.context.preferences.filepaths.save_version = 0
    scene = bpy.context.scene
    scene.render.fps = FPS
    scene.render.fps_base = 1
    scene.frame_start = 0
    rig, pivots, feet = rig_model(kind)
    bake(kind,rig,pivots,feet)
    scene.frame_end = next(iter(CLIPS[kind].values()))
    scene.frame_set(0)
    bpy.ops.wm.save_as_mainfile(filepath=str(dest/f"{kind}.blend"),compress=True)
    glb = dest/f"{kind}.glb"
    bpy.ops.export_scene.gltf(filepath=str(glb),export_format='GLB',
        export_animation_mode="ACTIONS", export_anim_single_armature=True,
        export_frame_range=False, export_force_sampling=True,export_skins=True,
        export_optimize_animation_size=False,export_animations=True)
    data = glb.read_bytes()
    info = json.loads(data[20:20+struct.unpack_from("<I",data,12)[0]])
    lengths = {}
    for a in info["animations"]:
        samplers = [info["accessors"][s["input"]] for s in a["samplers"]]
        lengths[a["name"]] = round(max(s["max"][0] for s in samplers),5)
    expected = {k: round(v/FPS,5) for k,v in CLIPS[kind].items()}
    if not info.get("skins") or lengths != expected:
        raise RuntimeError(f"{kind} missing skin or wrong clip lengths {lengths} vs {expected}")
    manifest = {"asset":kind,"fps":FPS,"joints":len(info["skins"][0]["joints"]),
                "clips":{k:{"seconds":v,"loop":k not in ONCE,"contact_frame":CONTACT.get(k)}
                         for k,v in lengths.items()}}
    (dest/f"{kind}.json").write_text(json.dumps(manifest,indent=2))
    print("Verified",manifest)


if __name__ == "__main__":
    if not bpy.app.background:
        raise RuntimeError("Use a fresh Blender background process")
    argv = sys.argv[sys.argv.index("--")+1:]
    if len(argv)<2:
        raise SystemExit("Expected INPUTDIR OUTPUTDIR [asset ...]")
    root, dest = (Path(arg).resolve() for arg in argv[:2])
    if root == dest:
        raise ValueError("Choose a separate output directory")
    dest.mkdir(parents=True,exist_ok=True)
    for kind in argv[2:] or list(CLIPS):
        if kind not in CLIPS:
            raise ValueError("Unsupported asset "+kind)
        if any((dest / (kind + ext)).exists() for ext in [".blend", ".glb", ".json"]):
            raise FileExistsError("Choose a fresh destination")
        run(root/f"{kind}.blend",dest)
