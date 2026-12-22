extends Node2D
const VFX = preload("res://vfx/scripts/spell_library.gd")
var effects: Node2D
var select_spell: OptionButton
var quality_menu: OptionButton
var gpu_toggle: CheckButton
var light_toggle: CheckButton
var stats: Label
var auto := true
var auto_clock := 0.0
var names: Array[String] = []
var index := 0
var arena_center := Vector2(550, 410)

func _ready() -> void:
    var ambient := CanvasModulate.new()
    ambient.color = Color(0.66,0.69,0.78)
    add_child(ambient)
    effects = Node2D.new()
    add_child(effects)
    names = VFX.names()
    var layer := CanvasLayer.new()
    add_child(layer)
    var panel := PanelContainer.new()
    panel.position = Vector2(16,16)
    panel.size = Vector2(1068,0)
    layer.add_child(panel)
    var margin := MarginContainer.new()
    for side in ["left","right","top","bottom"]:
        margin.add_theme_constant_override("margin_"+side,12)
    panel.add_child(margin)
    var col := VBoxContainer.new()
    margin.add_child(col)
    var heading := Label.new()
    heading.text = "PROCEDURAL SPELL VFX LAB   /   Godot 4.x"
    heading.add_theme_font_size_override("font_size",22)
    col.add_child(heading)
    var bar := HBoxContainer.new()
    col.add_child(bar)
    select_spell = OptionButton.new()
    for n in names:
        select_spell.add_item(n.capitalize())
    select_spell.item_selected.connect(func(i: int):
        index = i
        auto_clock = 10.0)
    bar.add_child(select_spell)
    quality_menu = OptionButton.new()
    for q in ["Low", "Medium", "High"]:
        quality_menu.add_item(q)
    quality_menu.select(1)
    bar.add_child(quality_menu)
    gpu_toggle = CheckButton.new()
    gpu_toggle.text = "GPU particles"
    bar.add_child(gpu_toggle)
    light_toggle = CheckButton.new()
    light_toggle.text = "Lights"
    light_toggle.button_pressed = true
    bar.add_child(light_toggle)
    var loop := CheckButton.new()
    loop.text = "Auto cast"
    loop.button_pressed = true
    loop.toggled.connect(func(v: bool): auto = v)
    bar.add_child(loop)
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
    stats = Label.new()
    col.add_child(stats)
    cast_at(arena_center)

func _process(delta: float) -> void:
    if effects == null:
        return
    stats.text = "Click arena to cast  |  Space: cast  |  Left/right: select  |  FPS %d  |  Active effects %d" % [Engine.get_frames_per_second(), effects.get_child_count()]
    auto_clock += delta
    if auto and auto_clock > 3.1:
        auto_clock = 0.0
        cast_at(arena_center)

func _unhandled_input(event: InputEvent) -> void:
    if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
        var p := get_global_mouse_position()
        if p.y > 145:
            cast_at(p)
            auto_clock = 0.0
    elif event is InputEventKey and event.pressed and not event.echo:
        match event.keycode:
            KEY_SPACE: cast_at(arena_center)
            KEY_LEFT: change_spell(-1)
            KEY_RIGHT: change_spell(1)

func change_spell(step: int) -> void:
    index = posmod(index + step, names.size())
    select_spell.select(index)
    cast_at(arena_center)
    auto_clock = 0.0

func cast_at(pos: Vector2) -> void:
    var key := names[index]
    var start := pos
    var end := pos
    if key in ["arcane_missile","fireball","laser_beam"]:
        start = pos - Vector2(230,25)
    VFX.cast(effects,key,start,end,{"quality":quality_menu.selected,"lights":light_toggle.button_pressed,"gpu_particles":gpu_toggle.button_pressed})

func stress_test() -> void:
    for i in range(20):
        var p := Vector2(140 + (i % 5) * 195, 240 + (i / 5) * 105)
        cast_at(p)

func _draw() -> void:
    draw_rect(Rect2(0,0,1100,720), Color("20283b"))
    for x in range(0,1101,40):
        draw_line(Vector2(x,140),Vector2(x,720),Color("323e52"),1.0)
    for y in range(160,721,40):
        draw_line(Vector2(0,y),Vector2(1100,y),Color("323e52"),1.0)
    draw_arc(arena_center,120,0,TAU,96,Color("4b576c"),1.0,true)
    draw_arc(arena_center,200,0,TAU,96,Color("39465b"),1.0,true)
    draw_circle(arena_center,5,Color("697892"))
