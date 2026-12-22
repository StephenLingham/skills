extends Node3D
const NativeTrail = preload("res://vfx/native_trail_3d.gd")
const Particles = preload("res://vfx/particle_factory_3d.gd")
const Ring = preload("res://vfx/shaders/shockwave.gdshader")
const Rune = preload("res://vfx/shaders/rune_circle.gdshader")
const Orb = preload("res://vfx/shaders/orb.gdshader")
const Beam = preload("res://vfx/shaders/beam.gdshader")
var mats: Array[ShaderMaterial] = []
var main_mesh: MeshInstance3D
var ground_ring: MeshInstance3D
var light: OmniLight3D
var shards: Array[MeshInstance3D] = []
var bolts: Array[MeshInstance3D] = []
var tail: Array[MeshInstance3D] = []
var native_trail: Node3D
var target := Vector3.ZERO
var tint := Color.WHITE
var radius := 2.0
var duration := 1.0
var elapsed := 0.0
var mode := "burst"
var profile: Dictionary
var rng := RandomNumberGenerator.new()
var released := false
var quality := 1
var ready_to_play := false

func material(shader: Shader, power: float = 1.4) -> ShaderMaterial:
    var mat := ShaderMaterial.new()
    mat.shader = shader
    mat.set_shader_parameter("spell_color", tint)
    mat.set_shader_parameter("intensity", power)
    mats.append(mat)
    return mat

func mesh_node(mesh: Mesh, mat: Material, at: Vector3) -> MeshInstance3D:
    var node := MeshInstance3D.new()
    node.mesh = mesh
    node.material_override = mat
    node.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
    add_child(node)
    node.position = at
    return node

func disc(shader: Shader, at: Vector3, size: float, power: float = 1.4) -> MeshInstance3D:
    var quad := QuadMesh.new()
    quad.size = Vector2.ONE * size
    var node := mesh_node(quad, material(shader, power), at)
    node.rotation.x = -PI / 2.0
    return node

func orb(shader: Shader, at: Vector3, r: float) -> MeshInstance3D:
    var sphere := SphereMesh.new()
    sphere.radius = r
    sphere.height = r * 2.0
    sphere.radial_segments = 24
    sphere.rings = 12
    return mesh_node(sphere, material(shader), at)

func tube(a: Vector3, b: Vector3, width: float, mat: Material) -> MeshInstance3D:
    var cyl := CylinderMesh.new()
    cyl.top_radius = width
    cyl.bottom_radius = width
    cyl.height = maxf(a.distance_to(b), 0.001)
    cyl.radial_segments = 10
    var node := mesh_node(cyl, mat, (a+b)*0.5)
    var direction := (b-a).normalized()
    if direction.length_squared() > 0.01:
        node.quaternion = Quaternion(Vector3.UP, direction)
    return node

func configure(options: Dictionary, local_target: Vector3) -> void:
    profile = options
    target = local_target
    tint = options.get("color", Color.WHITE)
    radius = maxf(float(options.get("radius",2.0)),0.1)
    duration = maxf(float(options.get("duration",1.0)),0.1)
    quality = clampi(int(options.get("quality",1)),0,2)
    mode = str(options.get("mode","burst"))
    rng.seed = int(options.get("seed",23))
    var shader: Shader = options["shader"]
    var floor_at := target + Vector3.UP * 0.035
    var center := target + Vector3.UP * 0.9
    match mode:
        "projectile":
            main_mesh = orb(shader, Vector3.UP*0.8, radius)
            for i in range(7 + quality*4):
                tail.append(orb(Orb, Vector3.UP*0.8, radius*(0.55-0.025*i)))
            if bool(options.get("native_trails", true)):
                native_trail = NativeTrail.attach(main_mesh, tint, radius*0.7, 0.25)
            ground_ring = disc(Ring, floor_at, radius*6.0)
            ground_ring.visible = false
        "beam":
            main_mesh = tube(Vector3.UP*0.8, center, radius, material(shader,2.0))
            ground_ring = disc(Ring, floor_at, radius*10.0)
        "shield":
            main_mesh = orb(shader, target + Vector3.UP*radius, radius)
            ground_ring = disc(Rune, floor_at, radius*2.2)
        "pillar":
            main_mesh = tube(floor_at, floor_at+Vector3.UP*6.0, radius*0.38, material(shader,2.0))
            ground_ring = disc(Rune, floor_at, radius*3.0)
        "lightning":
            ground_ring = disc(shader, floor_at, radius*2.1)
            var bolt_mat := material(Beam,2.8)
            var previous := target + Vector3.UP*7.0
            for i in range(1, 10):
                var fraction := float(i)/9.0
                var next := target + Vector3.UP*7.0*(1.0-fraction)
                next += Vector3(rng.randf_range(-0.6,0.6),0,rng.randf_range(-0.6,0.6))*(1.0-fraction)
                bolts.append(tube(previous,next,0.05,bolt_mat))
                previous = next
        "meteor":
            main_mesh = orb(Orb, target+Vector3(-3,7,0), radius*0.38)
            ground_ring = disc(shader, floor_at, radius*2.4)
            for i in range(8):
                tail.append(orb(Orb, main_mesh.position, radius*(0.23-0.015*i)))
        "cloud":
            ground_ring = disc(Ring, floor_at, radius*2.1)
            for i in range(5+quality*3):
                var angle := float(i)*TAU/float(5+quality*3)
                var at := target+Vector3(cos(angle)*radius*0.4,0.65+rng.randf()*0.6,sin(angle)*radius*0.4)
                var q := QuadMesh.new()
                q.size = Vector2.ONE*radius*1.5
                var cloud := mesh_node(q, material(shader), at)
                cloud.rotation.y = angle
                shards.append(cloud)
        _:
            ground_ring = disc(shader, floor_at, radius*2.2)
            if mode in ["burst","frost"]:
                disc(Ring, floor_at+Vector3.UP*0.01, radius*2.2)
            if mode in ["burst","summon","vortex","heal"]:
                main_mesh = orb(Orb, center, radius*0.25)
            if mode in ["frost","summon","vortex","heal","burst"]:
                for i in range(8+quality*5):
                    var crystal := PrismMesh.new()
                    crystal.size = Vector3(0.16, 0.65, 0.16)
                    shards.append(mesh_node(crystal, material(Orb), center))
    if bool(options.get("lights",true)) and quality>0:
        light = OmniLight3D.new()
        light.light_color = tint
        light.omni_range = maxf(radius*2.8, 3.0)
        light.light_energy = 0.0
        light.shadow_enabled = false
        add_child(light)
        light.position = center
    ready_to_play = true

func _process(delta: float) -> void:
    if not ready_to_play:
        return
    elapsed += delta
    var p := clampf(elapsed/duration,0.0,1.0)
    for mat in mats:
        mat.set_shader_parameter("progress",p)
        mat.set_shader_parameter("age",elapsed)
    var release_at := 0.18
    if mode in ["projectile","meteor"]:
        release_at = 0.68
        var from := Vector3.UP*0.8 if mode=="projectile" else target+Vector3(-3,7,0)
        var to := target+Vector3.UP*0.45
        var travel := clampf(p/release_at,0.0,1.0)
        main_mesh.position = from.lerp(to,travel)
        if native_trail != null and p >= release_at and native_trail.get_parent() == main_mesh:
            native_trail.reparent(self, true)
            native_trail.set("emitting", false)
        main_mesh.visible = p < release_at
        for i in range(tail.size()):
            var lag := travel-float(i+1)*0.045
            tail[i].visible = native_trail == null and lag>0.0 and p<release_at
            tail[i].position = from.lerp(to,clampf(lag,0.0,1.0))
        ground_ring.visible = p>=release_at
        if light != null:
            light.position = main_mesh.position
    if mode == "lightning":
        for bolt in bolts:
            bolt.visible = p>=release_at and p<0.48
    if mode == "cloud":
        for i in range(shards.size()):
            shards[i].rotate_y(delta*0.18)
    elif not shards.is_empty():
        for i in range(shards.size()):
            var a := TAU*float(i)/float(shards.size())
            var distance := radius*(0.15+0.75*p)
            var h := 0.3+sin(p*PI)*1.3
            if mode in ["vortex","summon","heal"]:
                a += elapsed*2.0
                distance = radius*(0.9-0.6*p) if mode=="vortex" else radius*0.65
                h = 0.3+fposmod(p+float(i)*0.09,1.0)*2.3
            shards[i].position = target+Vector3(cos(a)*distance,h,sin(a)*distance)
            shards[i].rotation.y = a
            shards[i].scale = Vector3.ONE*maxf(0.02,sin(p*PI))
    if main_mesh != null and mode in ["burst","summon","vortex","heal"]:
        main_mesh.scale = Vector3.ONE*maxf(0.02,sin(p*PI))
    if not released and p>=release_at:
        released = true
        if bool(profile.get("particles",true)):
            var contact := main_mesh.position if mode in ["projectile","meteor"] else target+Vector3.UP*0.35
            Particles.burst(self,contact,tint,20+quality*24,maxf(0.01,duration*(1.0-p)*0.9),radius*2.0,bool(profile.get("gpu",false)),mode in ["heal","summon"])
    if ground_ring != null and mode in ["projectile","meteor"]:
        var impact_progress := clampf((p-release_at)/(1.0-release_at),0.0,1.0)
        (ground_ring.material_override as ShaderMaterial).set_shader_parameter("progress",impact_progress)
    if light != null:
        light.light_energy = (0.15+2.0*exp(-pow((p-release_at)*8.0,2.0)))*(1.0-p)
    if p>=1.0:
        queue_free()

func cancel() -> void:
    queue_free()
