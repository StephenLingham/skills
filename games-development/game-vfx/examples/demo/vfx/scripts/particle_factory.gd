extends RefCounted
## Runtime-generated textures, cached and shared by all effects.
static var _white: Texture2D
static var _spark: Texture2D
static var _light: Texture2D

static func white_texture() -> Texture2D:
    if _white == null:
        var image := Image.create(2, 2, false, Image.FORMAT_RGBA8)
        image.fill(Color.WHITE)
        _white = ImageTexture.create_from_image(image)
    return _white

static func spark_texture() -> Texture2D:
    if _spark == null:
        _spark = _radial(24, true)
    return _spark

static func light_texture() -> Texture2D:
    if _light == null:
        _light = _radial(128, false)
    return _light

static func _radial(side: int, spark: bool) -> Texture2D:
    var img := Image.create(side, side, false, Image.FORMAT_RGBA8)
    for y in range(side):
        for x in range(side):
            var p := Vector2(x, y) / float(side - 1) * 2.0 - Vector2.ONE
            var dist := p.length()
            var alpha := pow(maxf(0.0, 1.0 - dist), 1.8 if spark else 2.5)
            img.set_pixel(x, y, Color(1.0, 1.0, 1.0, alpha))
    return ImageTexture.create_from_image(img)

static func burst(parent: Node2D, pos: Vector2, tint: Color, amount: int,
        speed: float, life: float, use_gpu: bool, seed_value: int) -> Node2D:
    var ramp := Gradient.new()
    ramp.offsets = PackedFloat32Array([0.0, 0.18, 1.0])
    ramp.colors = PackedColorArray([Color.WHITE, tint, Color(tint, 0.0)])
    var blend := CanvasItemMaterial.new()
    blend.blend_mode = CanvasItemMaterial.BLEND_MODE_ADD
    blend.light_mode = CanvasItemMaterial.LIGHT_MODE_UNSHADED
    var node: Node2D
    if use_gpu:
        var gpu := GPUParticles2D.new()
        gpu.emitting = false
        gpu.amount = maxi(1, amount)
        gpu.lifetime = life
        gpu.one_shot = true
        gpu.explosiveness = 1.0
        gpu.local_coords = false
        gpu.visibility_rect = Rect2(-speed * life * 2.0, -speed * life * 2.0, speed * life * 4.0, speed * life * 4.0)
        gpu.texture = spark_texture()
        gpu.material = blend
        gpu.use_fixed_seed = true
        gpu.seed = seed_value & 0x7fffffff
        var pm := ParticleProcessMaterial.new()
        pm.particle_flag_disable_z = true
        pm.direction = Vector3(1, 0, 0)
        pm.spread = 180.0
        pm.gravity = Vector3(0, 28, 0)
        pm.initial_velocity_min = speed * 0.35
        pm.initial_velocity_max = speed
        pm.scale_min = 0.14
        pm.scale_max = 0.36
        var ramp_tex := GradientTexture1D.new()
        ramp_tex.gradient = ramp
        pm.color_ramp = ramp_tex
        gpu.process_material = pm
        node = gpu
        parent.add_child(gpu)
        gpu.position = pos
        gpu.finished.connect(gpu.queue_free)
        gpu.emitting = true
    else:
        var cpu := CPUParticles2D.new()
        cpu.emitting = false
        cpu.amount = maxi(1, amount)
        cpu.lifetime = life
        cpu.one_shot = true
        cpu.explosiveness = 1.0
        cpu.local_coords = false
        cpu.texture = spark_texture()
        cpu.material = blend
        cpu.direction = Vector2.RIGHT
        cpu.spread = 180.0
        cpu.gravity = Vector2(0, 28)
        cpu.initial_velocity_min = speed * 0.35
        cpu.initial_velocity_max = speed
        cpu.scale_amount_min = 0.14
        cpu.scale_amount_max = 0.36
        cpu.color_ramp = ramp
        cpu.use_fixed_seed = true
        cpu.seed = seed_value & 0x7fffffff
        node = cpu
        parent.add_child(cpu)
        cpu.position = pos
        cpu.finished.connect(cpu.queue_free)
        cpu.emitting = true
    return node
