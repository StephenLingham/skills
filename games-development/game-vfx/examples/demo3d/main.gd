extends Node3D
const VFX = preload("res://vfx/spell_library_3d.gd")
var effects: Node3D
var camera: Camera3D
var select_spell: OptionButton
var quality_menu: OptionButton
var gpu_toggle: CheckButton
var light_toggle: CheckButton
var auto_toggle: CheckButton
var stats: Label
var names: Array[String] = []
var auto_clock := 0.0
var angle := 0.0

var env := Environment.new()
var floor_mat := StandardMaterial3D.new()
var bright := false

func _ready() -> void:
    var world := WorldEnvironment.new()
    env.background_mode = Environment.BG_COLOR
    env.background_color = Color("#101526")
    env.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
    env.ambient_light_color = Color("#a7b9e0")
    env.ambient_light_energy = 0.55
    if RenderingServer.get_current_rendering_method() == "forward_plus":
        env.glow_enabled = true
    world.environment = env
    add_child(world)
    var sun := DirectionalLight3D.new()
    sun.rotation_degrees = Vector3(-52,-30,0)
    sun.light_energy = 0.8
    add_child(sun)
    var floor_node := MeshInstance3D.new()
    var floor_mesh := PlaneMesh.new()
    floor_mesh.size = Vector2(24,24)
    floor_mat.albedo_color = Color("#293247")
    floor_mat.roughness = 0.85
    floor_mesh.material = floor_mat
    floor_node.mesh = floor_mesh
    add_child(floor_node)
    var grid_mat := StandardMaterial3D.new()
    grid_mat.albedo_color = Color("#424d63")
    for i in range(-10,11):
        for axis in range(2):
            var grid_line := MeshInstance3D.new()
            var grid_mesh := BoxMesh.new()
            grid_mesh.size = Vector3(0.018,0.012,20) if axis==0 else Vector3(20,0.012,0.018)
            grid_mesh.material = grid_mat
            grid_line.mesh = grid_mesh
            add_child(grid_line)
            grid_line.position = Vector3(i,0.008,0) if axis==0 else Vector3(0,0.008,i)
    camera = Camera3D.new()
    add_child(camera)
    camera.current = true
    update_camera()
    effects = Node3D.new()
    add_child(effects)
    names = VFX.names()
    var canvas := CanvasLayer.new()
    add_child(canvas)
    var panel := PanelContainer.new()
    panel.position = Vector2(16,16)
    canvas.add_child(panel)
    var margin := MarginContainer.new()
    for side in ["left","right","top","bottom"]:
        margin.add_theme_constant_override("margin_"+side,12)
    panel.add_child(margin)
    var col := VBoxContainer.new()
    margin.add_child(col)
    var title := Label.new()
    title.text = "PROCEDURAL SPELL VFX LAB / 3D"
    title.add_theme_font_size_override("font_size",22)
    col.add_child(title)
    var bar := HBoxContainer.new()
    col.add_child(bar)
    select_spell = OptionButton.new()
    for name in names:
        select_spell.add_item(name.capitalize())
    bar.add_child(select_spell)
    quality_menu = OptionButton.new()
    for q in ["Low","Medium","High"]:
        quality_menu.add_item(q)
    quality_menu.select(1)
    bar.add_child(quality_menu)
    gpu_toggle = CheckButton.new()
    gpu_toggle.text = "GPU"
    gpu_toggle.button_pressed = RenderingServer.get_current_rendering_method() != "gl_compatibility"
    bar.add_child(gpu_toggle)
    light_toggle = CheckButton.new()
    light_toggle.text = "Lights"
    light_toggle.button_pressed = true
    bar.add_child(light_toggle)
    auto_toggle = CheckButton.new()
    auto_toggle.text = "Auto"
    auto_toggle.button_pressed = true
    bar.add_child(auto_toggle)
    var stress := Button.new()
    stress.text = "Stress x20"
    stress.pressed.connect(stress_test)
    bar.add_child(stress)
    var clear := Button.new()
    clear.text = "Clear"
    clear.pressed.connect(func():
        for child in effects.get_children():
            child.queue_free())
    bar.add_child(clear)
    var guide := Label.new()
    guide.text = "B background   S slow   G glow (Forward+)   1/2/3/4 cast 1/10/50/100"
    col.add_child(guide)
    stats = Label.new()
    col.add_child(stats)
    cast_at(Vector3.ZERO)

func update_camera() -> void:
    camera.position = Vector3(sin(angle)*13.5,10.5,cos(angle)*13.5)
    camera.look_at(Vector3(0,1.0,0))

func cast_at(at: Vector3) -> void:
    VFX.cast(effects,names[select_spell.selected],at+Vector3(-5,0,2),at,
        {"quality":quality_menu.selected,"gpu":gpu_toggle.button_pressed,"lights":light_toggle.button_pressed})
    auto_clock = 0.0

func stress_test() -> void:
    for i in range(20):
        cast_at(Vector3((i%5-2)*3.0,0,(float(i/5)-1.5)*3.0))

func _process(delta: float) -> void:
    if effects == null:
        return
    stats.text = "Click ground / Space: cast | Q/E: orbit | FPS %d | Active %d" % [Engine.get_frames_per_second(),effects.get_child_count()]
    auto_clock += delta
    if auto_toggle.button_pressed and auto_clock>4.0:
        cast_at(Vector3.ZERO)
    if Input.is_physical_key_pressed(KEY_Q):
        angle -= delta
        update_camera()
    if Input.is_physical_key_pressed(KEY_E):
        angle += delta
        update_camera()

func _unhandled_input(event: InputEvent) -> void:
    if event is InputEventMouseButton and event.pressed and event.button_index==MOUSE_BUTTON_LEFT:
        var start := camera.project_ray_origin(event.position)
        var direction := camera.project_ray_normal(event.position)
        var hit = Plane(Vector3.UP,0.0).intersects_ray(start,direction)
        if hit != null:
            cast_at(hit)
    elif event is InputEventKey and event.pressed and not event.echo and event.keycode==KEY_SPACE:
        cast_at(Vector3.ZERO)
    elif event is InputEventKey and event.pressed and not event.echo:
        match event.keycode:
            KEY_B:
                bright = not bright
                env.background_color = Color("#e2ebff") if bright else Color("#101526")
                floor_mat.albedo_color = Color("#e6dfcb") if bright else Color("#293247")
            KEY_G:
                if RenderingServer.get_current_rendering_method() == "forward_plus":
                    env.glow_enabled = not env.glow_enabled
            KEY_S:
                Engine.time_scale = 0.25 if Engine.time_scale == 1.0 else 1.0
            KEY_1, KEY_2, KEY_3, KEY_4:
                preview_count([1,10,50,100][event.keycode - KEY_1])

func preview_count(count: int) -> void:
    auto_toggle.button_pressed = false
    for child in effects.get_children():
        child.queue_free()
    var width := ceili(sqrt(float(count)))
    var spacing := 11.0 / maxf(1.0,width - 1.0)
    for i in count:
        var offset := Vector2(i % width, floori(float(i)/width)) - Vector2.ONE * ((width-1)*0.5)
        cast_at(Vector3(offset.x*spacing,0,offset.y*spacing))
