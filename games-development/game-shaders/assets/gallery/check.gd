extends SceneTree

func _initialize() -> void:
	run_checks.call_deferred()

func run_checks() -> void:
	var scene = preload("res://study.tscn").instantiate()
	root.add_child(scene)
	if scene.materials.size() != 3:
		push_error("Expected three layers")
		quit(1)
		return
	for key in [KEY_B, KEY_S, KEY_R, KEY_1, KEY_2, KEY_3]:
		var event := InputEventKey.new()
		event.keycode = key
		event.pressed = true
		scene._unhandled_key_input(event)
	scene._process(0.5)
	if not scene.daylight or not scene.orbit or not is_equal_approx(scene.phase, 0.1) or scene.gem.visible or scene.ward.visible or scene.ring.visible:
		push_error("Preview controls failed")
		quit(1)
		return
	for material in scene.materials:
		if not material.shader or not material.shader.code.contains("uniform float phase") or not is_equal_approx(material.get_shader_parameter("phase"), scene.phase):
			push_error("Missing layer or clock")
			quit(1)
			return
	var last_position: Vector3 = scene.camera.position
	scene.orbit = false
	scene._process(9.0)
	scene.orbit = true
	scene._process(0.01)
	if scene.camera.position.distance_to(last_position) > 0.02:
		push_error("Orbit jumped on resume")
		quit(1)
		return
	print("Three shader layers, controls and phase wiring passed")
	quit(0)
