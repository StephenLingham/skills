extends RefCounted
## Cosmetic event admission only. One instance per local view. Ticks are nonnegative.
const PRIORITY = {"hit":0, "blocked":0, "crit":1, "kill":1, "hurt":2, "warning":3}
const SHAKE = {"hit":0.0, "blocked":0.0, "crit":0.12, "kill":0.09, "hurt":0.16, "warning":0.0}
var reduced_motion := false
var reduced_flash := false
var burst_cap := 4
var accent_interval_ticks := 24
var _tick := -1
var _next_accent := 0
var _seen := {}
var _count := 0

func reset() -> void:
    _tick = -1
    _next_accent = 0
    _seen.clear()
    _count = 0

func submit(tick: int, event_id: int, kind: String) -> Dictionary:
    if tick < 0 or tick < _tick or event_id < 0 or not PRIORITY.has(kind):
        return {}
    if tick > _tick:
        _tick = tick
        _count = 0
        _seen.clear()
    if _seen.has(event_id):
        return {}
    _seen[event_id] = true
    var burst := kind != "warning" and _count < maxi(0, burst_cap)
    if burst:
        _count += 1
    var accent: bool = burst and tick >= _next_accent and SHAKE[kind] > 0.0
    if accent:
        _next_accent = tick + maxi(1, accent_interval_ticks)
    return {
        "kind":kind, "priority":PRIORITY[kind], "cue":kind, "burst":burst,
        "shake":SHAKE[kind] if accent and not reduced_motion else 0.0,
        "flash":0.12 if accent and not reduced_flash else 0.0
    }
