extends RefCounted

# Mesh particles require no textures. Use CPU on Compatibility/Web when GPU
# particles are unsupported or undesirable; test actual target hardware.
static func burst(parent: Node3D, at: Vector3, tint: Color, count: int,
        life: float, speed: float, gpu: bool, rising: bool = false) -> Node3D:
    var mesh := SphereMesh.new()
    mesh.radius = 0.045
    mesh.height = 0.09
    mesh.radial_segments = 6
    mesh.rings = 3
    var mat := StandardMaterial3D.new()
    mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
    mat.albedo_color = tint.lerp(Color.WHITE, 0.4)
    mat.emission_enabled = true
    mat.emission = tint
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
