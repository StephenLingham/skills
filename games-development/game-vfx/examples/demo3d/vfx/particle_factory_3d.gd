extends RefCounted

# Generate the soft mask once. Use CPU on Compatibility/Web when GPU
# particles are unsupported or undesirable; test actual target hardware.
static var mask: GradientTexture2D

static func burst(parent: Node3D, at: Vector3, tint: Color, count: int,
        life: float, speed: float, gpu: bool, rising: bool = false) -> Node3D:
    if mask == null:
        var grad := Gradient.new()
        grad.offsets = PackedFloat32Array([0.0, 0.2, 0.5, 1.0])
        grad.colors = PackedColorArray([Color.WHITE, Color(1,1,1,0.8), Color(1,1,1,0.17), Color(1,1,1,0)])
        mask = GradientTexture2D.new()
        mask.gradient = grad
        mask.fill = GradientTexture2D.FILL_RADIAL
        mask.fill_from = Vector2(0.5, 0.5)
        mask.fill_to = Vector2(1, 0.5)
        mask.width = 64
        mask.height = 64
    var mesh := QuadMesh.new()
    mesh.size = Vector2(0.29,0.29)
    var mat := StandardMaterial3D.new()
    mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
    mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
    mat.blend_mode = BaseMaterial3D.BLEND_MODE_ADD
    mat.billboard_mode = BaseMaterial3D.BILLBOARD_ENABLED
    mat.billboard_keep_scale = true
    mat.vertex_color_use_as_albedo = true
    mat.albedo_texture = mask
    mat.albedo_color = tint.lerp(Color.WHITE, 0.17)
    var fade := Gradient.new()
    fade.colors = PackedColorArray([Color.WHITE, Color(1,1,1,0)])
    mesh.material = mat
    var direction := Vector3.UP if rising else Vector3(0, 1, 0)
    var spread := 35.0 if rising else 180.0
    var gravity := Vector3(0, 0.6, 0) if rising else Vector3(0, -4, 0)
    if gpu:
        var p := GPUParticles3D.new()
        p.emitting = false
        p.amount = maxi(count, 1)
        p.lifetime = life
        p.one_shot = true
        p.explosiveness = 0.95
        p.local_coords = false
        p.visibility_aabb = AABB(Vector3(-12,-12,-12), Vector3(24,24,24))
        p.draw_pass_1 = mesh
        var process := ParticleProcessMaterial.new()
        process.color_ramp = GradientTexture1D.new()
        process.color_ramp.gradient = fade
        process.direction = direction
        process.spread = spread
        process.gravity = gravity
        process.initial_velocity_min = speed * 0.35
        process.initial_velocity_max = speed
        process.scale_min = 0.5
        process.scale_max = 1.6
        p.process_material = process
        parent.add_child(p)
        p.position = at
        p.emitting = true
        return p
    var cpu := CPUParticles3D.new()
    cpu.emitting = false
    cpu.amount = maxi(count, 1)
    cpu.lifetime = life
    cpu.one_shot = true
    cpu.explosiveness = 0.95
    cpu.local_coords = false
    cpu.mesh = mesh
    cpu.color_ramp = fade
    cpu.direction = direction
    cpu.spread = spread
    cpu.gravity = gravity
    cpu.initial_velocity_min = speed * 0.35
    cpu.initial_velocity_max = speed
    cpu.scale_amount_min = 0.5
    cpu.scale_amount_max = 1.6
    parent.add_child(cpu)
    cpu.position = at
    cpu.emitting = true
    return cpu
