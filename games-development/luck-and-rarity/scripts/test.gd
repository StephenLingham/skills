extends SceneTree
const Loot = preload("../assets/loot.gd")
var failures := 0

func check(value: bool, label: String) -> void:
	if not value:
		push_error(label)
		failures += 1

func _initialize() -> void:
	var a := Loot.new(13)
	var b := Loot.new(13)
	var weights := [50, 28, 15, 5, 1.9, 0.1]
	check(absf(Loot.odds(weights, 20)[4] - 0.0333804) < 0.000001, "odds")
	check(Loot.odds(weights, -100) == Loot.odds(weights, -50), "negative clamp")
	check(Loot.odds(weights, 250) == Loot.odds(weights, 100), "positive clamp")
	check(Loot.odds([1, -1], 0).is_empty(), "invalid weights")
	for i in 1000:
		check(a.draw(weights, 20) == b.draw(weights, 20), "seed replay")
	a.misses = 9
	check(a.draw([1,0,0], 0) == -1 and a.misses == 9, "masked pity")
	check(a.draw([1,0,0], 0, 2, 10, false) == 0 and a.misses == 9, "reroll")
	check(a.draw([1,0,1], 0) == 2 and a.misses == 0, "pity reset")
	print("Loot test failures: ", failures)
	quit(1 if failures else 0)
