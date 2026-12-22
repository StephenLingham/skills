extends RefCounted
## Deterministic per-weapon volley clock. One step each unpaused physics tick.
## Ammo counts volleys. Emit simultaneous pellets from the same returned event.
var _capacity := 0
var _interval := 0
var _reload := 0
var _burst_size := 0
var _gap := 0
var _next := 0
var _left := 0
var _tick := -1
var _serial := 0
var _reloading := false
var ammo := 0

func configure(capacity: int, interval: int, reload_ticks: int, burst_size: int = 1, gap: int = 1) -> bool:
    # Interval runs from the final volley to the next burst. Reload overlaps it.
    if mini(mini(capacity, interval), mini(reload_ticks, mini(burst_size, gap))) < 1:
        return false
    _capacity = capacity
    _interval = interval
    _reload = reload_ticks
    _burst_size = burst_size
    _gap = gap
    _next = 0
    _tick = -1
    _left = 0
    _serial = 0
    ammo = capacity
    _reloading = false
    return true

func step(trigger: bool, valid_aim: bool) -> Dictionary:
    if _capacity == 0:
        return {}
    _tick += 1
    if _reloading and _tick >= _next:
        ammo = _capacity
        _reloading = false
    if _tick < _next or not valid_aim:
        return {}
    if _left == 0:
        if not trigger:
            return {}
        _left = mini(_burst_size, ammo)
        _serial += 1
    _left -= 1
    ammo -= 1
    _next = _tick + (_gap if _left > 0 else _interval)
    if ammo == 0:
        _reloading = true
        _next = _tick + maxi(_reload, _interval)
    return {"tick": _tick, "burst": _serial, "last": _left == 0, "ammo": ammo}

func cancel_burst() -> void:
    if _left > 0:
        _left = 0
        _next = maxi(_next, _tick + _interval)
