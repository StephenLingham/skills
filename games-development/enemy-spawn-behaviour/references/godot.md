# Godot 4 integration

Copy [enemy_spawn_pattern.gd](../assets/enemy_spawn_pattern.gd) into the target project, then preload it from the spawner and enemy script. The helper handles credit-to-count conversion, batch splitting, rectangular placement, and the rise curve. It does not instantiate enemies or depend on an arena scene.

## Spawn loop

- Pass accumulated credits, the number of available population slots, and the remaining frame budget to `available_count`. Pass its result to `clump_sizes`. If an existing wave schedule already delivers batches, call `clump_sizes` with the scheduled count after applying the population and frame caps.
- For each size, pass `Vector2(player.global_position.x, player.global_position.z)` and the X/Z components of the player's world movement velocity to `plan_clump`. Use a persistent `RandomNumberGenerator` per spawner. For the original flat arena use `Rect2(-46.0, -46.0, 92.0, 92.0)`, where the inside wall faces were at ±47.5. The rectangle describes valid enemy centres, with body clearance already removed.
- `plan_clump` returns X/Z positions in one group or an empty array if the group cannot fit. Convert each position to world space with the target arena's ground height. The original cube has its origin at foot level and spawns at `Vector3(point.x, 0.05, point.y)`. On uneven ground, ground-snap each member and reject the group if any position is unsuitable. For nonrectangular maps, adapt the anchor search to check the map's valid spawn positions as it searches.
- Instantiate through the existing enemy factory, set the correct world transform, and call `enemy.begin_emergence(i * SpawnPattern.RISE_STAGGER)` on each member in the same update, after its nodes and collision settings are initialized. Subtract the actual spawn count from credits and the frame budget. Reuse this path for opening enemies if they should emerge too.

## Enemy lifecycle

The example assumes a `CharacterBody3D` with a `Node3D` named `AppearanceRoot` that holds the visible model and optional health bar. Keep the `CollisionShape3D` under the body itself. Merge these members into the existing enemy script. Use the project's pausable process mode, and call `update_emergence(delta)` before movement and contact handling in `_physics_process`. Return from that physics tick while the call returns `true`. Connect direct targeting and force effects to the same `emerging` flag.

```gdscript
const SpawnPattern = preload("res://scripts/enemy_spawn_pattern.gd")

@onready var appearance_root: Node3D = $AppearanceRoot
@onready var health_bar: Node3D = get_node_or_null("AppearanceRoot/HealthBar") as Node3D

var emerging := false
var emergence_age := 0.0
var rest_y := 0.0
var saved_layer := 0
var saved_mask := 0
var saved_health_bar_visibility := false

func begin_emergence(delay: float) -> void:
	if emerging:
		return
	emerging = true
	emergence_age = -maxf(delay, 0.0)
	rest_y = appearance_root.position.y
	appearance_root.position.y = rest_y + SpawnPattern.emergence_offset(emergence_age)
	saved_layer = collision_layer
	saved_mask = collision_mask
	collision_layer = 0
	collision_mask = 0
	velocity = Vector3.ZERO
	if is_instance_valid(health_bar):
		saved_health_bar_visibility = health_bar.visible
		health_bar.hide()

func update_emergence(delta: float) -> bool:
	if not emerging:
		return false
	emergence_age += delta
	appearance_root.position.y = rest_y + SpawnPattern.emergence_offset(emergence_age)
	if emergence_age >= SpawnPattern.RISE_DURATION:
		emerging = false
		collision_layer = saved_layer
		collision_mask = saved_mask
		if is_instance_valid(health_bar):
			health_bar.visible = saved_health_bar_visibility
	return true
```

For a pooled enemy, call the same restoration logic when cancelling an unfinished emergence before the next reuse. Match rise depth to the actual model bounds. Keeping the body stationary and moving only `AppearanceRoot` lets the opaque terrain hide the buried mesh without moving its collider below the map. On maps without opaque ground, use an equivalent mask or clipping plane at the surface.
