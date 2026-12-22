extends RefCounted
## One instance per viewport and run. Key each authoritative event by (tick, event_id).
## Lowest priorities are ephemeral. Present persistent hazards separately.
const PRIORITY = {"hit":0, "pickup":0, "crit":1, "kill":1, "blocked":0, "hurt":2, "warning":3}
const DURATION = [12,24,36,48] # Example lifetimes at 60 ticks/s.
const CAP = 8
var _now := -1
var _seen := {}
var _queue: Array[Dictionary] = []

func _advance(tick:int) -> bool:
    if tick < 0 or tick < _now:
        return false
    if tick > _now:
        _now = tick
        _seen.clear()
        for i in range(_queue.size()-1,-1,-1):
            if _queue[i].expires <= tick:
                _queue.remove_at(i)
    return true

func submit(tick:int, event_id:int, kind:String) -> bool:
    if event_id < 0 or not PRIORITY.has(kind) or not _advance(tick) or _seen.has(event_id):
        return false
    _seen[event_id] = true
    var priority:int = PRIORITY[kind]
    var index := 0
    while index < _queue.size() and _queue[index].priority > priority:
        index += 1
    if index >= CAP:
        return false
    _queue.insert(index, {"event_id":event_id, "kind":kind, "priority":priority, "expires":tick+DURATION[priority]})
    if _queue.size() > CAP:
        _queue.pop_back()
    return true

func top(tick:int) -> Dictionary:
    if not _advance(tick) or _queue.is_empty():
        return {}
    return _queue[0].duplicate()

func focus_after(ids:Array, previous:String) -> String:
    # Caller supplies only eligible IDs in intended traversal order.
    var first := ""
    for id in ids:
        if id is String and not id.strip_edges().is_empty():
            if id == previous:
                return previous
            if first.is_empty():
                first = id
    return first
