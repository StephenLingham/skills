extends Node3D

var phase := 0.0
var speed := 1.0
var materials: Array[ShaderMaterial] = []
var sky := Environment.new()
var gem := Node3D.new()
var ward := MeshInstance3D.new()
var ring := ColorRect.new()
var daylight := false
var orbit := false
var orbit_angle := 0.0
var orbit_elevation := 0.0
var camera := Camera3D.new()

func prepare(shader: Shader) -> ShaderMaterial:
	var material := ShaderMaterial.new()
	material.shader = shader
	materials.append(material)
	return material

func _ready() -> void:
	sky.background_mode = Environment.BG_COLOR
	sky.background_color = Color("071530")
	camera.environment = sky
	camera.position.z = 5.0
	camera.fov = 40.0
	add_child(camera)
	ward.mesh = SphereMesh.new()
	ward.scale = Vector3.ONE * 2.0
	ward.material_override = prepare(preload("res://ward.gdshader"))
	add_child(ward)
	add_child(gem)
	var crystal := prepare(preload("res://heart.gdshader"))
	for sign_y in [1.0, -1.0]:
		var half := MeshInstance3D.new()
		var cone := CylinderMesh.new()
		cone.radial_segments = 6
		cone.top_radius = 0.0
		cone.bottom_radius = 0.4
		cone.height = 0.72
		cone.cap_bottom = false
		half.mesh = cone
		half.position.y = sign_y * 0.36
		if sign_y < 0:
			half.rotation.x = PI
		half.material_override = crystal
		gem.add_child(half)
	ring.material = prepare(preload("res://sigil.gdshader"))
	ring.size = Vector2(470, 470)
	ring.position = Vector2(245, 65)
	ring.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(ring)
	var help := Label.new()
	help.text = "B  backdrop      S  speed      R  orbit      1  ward      2  sigil      3  core"
	help.position = Vector2(28, 550)
	help.add_theme_color_override("font_outline_color", Color.BLACK)
	help.add_theme_constant_override("outline_size", 5)
	add_child(help)

func _process(delta: float) -> void:
	phase += delta * speed
	gem.rotation.y = phase
	if orbit:
		orbit_angle += delta * speed * 0.45
		orbit_elevation = lerpf(orbit_elevation, 0.23, 1.0 - exp(-delta * speed * 1.5))
		camera.position = Vector3(sin(orbit_angle), orbit_elevation, cos(orbit_angle)).normalized() * 5.0
		camera.look_at(Vector3.ZERO)
	for material in materials:
		material.set_shader_parameter("phase", phase)

func _unhandled_key_input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo:
		match event.keycode:
			KEY_B:
				daylight = not daylight
				sky.background_color = Color("c5ccce") if daylight else Color("071530")
			KEY_S: speed = 0.2 if speed == 1.0 else 1.0
			KEY_R: orbit = not orbit
			KEY_1: ward.visible = not ward.visible
			KEY_2: ring.visible = not ring.visible
			KEY_3: gem.visible = not gem.visible
