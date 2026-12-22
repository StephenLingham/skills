extends RefCounted

var rng := RandomNumberGenerator.new()
var credits := 0.0
var income := 4.0
var wallet_cap := 16.0
var live_cap := 24
var body_cap := 18
var burst_cap := 3

func _init(run_seed: int = 1) -> void:
	rng.seed = run_seed

func advance(dt: float, count: int, threat: int, cards: Array, can_place: Callable) -> Array:
	var result := []
	if dt <= 0 or count < 0 or threat < 0 or not can_place.is_valid():
		return result
	credits = clampf(credits + income * dt, 0.0, wallet_cap)
	var blocked := {}
	while count < body_cap and result.size() < burst_cap:
		var candidates := []
		var weights := PackedFloat32Array()
		for card in cards:
			var cost := int(card.cost)
			if blocked.has(card.id) or cost <= 0 or cost > credits or threat + cost > live_cap:
				continue
			if card.weight > 0 and is_finite(card.weight):
				candidates.append(card)
				weights.append(card.weight)
		if candidates.is_empty():
			break
		var choice: Dictionary = candidates[rng.rand_weighted(weights)]
		if not can_place.call(choice):
			blocked[choice.id] = true
			continue
		credits -= int(choice.cost)
		threat += int(choice.cost)
		count += 1
		result.append(choice.id)
	return result
