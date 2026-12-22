extends Node3D

var idx := 0
var copies := 1
var cpu := false
var slow := false
var spin := false
var bright := false
var strength := 1.
var elapsed := 0.
var angle := 0.
var bg := Environment.new()
var camera := Camera3D.new()
var label := Label.new()
var effects := Node3D.new()
const EFFECT = preload("effect.gd")

func _ready():
	bg.background_mode = Environment.BG_COLOR
	camera.environment = bg
	add_child(camera)
	add_child(label)
	add_child(effects)
	refresh()

func refresh():
	for old in effects.get_children():
		old.free()
	elapsed = 0.
	var key: String = EFFECT.PRESETS.keys()[idx]
	bg.background_color = Color("#adb7c5") if bright else Color("#070918")
	label.text = "%s   x%d   %s   intensity %.2f   glow %s\nArrows preset   1–4 count   C CPU/GPU   B background   G glow   S slow   R rotate   +/- intensity   Space restart" % [key,copies,"CPU" if cpu else "GPU",strength,bg.glow_enabled]
	label.add_theme_color_override("font_color",Color.BLACK if bright else Color.WHITE)
	for i in copies:
		var fx = preload("effect.tscn").instantiate()
		fx.preset = key
		fx.intensity = strength
		fx.cpu = cpu
		var offset := Vector3.ZERO if copies == 1 else Vector3(sin(i*2.4)*2.,cos(i*1.8),cos(i*2.4)*1.3)
		fx.position = offset + (Vector3.LEFT if key == "Souls" else Vector3.ZERO)
		fx.destination = offset + Vector3.RIGHT
		effects.add_child(fx)

func _process(delta):
	elapsed += delta
	if spin:
		angle += delta*.5
	camera.position = Vector3(sin(angle)*6.,1.8,cos(angle)*6.)
	camera.look_at(Vector3.UP*.6)
	var key: String = EFFECT.PRESETS.keys()[idx]
	if key == "Trail":
		effects.position = Vector3(sin(elapsed*3.)*1.45,cos(elapsed*2.),0.)
	else:
		effects.position = Vector3.ZERO
	if elapsed > 2.35 and (EFFECT.PRESETS[key][8] or key=="Souls"):
		for fx in effects.get_children():
			fx.replay()
		elapsed = 0.

func _unhandled_key_input(event):
	if not event.pressed or event.echo:
		return
	match event.keycode:
		KEY_LEFT: idx = posmod(idx-1,EFFECT.PRESETS.size())
		KEY_RIGHT: idx = (idx+1)%EFFECT.PRESETS.size()
		KEY_1, KEY_2, KEY_3, KEY_4: copies = [1,10,50,100][event.keycode-KEY_1]
		KEY_C: cpu = not cpu
		KEY_B: bright = not bright
		KEY_G: bg.glow_enabled = not bg.glow_enabled
		KEY_S:
			slow = not slow
			Engine.time_scale = .25 if slow else 1.
		KEY_R: spin = not spin
		KEY_EQUAL, KEY_PLUS: strength = minf(5., strength+.25)
		KEY_MINUS: strength = maxf(.25, strength-.25)
		KEY_SPACE: pass
		_: return
	effects.position = Vector3.ZERO
	refresh()
