extends Node3D
# Original procedural geometry demonstration. One batched ImmediateMesh for ribbons;
# separate mesh instances only for a few solid-looking elements. No gameplay damage.
const Particles = preload("res://vfx/particle_factory_3d.gd")
const Ring = preload("res://vfx/shaders/shockwave.gdshader")
var profile: Dictionary
var target := Vector3.ZERO
var heading := Vector3.FORWARD
var lateral := Vector3.RIGHT
var tint := Color.WHITE
var radius := 2.0
var duration := 2.0
var mode := "gust"
var quality := 1
var elapsed := 0.0
var active := false
var released := false
var mat: ShaderMaterial
var ring_mat: ShaderMaterial
var ribbons := ImmediateMesh.new()
var ribbon_node: MeshInstance3D
var solids: Array[MeshInstance3D] = []
var chain: Array[Vector3] = []
var light: OmniLight3D
var seed_value := 23
var ground: MeshInstance3D
var ground2: MeshInstance3D
var segments := 32

func mesh_node(mesh: Mesh, material: Material, at: Vector3) -> MeshInstance3D:
    var node := MeshInstance3D.new()
    node.mesh = mesh
    node.material_override = material
    node.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
    add_child(node)
    node.position = at
    return node

func shader_material(shader: Shader, power: float) -> ShaderMaterial:
    var result := ShaderMaterial.new()
    result.shader = shader
    result.set_shader_parameter("spell_color", tint)
    result.set_shader_parameter("intensity", power)
    return result

func ring_at(at: Vector3) -> MeshInstance3D:
    var quad := QuadMesh.new()
    quad.size = Vector2.ONE * radius * 2.4
    var node := mesh_node(quad, ring_mat, at + Vector3.UP * 0.045)
    node.rotation.x = -PI/2.0
    return node

func configure(options: Dictionary, local_target: Vector3) -> void:
    profile = options
    target = local_target
    heading = Vector3(target.x, 0.0, target.z).normalized()
    if heading.length_squared() < 0.01:
        heading = Vector3.FORWARD
    lateral = heading.cross(Vector3.UP).normalized()
    tint = options.get("color", Color.WHITE)
    radius = maxf(float(options.get("radius",2.0)),0.1)
    duration = maxf(float(options.get("duration",2.0)),0.1)
    quality = clampi(int(options.get("quality",1)),0,2)
    segments = 20 + 12*quality
    mode = str(options.get("mode","gust"))
    seed_value = int(options.get("seed",23))
    mat = shader_material(options["shader"], 1.5 if mode in ["gust","helix","blade","dash","wave"] else 2.0)
    ring_mat = shader_material(Ring, 1.2)
    ribbon_node = mesh_node(ribbons,mat,Vector3.ZERO)
    if mode in ["helix","radial","storm","spikes","roots","portal","blink","implosion","dome","shower"]:
        ground = ring_at(target)
    if mode == "blink":
        ground2 = ring_at(Vector3.ZERO)
    match mode:
        "portal":
            var quad := QuadMesh.new()
            quad.size = Vector2.ONE*radius*2.0
            var portal := mesh_node(quad,mat,target+Vector3.UP*radius)
            portal.quaternion = Quaternion(Vector3.BACK, heading)
            solids.append(portal)
        "dome":
            var sphere := SphereMesh.new()
            sphere.radius = radius
            sphere.height = radius
            sphere.is_hemisphere = true
            # The flat rim of a hemisphere sits on local y=0.
            solids.append(mesh_node(sphere,mat,target))
        "lance", "spikes":
            var crystal := CylinderMesh.new()
            crystal.top_radius = 0.0
            crystal.bottom_radius = radius*0.18 if mode=="lance" else radius*0.12
            crystal.height = radius*2.5 if mode=="lance" else radius*0.9
            crystal.radial_segments = 5
            var count := 1 if mode=="lance" else 9+quality*4
            for i in range(count):
                solids.append(mesh_node(crystal,mat,target))
        "serpent", "missiles":
            var sphere := SphereMesh.new()
            sphere.radius = radius*0.18
            sphere.height = sphere.radius*2.0
            sphere.radial_segments = 12
            sphere.rings = 6
            for i in range(12 if mode=="serpent" else 5):
                solids.append(mesh_node(sphere,mat,target))
        "implosion":
            var sphere := SphereMesh.new()
            sphere.radius = radius*0.25
            sphere.height = sphere.radius*2.0
            var core := StandardMaterial3D.new()
            core.albedo_color = Color("#090411")
            core.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
            solids.append(mesh_node(sphere,core,target+Vector3.UP*0.8))
    if mode == "chain":
        chain.append(Vector3.UP*0.8)
        for point in options.get("chain_points", []):
            if point is Vector3:
                chain.append(to_local(point)+Vector3.UP*0.5)
        if chain.size() == 1:
            chain.append(target+Vector3.UP*0.5)
            chain.append(target+lateral*2.0+Vector3.UP*0.8)
            chain.append(target+heading*2.0+Vector3.UP*0.9)
    if bool(options.get("lights",true)) and quality>0 and mode not in ["gust","dash","blade","wave","roots","spikes"]:
        light = OmniLight3D.new()
        light.light_color = tint
        light.omni_range = maxf(3.0,radius*2.5)
        light.shadow_enabled = false
        light.light_energy = 0.0
        add_child(light)
        light.position = target+Vector3.UP*0.8
    active = true

# Stable, deterministic jitter, avoiding random allocation every frame.
func noise(index: int) -> float:
    return fposmod(sin(float(index+seed_value)*127.1)*43758.5453,1.0)

func vertex(at: Vector3, uv: Vector2) -> void:
    ribbons.surface_set_uv(uv)
    ribbons.surface_add_vertex(at)

# Crossed strips avoid disappearing edge-on and work without camera billboarding.
# UV.x follows the path; UV.y spans its width.
func strip(points: PackedVector3Array, width: float, taper: bool = true) -> void:
    if points.size()<2 or width<=0.001:
        return
    for i in range(points.size()-1):
        var a := points[i]
        var b := points[i+1]
        var direction := (b-a).normalized()
        if direction.length_squared()<0.001:
            continue
        var side := direction.cross(Vector3.UP).normalized()
        if side.length_squared()<0.01:
            side = direction.cross(Vector3.RIGHT).normalized()
        var second := direction.cross(side).normalized()
        var u0 := float(i)/float(points.size()-1)
        var u1 := float(i+1)/float(points.size()-1)
        var w0 := width*(0.12+0.88*sin(u0*PI)) if taper else width
        var w1 := width*(0.12+0.88*sin(u1*PI)) if taper else width
        for axis in [side,second]:
            var aa: Vector3 = axis*w0
            var bb: Vector3 = axis*w1
            vertex(a-aa,Vector2(u0,0)); vertex(a+aa,Vector2(u0,1)); vertex(b+bb,Vector2(u1,1))
            vertex(a-aa,Vector2(u0,0)); vertex(b+bb,Vector2(u1,1)); vertex(b-bb,Vector2(u1,0))

func arc(center: Vector3, r: float, start: float, span: float, height: float, width: float) -> void:
    var pts := PackedVector3Array()
    for i in range(segments+1):
        var a := start+span*float(i)/float(segments)
        pts.append(center+Vector3(cos(a)*r,height,sin(a)*r))
    strip(pts,width,false)

func bolt(a: Vector3,b: Vector3,index: int,width: float,branch: bool = true) -> void:
    var pts := PackedVector3Array()
    var tick := int(elapsed*16.0)*31+index*101
    for i in range(11):
        var u := float(i)/10.0
        var jitter := Vector3(noise(tick+i)-0.5,noise(tick+i+17)-0.5,noise(tick+i+33)-0.5)*sin(u*PI)*0.8
        pts.append(a.lerp(b,u)+jitter)
    strip(pts,width,false)
    if branch:
        var start := pts[4]
        var end := start+lateral*(noise(tick+71)-0.5)*2.0+Vector3.UP*0.55
        bolt(start,end,index+100,width*0.5,false)

func build(p: float, travel: float) -> void:
    ribbons.clear_surfaces()
    ribbons.surface_begin(Mesh.PRIMITIVE_TRIANGLES,mat)
    var fade := maxf(0.05,sin(PI*p))
    var center := target+Vector3.UP*0.25
    match mode:
        "helix", "implosion":
            for j in range(3+quality*2):
                var pts := PackedVector3Array()
                for i in range(segments+1):
                    var u := float(i)/float(segments)
                    var a := u*TAU*2.0+float(j)*TAU/float(3+quality*2)-elapsed*3.8
                    var r := radius*(0.22+0.68*u)*fade
                    var h := u*radius*2.0
                    if mode=="implosion":
                        r = radius*(1.0-u*0.8)*(1.0-p*0.8)
                        h = 0.5+sin(u*PI)*0.8
                    pts.append(target+Vector3(cos(a)*r,h+0.1,sin(a)*r))
                strip(pts,radius*0.045*fade)
        "gust", "dash", "cone", "jet", "drain":
            for j in range(4+quality*3):
                var pts := PackedVector3Array()
                var offset := (float(j)/float(3+quality*3)-0.5)*2.0
                for i in range(segments+1):
                    var u := float(i)/float(segments)
                    var advance := u
                    if mode in ["gust","dash"]:
                        advance = clampf(p*1.25-0.3+u*0.55,0.0,1.0)
                    var spread := radius*offset*(0.15+u) if mode=="cone" else radius*offset*0.35
                    var h := 0.6+sin(u*PI)*radius*0.2+sin(u*8.0+elapsed*6.0+float(j))*0.12
                    if mode=="jet":
                        h += sin(u*PI)*radius*0.75
                    pts.append(Vector3.ZERO.lerp(target,advance)+lateral*spread+Vector3.UP*h)
                strip(pts,0.045*radius*fade)
        "blade", "wave":
            var at := Vector3.ZERO.lerp(target,travel)+Vector3.UP*0.75
            for j in range(2+quality):
                var pts := PackedVector3Array()
                for i in range(segments+1):
                    var u := float(i)/float(segments)*PI-PI*0.5
                    var h := sin(float(j)*0.3)*0.25
                    if mode=="wave":
                        h += cos(u)*radius*0.7
                    pts.append(at+lateral*sin(u)*radius+heading*cos(u)*radius*0.45+Vector3.UP*h-heading*float(j)*0.18)
                strip(pts,radius*0.08*fade)
        "radial":
            for j in range(2+quality):
                arc(target,radius*maxf(0.03,p-float(j)*0.07),0.0,TAU,0.08+float(j)*0.13,0.045*fade)
            for j in range(12+quality*8):
                var a := float(j)*TAU/float(12+quality*8)
                var d := Vector3(cos(a),0.0,sin(a))
                strip(PackedVector3Array([center+d*radius*p*0.45,center+d*radius*p]),0.045*fade)
        "chain":
            if p>0.1 and p<0.8:
                for i in range(chain.size()-1):
                    bolt(chain[i],chain[i+1],i,0.045*fade)
        "storm":
            for j in range(3+quality*2):
                var phase := fposmod(p*2.0+float(j)*0.21,1.0)
                if phase<0.35:
                    var a := noise(j+50)*TAU
                    var at := target+Vector3(cos(a),0.0,sin(a))*radius*noise(j+71)
                    bolt(at+Vector3.UP*5.5,at,j,0.05*fade)
        "roots":
            for j in range(6+quality*3):
                var a := float(j)*TAU/float(6+quality*3)
                var pts := PackedVector3Array()
                for i in range(segments+1):
                    var u := float(i)/float(segments)*minf(p*2.0,1.0)
                    var d := a+sin(u*7.0+float(j))*0.3
                    pts.append(target+Vector3(cos(d)*u*radius,0.08+sin(u*PI)*0.4,sin(d)*u*radius))
                strip(pts,0.065*fade)
        "blink", "portal", "dome", "spikes":
            for j in range(3):
                arc(target,radius*(0.55+0.13*float(j))*fade,elapsed*(1.0+float(j)),TAU*0.8,0.1+float(j)*0.15,0.04*fade)
        "lance":
            var at := Vector3.UP*0.8+target*travel
            strip(PackedVector3Array([at-heading*radius*2.0,at]),radius*0.10*fade)
        "serpent":
            var pts := PackedVector3Array()
            for i in range(segments+1):
                var u := float(i)/float(segments)
                var a := u*TAU*1.35+elapsed*1.5
                pts.append(target+Vector3(cos(a)*radius*1.3,0.4+u*radius*1.7,sin(a)*radius*1.3))
            strip(pts,radius*0.09*fade)
            for i in range(solids.size()):
                solids[i].position = pts[int(float(i)/float(solids.size()-1)*segments)]
        "shower":
            for j in range(6+quality*3):
                var u := clampf((p-float(j)*0.035)*1.8,0.0,1.0)
                if u>0.0 and u<1.0:
                    var a := noise(j)*TAU
                    var at := target+Vector3(cos(a),0.0,sin(a))*radius*noise(j+90)
                    var head := at+Vector3(-1.5,6.0,0.5)*(1.0-u)
                    strip(PackedVector3Array([head+Vector3(-0.6,2.0,0.2),head]),0.12*fade)
                elif u>=1.0 and p<float(j)*0.035+0.72:
                    var a := noise(j)*TAU
                    var at := target+Vector3(cos(a),0.0,sin(a))*radius*noise(j+90)
                    arc(at,radius*0.22,0.0,TAU,0.07,0.05*fade)
        "missiles":
            for j in range(solids.size()):
                var pts := PackedVector3Array()
                for i in range(segments+1):
                    var u := clampf(travel-0.22+float(i)/float(segments)*0.22,0.0,1.0)
                    pts.append(Vector3.ZERO.lerp(target,u)+Vector3.UP*(0.5+sin(u*PI)*(1.1+float(j)*0.2))+lateral*sin(u*PI)*(float(j)-2.0)*0.6)
                strip(pts,0.055*fade)
                solids[j].position = pts[pts.size()-1]
    # Empty geometry during anticipation must not end an empty surface.
    # A tiny off-ground degenerate triangle is invisible and keeps the API valid.
    vertex(Vector3.ZERO,Vector2.ZERO); vertex(Vector3.ZERO,Vector2.ZERO); vertex(Vector3.ZERO,Vector2.ZERO)
    ribbons.surface_end()

func _process(delta: float) -> void:
    if not active:
        return
    elapsed += delta
    var p := clampf(elapsed/duration,0.0,1.0)
    if p>=1.0:
        queue_free()
        return
    for material in [mat,ring_mat]:
        material.set_shader_parameter("progress",p)
        material.set_shader_parameter("age",elapsed)
    var fade := maxf(0.02,sin(PI*p))
    var moving := mode in ["lance","missiles","blade","wave"]
    var impact_at := 0.68 if moving else 0.18
    # Gust/dash strips start at 1.25*p - 0.3 and span 0.55 of the path.
    if mode in ["gust","dash"]:
        impact_at = 0.60
    var travel := minf(1.0,p/impact_at)
    var impact := target+Vector3.UP*0.25
    if moving:
        var height := 0.8 if mode=="lance" else (0.5 if mode=="missiles" else 0.75)
        impact = target+Vector3.UP*height
        if p>=impact_at:
            var remaining := maxf(0.001,(1.0-p)/(1.0-impact_at))
            for solid in solids:
                solid.scale = Vector3.ONE*remaining
    if mode=="lance":
        solids[0].position = Vector3.UP*0.8+target*travel
        solids[0].quaternion = Quaternion(Vector3.UP,heading)
    elif mode=="spikes":
        for i in range(solids.size()):
            var a := float(i)*2.39996
            var h := clampf((p-float(i)*0.015)*5.0,0.0,1.0)*fade
            solids[i].position = target+Vector3(cos(a)*radius*noise(i),radius*0.42*h,sin(a)*radius*noise(i))
            solids[i].scale = Vector3.ONE*maxf(0.01,h)
    elif mode=="implosion":
        solids[0].scale = Vector3.ONE*maxf(0.02,fade*(1.0-p))
    elif mode in ["portal","dome"]:
        solids[0].scale = Vector3.ONE*fade
    build(p,travel)
    if not released and p>=impact_at:
        released = true
        if bool(profile.get("particles",true)):
            Particles.burst(self,impact,tint,18+quality*18,maxf(0.01,duration*minf(0.65,(1.0-p)*0.9)),radius*1.5,bool(profile.get("gpu",false)),mode in ["helix","portal","blink"])
    if light!=null:
        if moving:
            light.position = solids[0].position if not solids.is_empty() else target*travel+Vector3.UP*0.75
        light.light_energy = 1.5*fade
    if mode=="blink" and ground2!=null:
        ground2.visible = p<0.55

func cancel() -> void:
    queue_free()
