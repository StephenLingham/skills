extends RefCounted
## Per-player route passive. Unit = physics tick. One monotonic ID per resolved
## landmark visit. Call in order. The game validates room entry and authority.
var _goal := 3
var _window := 300
var _seen := {}
var _expires := -1
var _last_tick := -1
var _last_id := -1
var _ready := false

func _init(goal: int = 3, window_ticks: int = 300) -> void:
	_goal = maxi(1, goal)
	_window = maxi(1, window_ticks)

func advance(tick: int) -> bool:
	if tick < 0 or tick < _last_tick:
		return false
	_last_tick = tick
	if not _ready and tick >= _expires:
		_seen.clear()
		_expires = -1
	return true

func visit(tick: int, event_id: int, landmark: StringName) -> bool:
	if event_id <= _last_id or landmark == &"" or not advance(tick):
		return false
	_last_id = event_id
	if _ready or _seen.has(landmark):
		return false
	if _seen.is_empty():
		_expires = tick + _window
	_seen[landmark] = true
	_ready = _seen.size() >= _goal
	return _ready

func spend(tick: int) -> bool:
	if not advance(tick) or not _ready:
		return false
	_ready = false
	_seen.clear()
	_expires = -1
	return true

func state() -> Dictionary:
	return {"count": _seen.size(), "goal": _goal, "ready": _ready,
		"remaining_ticks": 0 if _ready else maxi(0, _expires - _last_tick)}
