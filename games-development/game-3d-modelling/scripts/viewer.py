"""Run only in fresh Blender background mode. Bake a GLB inspection page."""
import bpy, sys, json, math, base64, argparse
from pathlib import Path
import numpy as np

def rgb(material):
    if material is None:
        return [182,192,205]
    c = material.diffuse_color
    if material.use_nodes:
        bs = next((n for n in material.node_tree.nodes if n.type == 'BSDF_PRINCIPLED'), None)
        if bs:
            c = bs.inputs["Base Color"].default_value
    return [round(255 * min(1, max(0, v))**(1/2.2)) for v in c[:3]]

def extract(path, fps):
    bpy.ops.wm.read_factory_settings(use_empty=True)
    scene = bpy.context.scene
    if 'FINISHED' not in bpy.ops.import_scene.gltf(filepath=str(path)):
        raise RuntimeError('GLB import failed')
    meshes = [o for o in scene.objects if o.type=='MESH' and o.visible_get()]
    rigs = [o for o in scene.objects if o.type=='ARMATURE']
    if not meshes:
        raise ValueError('No mesh in ' + path.name)
    ids = [*scene.objects, *bpy.data.shape_keys]
    tracks = [(o.animation_data,t) for o in ids if o.animation_data for t in o.animation_data.nla_tracks if t.strips]
    names = list(dict.fromkeys(t.name for _,t in tracks)) or ['Still']
    faces, clips, poses = [], [], []
    nv = 0
    for name in names:
        times = []
        for data,track in tracks:
            data.action = None
            track.mute = track.name != name
            if not track.mute:
                for strip in track.strips:
                    times += [strip.frame_start,strip.frame_end]
        start,end = (min(times),max(times)) if times else (0,0)
        seconds = (end-start)*scene.render.fps_base/scene.render.fps
        intervals = min(240,math.ceil(seconds*fps))
        clips.append(dict(name=name, start=len(poses), count=intervals+1, seconds=seconds))
        for frame in np.linspace(start,end,intervals+1):
            scene.frame_set(int(frame),subframe=float(frame-int(frame)))
            deps = bpy.context.evaluated_depsgraph_get()
            parts, offset = [], 0
            for obj in meshes:
                target = obj.evaluated_get(deps)
                mesh = target.data
                vertices = np.empty(len(mesh.vertices)*3,dtype=np.float32)
                mesh.vertices.foreach_get('co',vertices)
                m = np.asarray(target.matrix_world)
                parts.append(vertices.reshape(-1,3) @ m[:3,:3].T + m[:3,3])
                if not poses:
                    palette = [rgb(mat) for mat in mesh.materials] or [rgb(None)]
                    mesh.calc_loop_triangles()
                    for tri in mesh.loop_triangles:
                        faces.extend([*(offset+i for i in tri.vertices),*palette[tri.material_index]])
                offset += len(mesh.vertices)
            if not poses:
                nv = offset
            if nv != offset or nv * (len(poses)+1)> 4000000 or not faces:
                raise ValueError('Need fixed nonempty mesh, <=4M sampled vertices. Reduce --fps or clip count.')
            for rig in rigs:
                r = rig.evaluated_get(deps)
                for bone in r.pose.bones:
                    parts.append(np.array([r.matrix_world @ bone.head,r.matrix_world @ bone.tail]))
            poses.append(np.vstack(parts))
    coords = np.asarray(poses)
    visible = coords[:,:nv,:]
    center = (visible.max(axis=(0,1))+visible.min(axis=(0,1)))/2
    coords -= center
    radius = float(np.linalg.norm(coords[:,:nv],axis=2).max())
    if radius<=0 or not np.isfinite(coords).all():
        raise ValueError('Invalid mesh extent')
    scale = float(abs(coords).max())/32767
    raw = np.rint(coords / scale).astype('<i2')
    return dict(title=path.stem,faces=faces,nv=nv,step=raw.shape[1]*3,clips=clips,
                unit=scale/radius,raw=base64.b64encode(raw.tobytes()).decode('ascii'))

PAGE = """<!doctype html><html lang="en"><meta charset=utf-8>
<meta name="viewport" content="width=device-width, initial-scale=1"><title>Model study</title>
<style>
*{box-sizing:border-box}body{background:#0e151d;color:#edf4fa;font:15px system-ui;margin:0 auto;max-width:1440px;padding:16px}
header,footer,section{display:flex;align-items:center;gap:9px;flex-wrap:wrap}
header{justify-content:space-between;margin:0 0 12px}
h1{font-size:20px;margin:0;text-transform:capitalize}small{color:#a6b5c7}
main{display:flex;gap:8px}article{flex:1;min-width:0}
canvas{width:100%;height:58vh;display:block;touch-action:none;border-radius:14px;cursor:grab}
button,select{color:inherit;background:#203043;border:1px solid #334860;border-radius:8px;padding:9px;font:inherit}
button{cursor:pointer}button[aria-pressed=true]{background:#6fdfc5;color:#112733}
input{flex:1;min-width:70px;accent-color:#6fdfc5}
section,footer{padding:12px 0}footer{border-top:1px solid #314256}
@media(max-width:620px){body{padding:9px}main:has(article+article){display:block}main:has(article+article) canvas{height:30vh}}
</style>
<header><h1>Model study</h1><small>Drag to orbit · Scroll or pinch to zoom · Space to pause</small></header>
<main></main>
<footer><button id="fit">Fit</button><button id="game">Gameplay</button><button id="wire">Wireframe</button>
<button id="bones">Skeleton</button><button id="light">Flat light</button><button id="bg">Background</button>
<small>Sampled geometry · Flat materials</small></footer>
<script>
const models=__MODELS__, find=s=>document.querySelector(s);
let yaw=.28,pitch=.19,zoom=1,bg=0,dirty=true,wire=false,bones=false,flat=false;
const palettes=['#202e3e','#ebdfc8','#090e13'];
const clamp=(x,l,h)=>Math.max(l,Math.min(x,h));
function toggle(id,f){find(id).onclick=e=>{e.target.setAttribute('aria-pressed',f());dirty=true}}
toggle('#wire',()=>wire=!wire);toggle('#light',()=>flat=!flat);toggle('#bones',()=>bones=!bones);
find('#fit').onclick=()=>{yaw=.28;pitch=.19;zoom=1;dirty=true};
find('#game').onclick=()=>{yaw=-.62;pitch=.84;zoom=.54;dirty=true};
find('#bg').onclick=()=>{bg=(bg+1)%palettes.length;dirty=true};
function orbit(c){
 const fingers=new Map(),dist=()=>{let [a,b]=fingers.values();return Math.hypot(a.clientX-b.clientX,a.clientY-b.clientY)};
 c.onpointerdown=e=>{c.setPointerCapture(e.pointerId);fingers.set(e.pointerId,e)};
 c.onpointerup=c.onpointercancel=e=>fingers.delete(e.pointerId);
 c.onpointermove=e=>{let old=fingers.get(e.pointerId);if(!old)return;
 let prev=fingers.size===2?dist():0;fingers.set(e.pointerId,e);
 if(prev)zoom=clamp(zoom*dist()/prev,.15,5);
 else{yaw+=(e.clientX-old.clientX)*.011;pitch=clamp(pitch+(e.clientY-old.clientY)*.01,-1.56,1.56)}dirty=true};
 c.onwheel=e=>{e.preventDefault();zoom=clamp(zoom*Math.exp(-e.deltaY*.001),.15,5);dirty=true};
}
function view(m){
 const article=document.createElement('article');find('main').appendChild(article);
 article.innerHTML='<header><h1></h1><small></small></header><canvas></canvas><section><select aria-label="Clip"></select><button></button><input aria-label="Time" type="range" min="0" max="1" step=".001"><select aria-label="Speed"><option value=".25">¼×</option><option value=".5">½×</option><option value="1" selected>1×</option><option value="2">2×</option></select></section>';
 const el=s=>article.querySelector(s),c=el('canvas'),ctx=c.getContext('2d'),btn=el('button'),slider=el('input'),[clip,speed]=article.querySelectorAll('select');
 orbit(c);el('h1').textContent=m.title;el('small').textContent=(m.faces.length/6).toLocaleString()+' triangles · '+((m.step-3*m.nv)/6)+' bones';
 for(const t of m.clips)clip.add(new Option(t.name));
 const raw=Uint8Array.from(atob(m.raw),ch=>ch.charCodeAt(0)),coords=new Int16Array(raw.buffer),p=new Float32Array(m.step),f=m.faces;
 let t=m.clips[0],progress=0,play=false,im,z;
 function playing(x){play=x&&t.seconds>0;btn.textContent=play?'Pause':'Play';btn.disabled=slider.disabled=speed.disabled=!t.seconds;dirty=true}
 playing(true);btn.onclick=()=>playing(!play);slider.oninput=()=>{playing(false);progress=+slider.value};
 clip.onchange=()=>{t=m.clips[clip.selectedIndex];progress=0;playing(true)};
 return dt=>{
 if(!dirty&&!play)return;
 if(play)progress=(progress+dt*speed.value/t.seconds)%1;
 slider.value=progress;
 const factor=Math.min(1.6,devicePixelRatio,960/Math.max(c.clientWidth,c.clientHeight,1));
 const w=Math.max(1,Math.round(c.clientWidth*factor)),h=Math.max(1,Math.round(c.clientHeight*factor));
 if(!im||w!==c.width||h!==c.height){c.width=w;c.height=h;im=ctx.createImageData(w,h);z=new Float32Array(w*h)}
 c.style.background=palettes[bg];let pixels=im.data;pixels.fill(0);z.fill(-Infinity);
 let a=(t.count-1)*progress,k=(t.start+Math.floor(a))*m.step,l=(t.start+Math.ceil(a))*m.step,u=a%1;
 let co=Math.cos(yaw),si=Math.sin(yaw),cp=Math.cos(pitch),sp=Math.sin(pitch),s=.455*Math.min(w,h)*zoom*m.unit;
 const v=i=>((1-u)*coords[k+i]+u*coords[l+i])*s;
 for(let i=0;i<m.step;i+=3){let x=v(i),y=v(i+1),q=v(i+2),d=x*si-y*co;p[i]=w/2+x*co+y*si;p[i+1]=h/2+d*sp-q*cp;p[i+2]=d*cp+q*sp}
 for(let i=0;i<f.length;i+=6){
 let A=f[i]*3,B=f[i+1]*3,C=f[i+2]*3,x=p[A],y=p[A+1],d=p[A+2],bx=p[B]-x,by=p[B+1]-y,bz=p[B+2]-d,cx=p[C]-x,cy=p[C+1]-y,cz=p[C+2]-d;
 let det=bx*cy-by*cx;if(Math.abs(det)<1e-6)continue;
 let nx=by*cz-bz*cy,ny=bz*cx-bx*cz;
 let lum=flat?1:.67+.42*Math.max(0,Math.sign(det)*(-.45*nx-.7*ny+.55*det)/Math.hypot(nx,ny,det));
 let xmax=Math.min(w-1,Math.ceil(Math.max(x,x+bx,x+cx))),ymax=Math.min(h-1,Math.ceil(Math.max(y,y+by,y+cy))),xmin=Math.max(0,Math.floor(Math.min(x,x+bx,x+cx)));
 for(let j=Math.max(0,Math.floor(Math.min(y,y+by,y+cy)));j<=ymax;j++)for(let r=xmin;r<=xmax;r++){
 let xx=r+.5-x,yy=j+.5-y,b=(xx*cy-yy*cx)/det,g=(yy*bx-xx*by)/det;if(b<0||g<0||b+g>1)continue;
 let iz=d+b*bz+g*cz,idx=j*w+r;if(iz<=z[idx])continue;z[idx]=iz;
 let light=wire&&Math.min(b,g,1-b-g)<.045?.23:lum;idx*=4;
 pixels[idx]=f[i+3]*light;pixels[idx+1]=f[i+4]*light;pixels[idx+2]=f[i+5]*light;pixels[idx+3]=255;
 }}
 ctx.putImageData(im,0,0);
 if(bones){for(let i=m.nv*3;i<m.step;i+=6){ctx.beginPath();ctx.moveTo(p[i],p[i+1]);ctx.lineTo(p[i+3],p[i+4]);ctx.lineWidth=5;ctx.strokeStyle='#102836';ctx.stroke();ctx.lineWidth=2;ctx.strokeStyle='#58ffe0';ctx.stroke()}}
 }}
const views=models.map(view);find('#bones').disabled=!models.some(m=>m.step>3*m.nv);
onresize=()=>dirty=true;onkeydown=e=>{if(e.code==='Space'&&e.target===document.body){e.preventDefault();document.querySelectorAll('section button').forEach(b=>b.click())}};
let last=0;function frame(now){let delta=Math.min(.1,(now-last)/1000);last=now;for(let fn of views)fn(delta);dirty=false;requestAnimationFrame(frame)}requestAnimationFrame(frame)
</script></html>"""

if __name__=='__main__':
    if not bpy.app.background:
        raise RuntimeError("Use a fresh background process")
    parser = argparse.ArgumentParser()
    parser.add_argument('source', type=Path)
    parser.add_argument('output', type=Path)
    parser.add_argument('--compare', type=Path)
    parser.add_argument('--fps',type=int,choices=range(1,61),default=24)
    args = parser.parse_args(sys.argv[sys.argv.index('--')+1:])
    if args.output.exists():
        parser.error("Choose a fresh output path")
    if args.output.suffix.lower() != '.html':
        parser.error('Use a new .html output path')
    data = [extract(p.resolve(),args.fps) for p in (args.source,args.compare) if p]
    args.output.parent.mkdir(exist_ok=True,parents=True)
    args.output.write_text(PAGE.replace('__MODELS__',json.dumps(data,separators=(',',':')).replace('<','\\u003c')),encoding="utf-8")
    print('Preview',[(d['title'],len(d['faces'])//6,[clip['name'] for clip in d['clips']]) for d in data])
