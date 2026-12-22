extends Node2D
## A cosmetic effect. No damage, collision or global project changes.
const Factory = preload("res://vfx/scripts/particle_factory.gd")
const RING = preload("res://vfx/shaders/shockwave.gdshader")
const STAR = preload("res://vfx/shaders/impact_star.gdshader")
const SMOKE = preload("res://vfx/shaders/smoke.gdshader")
var kind := ""
var mode := "burst"
var tint := Color.WHITE
var radius := 100.0
var duration := 1.0
var intensity := 1.0
var quality := 1
var seed_value := 1
var use_particles := true
var use_lights := true
var use_gpu := false
var target := Vector2.ZERO
var elapsed := 0.0
var release := 0.2
var fired := false
var ready_to_run := false
var primary: Sprite2D
var secondary: Sprite2D
var ring_layer: Sprite2D
var light: PointLight2D
var rng := RandomNumberGenerator.new()
var motes: Array[Vector4] = []

func configure(spell_name: String, config: Dictionary, endpoint: Vector2) -> void:
    kind = spell_name
    mode = str(config.get("mode", "burst"))
    tint = config.get("color", Color.WHITE)
    radius = maxf(8.0, float(config.get("radius", 100.0)))
    duration = maxf(0.35, float(config.get("duration", 1.0)))
    intensity = clampf(float(config.get("intensity", 1.0)), 0.0, 3.0)
    quality = clampi(int(config.get("quality", 1)), 0, 2)
    use_particles = bool(config.get("particles", true))
    use_lights = bool(config.get("lights", quality > 0))
    use_gpu = bool(config.get("gpu_particles", false))
    seed_value = int(config.get("seed", randi()))
    rng.seed = seed_value
    target = endpoint
    release = duration * (0.42 if mode in ["meteor", "projectile"] else 0.22)
    var draw_material := CanvasItemMaterial.new()
    draw_material.light_mode = CanvasItemMaterial.LIGHT_MODE_UNSHADED
    material = draw_material
    primary = make_layer(config["shader"], radius * 2.5, tint)
    secondary = make_layer(STAR, radius * 1.8, tint)
    ring_layer = make_layer(RING, radius * 2.5, tint)
    if mode == "burst" and quality > 0:
        var smoke := make_layer(SMOKE, radius * 2.7, Color(0.25, 0.13, 0.10, 1.0))
        smoke.name = "Smoke"
        move_child(smoke, 0)
    if use_lights:
        light = PointLight2D.new()
        light.texture = Factory.light_texture()
        light.texture_scale = radius * 3.0 / 128.0
        light.color = tint
        light.energy = 0.0
        light.shadow_enabled = false
        add_child(light)
    for i in range((24 + quality * 20) if use_particles else 0):
        motes.append(Vector4(rng.randf_range(0, TAU), rng.randf_range(0.35, 1.0), rng.randf(), rng.randf_range(0.6, 1.8)))
    ready_to_run = true
    update_visuals()

func make_layer(shader: Shader, side: float, color: Color) -> Sprite2D:
    var sprite := Sprite2D.new()
    sprite.texture = Factory.white_texture()
    sprite.scale = Vector2.ONE * side / 2.0
    var mat := ShaderMaterial.new()
    mat.shader = shader
    mat.set_shader_parameter("spell_color", color)
    mat.set_shader_parameter("intensity", intensity)
    mat.set_shader_parameter("phase_alpha", 0.0)
    sprite.material = mat
    add_child(sprite)
    return sprite

func set_layer(sprite: Sprite2D, pos: Vector2, size_px: Vector2, opacity: float, p: float, angle := 0.0) -> void:
    sprite.position = pos
    sprite.scale = size_px / 2.0
    sprite.rotation = angle
    var mat := sprite.material as ShaderMaterial
    mat.set_shader_parameter("progress", clampf(p, 0.0, 1.0))
    mat.set_shader_parameter("age", elapsed)
    mat.set_shader_parameter("phase_alpha", clampf(opacity, 0.0, 1.0))
    sprite.visible = opacity > 0.002

func _process(delta: float) -> void:
    if not ready_to_run:
        return
    elapsed += delta
    if not fired and elapsed >= release:
        fired = true
        if use_particles and not mode in ["vortex", "heal", "shield", "cloud"]:
            var impact := target if mode in ["projectile", "meteor", "beam"] else Vector2.ZERO
            Factory.burst(self, impact, tint, 18 + quality * 22, radius * 2.0,
                    minf(0.7, duration - release), use_gpu, seed_value)
    if elapsed >= duration:
        queue_free()
        return
    update_visuals()
    queue_redraw()

func update_visuals() -> void:
    var charge := clampf(elapsed / release, 0.0, 1.0)
    var p := clampf((elapsed - release) / (duration - release), 0.0, 1.0)
    var fade := pow(1.0 - p, 1.35)
    var alpha := charge if elapsed < release else fade
    var impact := target if mode in ["projectile", "meteor", "beam"] else Vector2.ZERO
    var pos := Vector2.ZERO
    var size := Vector2.ONE * radius * 2.5
    var angle := 0.0
    var primary_alpha := alpha
    match mode:
        "projectile":
            pos = target * charge if elapsed < release else target
            size *= 0.65 + p * 0.8
            primary_alpha = 0.8 if elapsed < release else fade
        "meteor":
            pos = target + Vector2(-radius * 1.8, -radius * 2.8) * (1.0 - charge)
            size *= 0.75 + p * 0.9
            primary_alpha = 0.9 if elapsed < release else fade
        "beam":
            pos = target * 0.5
            size = Vector2(maxf(1.0, target.length()), radius * 2.0)
            angle = target.angle()
            primary_alpha = charge * 0.18 if elapsed < release else fade
        "pillar":
            pos = Vector2(0, -radius * 1.0)
            size = Vector2(radius * 1.1, radius * 3.1)
            primary_alpha = charge * 0.2 if elapsed < release else fade
        "vortex", "heal", "shield", "summon", "cloud":
            primary_alpha = smoothstep(0.0, release, elapsed) * (1.0 - smoothstep(duration * 0.76, duration, elapsed))
        "burst":
            size *= (0.25 + charge * 0.35) if elapsed < release else (0.6 + p * 0.65)
        "frost", "slash", "lightning":
            primary_alpha = charge * 0.25 if elapsed < release else fade
    set_layer(primary, pos, size, primary_alpha, p, angle)
    var peak := pow(1.0 - p, 6.0) if elapsed >= release else charge * 0.08
    if mode in ["vortex", "shield", "cloud", "heal", "summon"]:
        peak *= 0.3
    set_layer(secondary, impact, Vector2.ONE * radius * (1.2 + p), peak, p)
    var ring_alpha := charge * 0.32 if elapsed < release else fade
    if mode in ["projectile", "meteor"] and elapsed < release:
        ring_alpha = 0.0
    if mode in ["shield", "cloud", "vortex", "beam", "slash"]:
        ring_alpha *= 0.25
    set_layer(ring_layer, impact, Vector2.ONE * radius * 2.5, ring_alpha, p if elapsed >= release else 0.25 + charge * 0.25)
    var smoke := get_node_or_null("Smoke") as Sprite2D
    if smoke != null:
        set_layer(smoke, impact, Vector2.ONE * radius * (1.5 + p * 1.4), sin(p * PI) * 0.48, p)
    if light != null:
        light.position = pos if elapsed < release else impact
        light.energy = intensity * (0.35 * charge if elapsed < release else 0.3 * fade + peak * 0.75)

func _draw() -> void:
    if not ready_to_run:
        return
    var p := clampf((elapsed - release) / (duration - release), 0.0, 1.0)
    var charge := clampf(elapsed / release, 0.0, 1.0)
    var fade := 1.0 - p
    var center := target if mode in ["projectile", "meteor", "beam"] and elapsed >= release else Vector2.ZERO
    if mode == "lightning" and elapsed >= release and p < 0.45:
        draw_lightning(fade)
    if mode == "frost" and elapsed >= release:
        for i in range(12):
            var a := float(i) * TAU / 12.0
            var d := Vector2.from_angle(a)
            var side := d.orthogonal()
            var base := d * radius * (0.12 + p * 0.63)
            var h := radius * (0.20 + float(i % 3) * 0.06) * minf(p * 9.0 + 0.2, 1.0)
            var pts := PackedVector2Array([base - side * 5.0, base + d*h + side*2.0, base + d*h*0.4 + side*7.0, base + side*4.0])
            draw_colored_polygon(pts, Color(tint, fade * 0.8))
            draw_line(pts[0], pts[1], Color(Color.WHITE, fade * 0.85), 1.4, true)
    if mode in ["projectile", "meteor"] and elapsed < release:
        var head := target * charge if mode == "projectile" else target + Vector2(-radius*1.8,-radius*2.8)*(1.0-charge)
        var direction := target.normalized() if mode == "projectile" else Vector2(1.8,2.8).normalized()
        for i in range(10):
            var u := float(i) / 10.0
            var pt := head - direction * (u * radius * 2.1 * charge)
            draw_circle(pt, radius * 0.29 * (1.0-u), Color(tint, (1.0-u)*0.14))
    if mode == "beam" and elapsed >= release:
        draw_line(Vector2.ZERO, target, Color(tint, fade*0.22), radius*0.62, true)
        draw_line(Vector2.ZERO, target, Color(Color.WHITE, fade*0.9), radius*0.12, true)
    if mode == "vortex":
        draw_circle(Vector2.ZERO, radius * 0.19, Color(0.015,0.009,0.045,charge*fade))
    for m in motes:
        var v := Vector2.from_angle(m.x)
        var pos := center
        var a := fade
        if mode in ["vortex", "summon"]:
            var q := fposmod(elapsed * 0.64 + m.z, 1.0)
            pos = Vector2.from_angle(m.x + elapsed*2.3 + q*2.6) * radius * lerpf(0.95,0.16,q)
            a = sin(q*PI)*charge*fade
        elif mode in ["heal", "cloud", "shield"]:
            var q := fposmod(elapsed * 0.55 + m.z, 1.0)
            pos = v * radius * m.y * 0.75 + Vector2(0,-q*radius*0.85)
            a = sin(q*PI)*charge*fade
        elif elapsed < release:
            pos = v * radius * lerpf(0.9,0.12,charge)*m.y
            a = charge * 0.7
        else:
            pos += v * radius * (0.12 + p * 1.1) * m.y + Vector2(0,-sin(p*PI)*radius*0.20*m.z)
        var size := m.w * (1.0 if quality > 0 else 0.65)
        if mode == "heal" and m.z < 0.25:
            draw_line(pos-Vector2(size*2,0),pos+Vector2(size*2,0),Color(tint,a),1.5,true)
            draw_line(pos-Vector2(0,size*2),pos+Vector2(0,size*2),Color(tint,a),1.5,true)
        else:
            draw_circle(pos, size*2.2, Color(tint,a*0.14))
            draw_circle(pos, size, Color(tint.lerp(Color.WHITE,0.55),a*0.85))

func draw_lightning(fade: float) -> void:
    var local_rng := RandomNumberGenerator.new()
    local_rng.seed = seed_value + int(elapsed * 18.0)
    var points := PackedVector2Array([Vector2(0,-radius*2.6)])
    for i in range(1, 10):
        var t := float(i) / 10.0
        points.append(Vector2(local_rng.randf_range(-1,1)*radius*0.45*sin(t*PI), -radius*2.6*(1.0-t)))
    points.append(Vector2.ZERO)
    draw_polyline(points, Color(tint,fade*0.19), 15.0, true)
    draw_polyline(points, Color(tint,fade*0.8), 4.0, true)
    draw_polyline(points, Color(Color.WHITE,fade), 1.8, true)
    for i in [3,6]:
        var a := points[i]
        var b := a + Vector2(local_rng.randf_range(-1,1)*radius*0.6, radius*0.35)
        var c := b + Vector2(local_rng.randf_range(-1,1)*radius*0.3, radius*0.35)
        draw_polyline(PackedVector2Array([a,b,c]),Color(tint,fade*0.7),2.0,true)
