"""Original Lantern Grove kit. Start with an empty background Blender process."""
import bpy, bmesh, sys, math, json, struct
from pathlib import Path
from mathutils import Vector, Matrix, Euler
from math import sin,cos,pi

# Colours are sRGB. Convert to linear before storing them in Blender.
INK='201b35'; MILK='fff4cb'; HONEY='ffc85a'; BRASS='d78a39'; WOOD='794141'
TEAL='298f9c'; MINT='7deac6'; AQUA='35d1d5'; SKY='a8f5ff'; RED='e36548'
IRIS='6552aa'; GRAPE='443464'; ROSE='ffb174'; ROCK='748396'; DARK='394357'
def linear(s):
    v=int(s,16)/255
    return v/12.92 if v<=.04045 else ((v+.055)/1.055)**2.4
def pigment(c):
    if c not in palette:
        m=bpy.data.materials.new('Paint_'+c)
        m.diffuse_color=(*[linear(c[i:i+2]) for i in (0,2,4)],1)
        m.roughness=.68
        palette[c]=m
    return palette[c]
def empty(name,p,parent=None):
    o=bpy.data.objects.new(name,None)
    bpy.context.collection.objects.link(o)
    o.parent=parent
    o.location=p
    o.empty_display_size=.04
    return o
def part(name='Body',p=(0,0,0)):
    global pivot
    pivot=empty(name,p,root)
    pieces[pivot]=[]
def add(b,c,p=(0,0,0),radius=(1,1,1),rot=None):
    bmesh.ops.recalc_face_normals(b,faces=list(b.faces))
    t=Matrix.Translation(Vector(p)-pivot.location) @ (rot or Matrix.Identity(4)) @ Matrix.Diagonal((*radius,1))
    b.transform(t)
    b.verts.index_update()
    pieces[pivot].append((c,[tuple(v.co) for v in b.verts],[[v.index for v in f.verts] for f in b.faces]))
    b.free()
def blob(c,p,r,k=2):
    b=bmesh.new()
    bmesh.ops.create_icosphere(b,subdivisions=k,radius=1.)
    add(b,c,p,r)
def box(c,p,r,e=.02,tilt=0):
    b=bmesh.new()
    bmesh.ops.create_cube(b,size=2)
    b.transform(Matrix.Diagonal((*r,1)))
    if e: bmesh.ops.bevel(b,geom=list(b.edges),offset=min(e,.78*min(r)),segments=1,affect='EDGES')
    add(b,c,p,rot=Matrix.Rotation(tilt,4,'Y'))
def rod(c,a,z,r,end=None,n=8):
    b=bmesh.new()
    v=Vector(z)-Vector(a)
    bmesh.ops.create_cone(b,cap_ends=True,cap_tris=False,segments=n,radius1=r,radius2=r if end is None else end,depth=v.length)
    add(b,c,(Vector(z)+Vector(a))/2,rot=v.to_track_quat('Z','Y').to_matrix().to_4x4())
def lathe(c,rows,n=12):
    # (z, radius x, radius y, optional x offset, optional y offset)
    b=bmesh.new()
    prev=None
    for row in rows:
        z,x,y,dx,dy=(*row,0,0)[:5]
        ring=[b.verts.new((dx+x*cos(i*2*pi/n),dy+y*sin(i*2*pi/n),z)) for i in range(n)]
        if prev:
            for i in range(n): b.faces.new([prev[i-1],prev[i],ring[i],ring[i-1]])
        else: b.faces.new(list(reversed(ring)))
        prev=ring
    b.faces.new(ring)
    add(b,c)
def eyes(y,z,span,w,h,c=INK):
    for d in [-1,1]:
        blob(c,(d*span,y,z),(w,.035,h),2)
        if c==INK: blob(MILK,(d*span-.009,y-.031,z+h*.32),(.013,.01,.015),1)
def gem(p,r):
    x,y,z=p
    lathe(AQUA,[(z-r,.012,.012,x,y),(z-.12*r,r*.64,r*.64,x,y),(z+.50*r,r*.51,r*.51,x,y),(z+r,.012,.012,x,y)],6)
def mage():
    part('Body',(0,0,.7))
    lathe(TEAL,[(.27,.38,.31),(.35,.415,.33),(.85,.275,.21),(1.12,.32,.24),(1.24,.16,.15)])
    lathe(HONEY,[(.285,.395,.327),(.33,.418,.343)])
    lathe(WOOD,[(.66,.342,.27),(.75,.319,.245)])
    box(BRASS,(0,-.26,.71),(.084,.03,.069))
    box(ROSE,(-.23,-.252,.65),(.09,.045,.11),.03,-.12)
    lathe(RED,[(.98,.335,.265),(1.13,.43,.32),(1.25,.35,.27)])
    box(HONEY,(0,-.313,1.1),(.09,.045,.09),.02,pi/4)
    box(MINT,(0,-.355,1.1),(.048,.02,.048),.01,pi/4)
    part('Head',(0,0,1.23))
    blob(GRAPE,(0,0,1.49),(.445,.383,.4))
    blob(INK,(0,-.217,1.475),(.373,.234,.29))
    eyes(-.438,1.48,.122,.041,.081,HONEY)
    lathe(IRIS,[(1.68,.49,.445),(1.705,.689,.615),(1.76,.706,.635),(1.8,.427,.39),(2.06,.316,.3,.043),(2.31,.172,.168,.156),(2.44,.092,.094,.339),(2.48,.026,.026,.492)],16)
    lathe(HONEY,[(1.716,.703,.632),(1.746,.716,.645)],16)
    lathe(RED,[(1.802,.437,.4),(1.928,.385,.36,.023)])
    box(HONEY,(-.16,-.361,1.88),(.08,.04,.08),.02,pi/4)
    blob(HONEY,(.507,0,2.477),(.08,.08,.08))
    for d,s in [(1,'L'),(-1,'R')]:
        x=d*.37
        part('Arm.'+s,(x,0,1.12))
        rod(IRIS,(x,0,1.11),(x*1.29,-.045,.725),.12,.165)
        rod(HONEY,(x*1.27,-.043,.77),(x*1.29,-.045,.7),.172)
        blob(ROSE,(x*1.31,-.067,.644),(.115,.12,.137))
        part('Leg.'+s,(d*.16,0,.6))
        box(WOOD,(d*.16,0,.36),(.118,.121,.23),.04)
        box(WOOD,(d*.16,-.044,.126),(.139,.183,.126),.055)
        box(BRASS,(d*.16,0,.226),(.147,.159,.045),.023)
def golem():
    part('Body',(0,0,1.12))
    box(DARK,(0,0,1.36),(.53,.4,.52),.18)
    box(ROCK,(0,0,1.69),(.639,.482,.385),.17)
    box(DARK,(0,-.47,1.64),(.26,.072,.26),.06,pi/4)
    box(MINT,(0,-.54,1.64),(.167,.045,.167),.03,pi/4)
    part('Head',(0,0,2.01))
    box('a4b1b3',(0,-.06,2.384),(.511,.429,.393),.135)
    box(DARK,(0,-.49,2.35),(.385,.064,.158),.06)
    eyes(-.553,2.35,.183,.065,.095,MINT)
    blob('79b355',(.14,-.014,2.745),(.36,.31,.116))
    for d,s in [(1,'L'),(-1,'R')]:
        rod('99ce53',(.16,-.05,2.8),(.17+d*.19,-.039,3.01+d*.05),.091,.012,5)
    for d,s in [(1,'L'),(-1,'R')]:
        part('Arm.'+s,(d*.714,0,1.83))
        box(ROCK,(d*.839,0,1.865),(.30,.41,.32),.117)
        box(DARK,(d*.91,0,1.402),(.206,.273,.274),.089)
        box(MINT,(d*.91,0,1.453),(.23,.3,.056),.04)
        box(ROCK,(d*.992,-.058,1.036),(.336,.437,.36),.133,-d*.12)
        part('Leg.'+s,(d*.31,0,.99))
        box(DARK,(d*.31,0,.647),(.215,.27,.372),.09)
        box(ROCK,(d*.31,-.054,.259),(.291,.394,.259),.108)
def slime():
    part()
    lathe('54c890',[(0,.398,.361),(.084,.607,.542),(.31,.576,.523),(.539,.474,.39),(.711,.254,.223,.035),(.767,.083,.079,.067)])
    eyes(-.486,.343,.171,.048,.083)
    blob('b4fad2',(.244,-.298,.619),(.071,.044,.039))
    blob('b4fad2',(.334,-.254,.563),(.035,.034,.027),1)
    rod('2c8a70',(.058,0,.75),(.297,-.01,.933),.087,.012,6)
def ghost():
    part('Body',(0,0,.55))
    lathe('a5e6f2',[(.385,.43,.36),(.81,.365,.329),(1.19,.457,.424),(1.419,.404,.35),(1.58,.21,.19),(1.61,.09,.086)])
    for i in range(8):
        a=i*pi/4
        blob('a5e6f2',(.318*cos(a),.257*sin(a),.397),(.17,.147,.201+.05*cos(3*a)),1)
    eyes(-.39,1.17,.139,.059,.109)
    for d,s in [(1,'L'),(-1,'R')]:
        part('Arm.'+s,(d*.36,0,1.0))
        blob('c9f6ff',(d*.444,-.133,.929),(.113,.194,.139))
def spider():
    part('Body',(0,0,.45))
    blob(GRAPE,(0,.248,.522),(.446,.513,.414))
    blob(IRIS,(0,-.25,.425),(.401,.361,.328))
    eyes(-.578,.45,.14,.065,.096)
    for d,s in [(1,'L'),(-1,'R')]:
        for i in range(4):
            a=(d*.307,(i-1.5)*.21,.4)
            b=(d*(.741-.065*abs(i-1.5)),a[1]*2.1,.643)
            c=(d*(.962-.074*abs(i-1.5)),a[1]*2.6,.0085)
            part('Leg.'+s+str(i),a)
            rod(GRAPE,a,b,.084,.065,6)
            rod(GRAPE,b,c,.083,.022,6)
            blob(RED,b,(.092,.09,.082),1)
def chest():
    part('Base')
    box(WOOD,(0,0,.25),(.613,.357,.25),.049)
    for z in [.056,.445]:box(BRASS,(0,0,z),(.634,.38,.054))
    for x in [-.477,.477]:
        box(HONEY,(x,0,.267),(.057,.388,.216))
    part('Lid',(0,.35,.5))
    box('a85232',(0,0,.671),(.614,.358,.171),.111)
    for x in [-.477,.477]:
        box(HONEY,(x,0,.671),(.061,.379,.176),.044)
    box(HONEY,(0,-.385,.501),(.135,.035,.121))
    box(INK,(0,-.423,.501),(.028,.009,.05),.006)
def staff():
    part()
    rod(WOOD,(0,0,-.46),(0,0,1.11),.049,.058)
    for z in [-.445,.177,.981,1.072]:rod(HONEY,(0,0,z),(0,0,z+.055),.068)
    for d in [-1,1]:
        rod(BRASS,(0,0,1.08),(d*.221,0,1.273),.071,.054,6)
        rod(HONEY,(d*.221,0,1.273),(d*.212,0,1.503),.054,.009,6)
    gem((0,0,1.439),.292)
def crystal():
    part('Body',(0,0,.66))
    gem((0,0,.66),.481)
    for d in [-1,1]:gem((.365*d,0,.478),.135)
def tree():
    part()
    rod(WOOD,(0,0,0),(0,0,2.21),.31,.115)
    for x,y,z,r,c in [(.024,0,2.126,1.087,'34896e'),(-.641,0,2.391,.842,'64ab57'),(.683,.078,2.486,.761,'8fc24c'),(.026,.163,3.147,.899,'a6ce55')]:
        blob(c,(x,y,z),(r,r*.93,r*.914))
    for x,z in [(.752,2.19),(-.517,2.66),(.053,3.228)]:
        blob(RED,(x,-.764,z),(.122,.122,.132),1)
def sword():
    part()
    rod(WOOD,(0,0,-.181),(0,0,.191),.059)
    box(BRASS,(0,0,-.184),(.077,.074,.068))
    box(HONEY,(0,0,.2),(.291,.07,.055),.038)
    box(AQUA,(0,-.069,.195),(.074,.036,.074),.021,pi/4)
    lathe('c6e1ee',[(.245,.095,.039),(.326,.123,.05),(1.083,.082,.041),(1.313,.003,.003)],4)
def build(factory,out):
    global pieces,palette,root
    bpy.ops.wm.read_factory_settings(use_empty=True)
    bpy.context.preferences.filepaths.save_version=0
    palette={}
    pieces={}
    root=empty('Root',(0,0,0))
    factory()
    for obj,parts in pieces.items():
        verts,faces,cols=[],[],[]
        for colour,vs,fs in parts:
            faces.extend([[i+len(verts) for i in face] for face in fs])
            verts.extend(vs)
            cols.extend([colour]*len(fs))
        mesh=bpy.data.meshes.new(obj.name+'_mesh')
        mesh.from_pydata(verts,[],faces)
        keys=list(dict.fromkeys(cols))
        for c in keys: mesh.materials.append(pigment(c))
        for poly,c in zip(mesh.polygons,cols): poly.material_index=keys.index(c)
        assert not mesh.validate()
        mesh.update()
        render=bpy.data.objects.new(obj.name+'_surface',mesh)
        bpy.context.collection.objects.link(render)
        render.parent=obj
    stem=out/factory.__name__
    bpy.context.view_layer.update()
    bpy.ops.wm.save_as_mainfile(filepath=str(stem)+'.blend')
    bpy.ops.export_scene.gltf(filepath=str(stem)+'.glb',export_format='GLB',export_animations=False)
    buf=stem.with_suffix('.glb').read_bytes()
    manifest=json.loads(buf[20:20+struct.unpack_from('<I',buf,12)[0]])
    counts=[manifest['accessors'][pr['indices']]['count']//3 for m in manifest['meshes'] for pr in m['primitives']]
    metadata=dict(asset=stem.name,blender=bpy.app.version_string,units='metres',blender_forward='-Y',blender_up='+Z',pivots={o.name:list(o.location) for o in pieces},triangles=sum(counts),surfaces=len(counts),colours=list(palette))
    stem.with_suffix('.json').write_text(json.dumps(metadata,indent=2))
    print(stem.name,sum(counts),'triangles',len(counts),'surfaces')
if __name__=='__main__':
    if not bpy.app.background: raise RuntimeError('Use a fresh background Blender process')
    args=sys.argv[sys.argv.index('--')+1:]
    out=Path(args[0]).resolve()
    out.mkdir(parents=True,exist_ok=True)
    makers=[mage,golem,slime,ghost,spider,chest,staff,crystal,tree,sword]
    if len(args)>1:
        makers=[{f.__name__:f for f in makers}[name] for name in args[1:]]
    for factory in makers:
        if any((out/factory.__name__).with_suffix(ext).exists() for ext in ('.blend','.glb','.json')):
            raise FileExistsError('Choose a fresh output directory')
    for factory in makers: build(factory,out)
