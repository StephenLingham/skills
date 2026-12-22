extends RefCounted
# Source-specific, zero-based tier. Keep one instance per player and pity pool.
var rng := RandomNumberGenerator.new()
var misses := 0

func _init(seed_value: int = 1) -> void:
	rng.seed = seed_value

static func odds(weights: Array, luck: float, floor_index: int = 0) -> Array[float]:
	if not is_finite(luck) or floor_index < 0:
		return []
	var factor := 1.0 + clampf(luck, -50.0, 100.0) / 100.0
	var result: Array[float] = []
	var total := 0.0
	for i in weights.size():
		if typeof(weights[i]) not in [TYPE_INT, TYPE_FLOAT]:
			return []
		var w := float(weights[i])
		if w < 0.0 or not is_finite(w):
			return []
		var value := w * pow(factor, i) if i >= floor_index else 0.0
		total += value
		result.append(value)
	if total <= 0.0 or not is_finite(total):
		return []
	for i in result.size():
		result[i] /= total
	return result

func draw(weights: Array, luck: float, minimum: int = 2, guarantee: int = 10, counted: bool = true) -> int:
	if minimum < 0 or minimum >= weights.size() or guarantee < 0:
		return -1
	var forced := counted and guarantee > 0 and misses >= guarantee - 1
	var probs := odds(weights, luck, minimum if forced else 0)
	if probs.is_empty():
		return -1
	var roll := float(rng.randi()) / 4294967296.0
	var last := -1
	for i in probs.size():
		if probs[i] <= 0.0:
			continue
		last = i
		roll -= probs[i]
		if roll < 0.0:
			break
	if counted and guarantee > 0:
		misses = 0 if last >= minimum else misses + 1
	return last
