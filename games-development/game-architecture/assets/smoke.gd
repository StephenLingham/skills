# Run as a stand-alone SceneTree with Godot 4. No project files or saves needed.
extends SceneTree

class Definition extends Resource:
	var max_hp: int = 20

class Run extends RefCounted:
	signal hp_changed(current: int)
	var hp: int
	var last_command: int = -1

	func _init(definition: Definition) -> void:
		hp = definition.max_hp

	# One ordered internal command stream per run. Damage is already resolved.
	func apply_loss(sequence: int, amount: int) -> bool:
		if sequence <= last_command or amount <= 0 or hp <= 0:
			return false
		last_command = sequence
		hp = maxi(0, hp - amount)
		hp_changed.emit(hp)
		return true

class Readout extends RefCounted:
	var shown: int
	var updates: int = 0

	func refresh(value: int) -> void:
		shown = value
		updates += 1

var active: Run
var view := Readout.new()
var errors: Array[String] = []

func bind_run(next: Run) -> void:
	if active != null:
		active.hp_changed.disconnect(view.refresh)
	active = next
	active.hp_changed.connect(view.refresh)
	view.refresh(active.hp)

func check(ok: bool, reason: String) -> void:
	if not ok:
		errors.append(reason)
		push_error(reason)

func _initialize() -> void:
	var definition := Definition.new()
	var old := Run.new(definition)
	var other := Run.new(definition)
	bind_run(old)
	check(old.apply_loss(0, 3), "first command rejected")
	check(view.shown == 17 and view.updates == 2, "presentation failed")
	check(not old.apply_loss(0, 3) and old.hp == 17 and view.updates == 2, "duplicate applied")
	check(other.hp == 20 and definition.max_hp == 20, "state leaked")
	bind_run(other)
	check(old.apply_loss(1, 4), "old producer fixture did not fire")
	check(view.shown == 20 and view.updates == 3, "stale subscription")
	check(other.apply_loss(0, 5) and view.shown == 15 and view.updates == 4, "bad reset")
	if errors.is_empty():
		print("Architecture fixture passed")
	quit(0 if errors.is_empty() else 1)
