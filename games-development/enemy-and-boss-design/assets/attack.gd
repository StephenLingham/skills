extends RefCounted
## One instance per attacker. Call advance once per physics tick, never per render frame.
enum Phase { READY, WARNING, ACTIVE, RECOVERY }
var phase := Phase.READY
var remaining := 0
var serial := 0
var aim := Vector3.ZERO
var _active_ticks := 0
var _recovery_ticks := 0
var _hits := {}

func start(target: Vector3, warning: int, active: int, recovery: int) -> bool:
    if phase != Phase.READY or warning < 1 or active < 1 or recovery < 1 or not target.is_finite():
        return false
    serial += 1
    aim = target
    phase = Phase.WARNING
    remaining = warning
    _active_ticks = active
    _recovery_ticks = recovery
    _hits.clear()
    return true

func advance() -> bool:
    # Returns true only on the first active tick. Resolve contacts after advancing.
    if phase == Phase.READY:
        return false
    remaining -= 1
    if remaining > 0:
        return false
    match phase:
        Phase.WARNING:
            phase = Phase.ACTIVE
            remaining = _active_ticks
            return true
        Phase.ACTIVE:
            phase = Phase.RECOVERY
            remaining = _recovery_ticks
        Phase.RECOVERY:
            phase = Phase.READY
    return false

func claim_hit(target_id: int, cast_id: int) -> bool:
    if phase != Phase.ACTIVE or cast_id != serial or _hits.has(target_id):
        return false
    _hits[target_id] = true
    return true

func cancel() -> void:
    phase = Phase.READY
    remaining = 0
    _hits.clear()
