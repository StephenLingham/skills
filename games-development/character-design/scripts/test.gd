extends SceneTree
const Route = preload("../assets/character.gd")
var failures := 0

func check(value: bool, label: String) -> void:
	if not value:
		failures += 1
		push_error(label)

func _init() -> void:
	var a = Route.new(2, 5)
	var b = Route.new(1, 1)
	check(not a.visit(0, 0, &"gate"), "starts uncharged")
	check(not a.visit(1, 1, &"gate"), "duplicate zone")
	check(not a.visit(2, 1, &"pool"), "duplicate event")
	check(not a.visit(0, 2, &"pool"), "stale tick")
	check(a.state().remaining_ticks == 4, "unchanged clock")
	check(not a.visit(5, 3, &"pool"), "expiry is exclusive")
	check(a.visit(9, 4, &"gate"), "last valid tick")
	check(not a.visit(9, 5, &"road"), "cannot overfill")
	check(not b.spend(99), "independent state")
	check(a.spend(99) and not a.spend(99), "banked charge consumed once")
	check(not a.visit(99, 5, &"road") and a.state().count == 0, "no replay")
	check(b.visit(100, 0, &"gate") and b.spend(100), "one-zone goal")
	print("Character checks failed: ", failures)
	quit(1 if failures else 0)
