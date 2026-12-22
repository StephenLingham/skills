extends Node3D

# Tint, count, lifetime, diameter, initial speed, spread, vertical acceleration,
# spawn radius, one-shot, additive.
const PRESETS = {
	"Embers": ["ff8028", 32, 1.6, .17, 1.3, 18, .15, .38, false, true],
	"Sparkles": ["e0c8ff", 24, .75, .23, .38, 170, .1, .8, false, true],
	"Energy": ["32dcff", 48, 2.1, .14, .32, 75, .08, .75, false, true],
	"Trail": ["317dff", 54, .55, .31, .08, 180, 0., .08, false, true],
	"Burst": ["ff5a21", 56, .68, .3, 3.4, 180, -1., .05, true, true],
	"Healing": ["49ffb3", 38, 1.45, .24, 1.4, 7, .1, .5, false, true],
	"Electrical": ["8acaff", 24, .22, .13, 6., 180, -1., .08, true, true],
	"Souls": ["a3fffc", 22, .8, .22, .16, 170, .1, .14, false, true],
	"Orbit": ["cb71ff", 36, .4, .15, .1, 45, 0., .05, false, true],
	"Legendary": ["ffb72e", 68, 1.35, .24, 3., 22, -3., .28, true, true],
	"Smoke": ["7b7890", 20, 2.1, .93, .58, 22, .16, .24, false, false],
	"Dust": ["cba577", 40, .85, .34, 1.1, 75, -.8, .28, true, false],
	"Disintegrate": ["c864ff", 76, 1.2, .12, 1.1, 48, .36, .5, true, true]
}
@export_enum("Embers","Sparkles","Energy","Trail","Burst","Healing","Electrical","Souls","Orbit","Legendary","Smoke","Dust","Disintegrate") var preset := "Embers"
@export var tint := Color.WHITE
@export_range(0.0, 5.0) var intensity := 1.0
@export_range(.01, 4.0) var speed := 1.0
@export_range(.01, 4.0) var size_factor := 1.0
@export_range(.05, 3.0) var life_factor := 1.0
@export_range(0.0, 3.0) var density := 1.0
@export var cpu := false
@export var destination := Vector3.ZERO # World position for Souls
@export var target: Node3D
@export var travel_time := 1.2
var emitter
var age := 0.0
var origin := Vector3.ZERO
var base_reach := 0.
var path_margin := Vector3.ZERO
var endpoint := Vector3.ZERO

func _ready():
	rebuild()

func rebuild():
	set_process(false)
	if is_instance_valid(emitter):
		emitter.free()
	emitter = null
	age = 0.
	origin = global_position
	if density <= 0.0 or intensity <= 0.0:
		return
	var p: Array = PRESETS[preset]
	var life: float = p[2] * life_factor
	var velocity: float = p[4] * speed
	var diameter: float = p[3] * size_factor
	var grad := Gradient.new()
	grad.offsets = PackedFloat32Array([0., .14, .55, 1.])
	grad.colors = PackedColorArray([Color(1,1,1,1 if p[8] else 0), Color.WHITE, Color(1,1,1,.56), Color(1,1,1,0)])
	var radial := GradientTexture2D.new()
	radial.fill = GradientTexture2D.FILL_RADIAL
	radial.fill_from = Vector2(.5,.5)
	radial.fill_to = Vector2(1,.5)
	radial.gradient = Gradient.new()
	radial.gradient.offsets = PackedFloat32Array([0,.25,.63,1])
	radial.gradient.colors = PackedColorArray([Color.WHITE, Color(1,1,1,.62), Color(1,1,1,.14), Color(1,1,1,0)])
	var mat := StandardMaterial3D.new()
	mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	mat.blend_mode = BaseMaterial3D.BLEND_MODE_ADD if p[9] else BaseMaterial3D.BLEND_MODE_MIX
	mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	mat.billboard_mode = BaseMaterial3D.BILLBOARD_PARTICLES
	mat.vertex_color_use_as_albedo = true
	mat.albedo_texture = radial
	var col := Color(p[0]) * tint
	mat.albedo_color = Color(col.r*intensity,col.g*intensity,col.b*intensity,col.a*(1. if p[9] else .46))
	var quad := QuadMesh.new()
	quad.size = Vector2.ONE * diameter
	quad.material = mat
	var curve := Curve.new()
	curve.add_point(Vector2(0, .4 if preset == "Smoke" else 1.))
	curve.add_point(Vector2(1, 1. if preset == "Smoke" else .14))
	var process_mat
	if cpu:
		emitter = CPUParticles3D.new()
		emitter.mesh = quad
		emitter.color_ramp = grad
		emitter.scale_amount_curve = curve
		emitter.emission_shape = CPUParticles3D.EMISSION_SHAPE_SPHERE
		process_mat = emitter
	else:
		emitter = GPUParticles3D.new()
		emitter.draw_pass_1 = quad
		process_mat = ParticleProcessMaterial.new()
		process_mat.emission_shape = ParticleProcessMaterial.EMISSION_SHAPE_SPHERE
		var ramp := GradientTexture1D.new()
		ramp.gradient = grad
		process_mat.color_ramp = ramp
		var ct := CurveTexture.new()
		ct.curve = curve
		process_mat.scale_curve = ct
		emitter.process_material = process_mat
		base_reach = p[7] + diameter + velocity*life + absf(p[6])*life*life + 4.
		emitter.visibility_aabb = AABB(-Vector3.ONE*base_reach, Vector3.ONE*2.*base_reach)
	process_mat.direction = Vector3.UP
	process_mat.spread = p[5]
	process_mat.gravity = Vector3.UP * p[6]
	process_mat.initial_velocity_min = velocity * .55
	process_mat.initial_velocity_max = velocity
	process_mat.emission_sphere_radius = p[7]
	emitter.amount = maxi(1,roundi(p[1]*density))
	emitter.lifetime = life
	emitter.local_coords = false
	emitter.one_shot = p[8]
	emitter.explosiveness = .96 if p[8] else 0.
	emitter.emitting = false
	add_child(emitter)
	replay()

func stop():
	set_process(false)
	if is_instance_valid(emitter):
		emitter.emitting = false

func replay():
	if not is_instance_valid(emitter):
		return
	age = 0.
	origin = global_position
	endpoint = destination
	if not cpu:
		emitter.visibility_aabb = AABB(-Vector3.ONE*base_reach, Vector3.ONE*2.*base_reach)
	path_margin = Vector3.ZERO
	set_process(preset == "Orbit" or preset == "Souls")
	update_path()
	emitter.restart()

func _process(delta):
	age += delta
	update_path()

func update_path():
	if not is_instance_valid(emitter):
		return
	if preset == "Orbit":
		emitter.position = Vector3(cos(age*4.),sin(age*4.)*.32,sin(age*4.))*.9
	elif preset == "Souls":
		var t := clampf(age/maxf(.01,travel_time),0.,1.)
		if is_instance_valid(target) and target.is_inside_tree():
			endpoint = target.global_position
		if not cpu:
			# Conservative local bounds for old world-space particles as the source moves.
			var span := (to_local(endpoint) - to_local(origin)).abs()
			if not path_margin.max(span).is_equal_approx(path_margin):
				path_margin = path_margin.max(span)
				var extent := Vector3.ONE*base_reach + 2.*path_margin
				emitter.visibility_aabb = AABB(-extent, 2.*extent)
		emitter.global_position = origin.lerp(endpoint,t) + Vector3.UP*4.*t*(1.-t)
		if t >= 1.:
			stop()
