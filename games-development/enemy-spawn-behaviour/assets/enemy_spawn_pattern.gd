extends RefCounted

const CLUMP_MIN_SIZE := 3
const CLUMP_MAX_SIZE := 6
const CLUMP_RADIUS := 2.6
const MIN_DISTANCE := 18.0
const MAX_DISTANCE := 28.0
const FORWARD_CHANCE := 0.8
const FORWARD_HALF_ANGLE := PI / 3.0
const MOVEMENT_THRESHOLD := 0.5
const SEARCH_ATTEMPTS := 32
const RISE_DURATION := 0.8
const RISE_DEPTH := 1.5
const RISE_STAGGER := 0.07

static func available_count(credits: float, open_slots: int, frame_budget: int) -> int:
	var capacity := mini(open_slots, frame_budget)
	if capacity <= 0:
		return 0
	var count := mini(floori(credits), capacity)
	return count if count >= mini(CLUMP_MIN_SIZE, capacity) else 0

static func clump_sizes(count: int) -> PackedInt32Array:
	var sizes := PackedInt32Array()
	if count <= 0:
		return sizes
	var groups := ceili(float(count) / CLUMP_MAX_SIZE)
	@warning_ignore("integer_division")
	var base_size := count / groups
	var remainder := count % groups
	for i in groups:
		sizes.append(base_size + (1 if i < remainder else 0))
	return sizes

# Work in the ground plane. Bounds are the allowed enemy centres, with body
# clearance from the walls already applied. An empty array means defer this clump.
static func plan_clump(
	count: int,
	player_position: Vector2,
	player_velocity: Vector2,
	spawn_bounds: Rect2,
	rng: RandomNumberGenerator
) -> PackedVector2Array:
	var positions := PackedVector2Array()
	if count < 1 or count > CLUMP_MAX_SIZE:
		return positions
	var radius := CLUMP_RADIUS if count > 1 else 0.0
	var anchor_bounds := spawn_bounds.grow(-radius)
	var min_radius := MIN_DISTANCE + radius
	var max_radius := MAX_DISTANCE - radius
	if anchor_bounds.size.x <= 0.0 or anchor_bounds.size.y <= 0.0 or min_radius > max_radius:
		return positions
	var anchor := _find_anchor(player_position, player_velocity, anchor_bounds, min_radius, max_radius, rng)
	if not anchor.is_finite():
		return positions
	var rotation := rng.randf_range(0.0, TAU)
	for i in count:
		var angle := rotation + TAU * float(i) / float(count)
		positions.append(anchor + Vector2.from_angle(angle) * radius)
	return positions

static func _find_anchor(
	player_position: Vector2,
	player_velocity: Vector2,
	anchor_bounds: Rect2,
	min_radius: float,
	max_radius: float,
	rng: RandomNumberGenerator
) -> Vector2:
	var try_forward := player_velocity.length() >= MOVEMENT_THRESHOLD and rng.randf() < FORWARD_CHANCE
	var heading := player_velocity.angle()
	for attempt in SEARCH_ATTEMPTS * 2:
		var angle: float
		if try_forward and attempt < SEARCH_ATTEMPTS:
			angle = heading + rng.randf_range(-FORWARD_HALF_ANGLE, FORWARD_HALF_ANGLE)
		else:
			angle = rng.randf_range(0.0, TAU)
		var distance := sqrt(rng.randf_range(min_radius * min_radius, max_radius * max_radius))
		var candidate := player_position + Vector2.from_angle(angle) * distance
		if anchor_bounds.has_point(candidate):
			return candidate
	var inward := player_position.direction_to(anchor_bounds.get_center())
	if inward.is_zero_approx():
		inward = Vector2.RIGHT
	var fallback := player_position + inward * min_radius
	return fallback if anchor_bounds.has_point(fallback) else Vector2.INF

# elapsed includes any negative starting time used to delay this member.
static func emergence_offset(elapsed: float, depth: float = RISE_DEPTH, duration: float = RISE_DURATION) -> float:
	var t := clampf(elapsed / duration, 0.0, 1.0)
	var eased := t * t * (3.0 - 2.0 * t)
	return lerpf(-depth, 0.0, eased)
