extends RefCounted
## Assign a group of interchangeable POIs to prevalidated, stable-ID sockets.
## A short result is a placement failure for mandatory quotas.
static func choose(sockets: Dictionary, origin: Vector3, requested: int, clearance: float, spacing: float, run_seed: int) -> Array[String]:
	var selected: Array[String] = []
	if requested <= 0 or not origin.is_finite() or not is_finite(clearance) or not is_finite(spacing) or clearance < 0 or spacing < 0:
		return selected
	var pool: Array[String] = []
	for id in sockets:
		if typeof(id) != TYPE_STRING or id == "" or typeof(sockets[id]) != TYPE_VECTOR3:
			continue
		var point: Vector3 = sockets[id]
		if point.is_finite() and origin.distance_to(point) >= clearance:
			pool.append(id)
	pool.sort()
	var rng := RandomNumberGenerator.new()
	rng.seed = run_seed
	while not pool.is_empty() and selected.size() < requested:
		var index := rng.randi_range(0, pool.size() - 1)
		var id := pool[index]
		pool.remove_at(index)
		var point: Vector3 = sockets[id]
		var valid := true
		for used in selected:
			if point == sockets[used] or point.distance_to(sockets[used]) < spacing:
				valid = false
				break
		if valid:
			selected.append(id)
	return selected
