extends RefCounted
## Per-run inventory. Keep definitions external. Stable non-empty string IDs.
var _counts := {}

func count(id: String) -> int:
    return _counts.get(id, 0)

func grant(id: String, cap: int, amount: int = 1) -> int:
    if id.strip_edges().is_empty() or amount <= 0 or cap <= count(id):
        return 0
    var accepted := mini(amount, cap - count(id))
    _counts[id] = count(id) + accepted
    return accepted

func remove(id: String, amount: int = 1) -> bool:
    if amount <= 0 or count(id) < amount:
        return false
    var left := count(id) - amount
    if left == 0:
        _counts.erase(id)
    else:
        _counts[id] = left
    return true

func qualifies(required: Dictionary) -> bool:
    if required.is_empty():
        return false
    for id in required:
        if typeof(id) != TYPE_STRING or typeof(required[id]) != TYPE_INT:
            return false
        if required[id] < 1 or count(id) < required[id]:
            return false
    return true

func distinct_members(pool: Array) -> int:
    var seen := {}
    for id in pool:
        if typeof(id) == TYPE_STRING and count(id) > 0:
            seen[id] = true
    return seen.size()

## All inputs consumed. Perform slot and exclusion checks before calling.
func fuse(required: Dictionary, result: String, cap: int) -> bool:
    if result.strip_edges().is_empty() or required.has(result) or count(result) >= cap or not qualifies(required):
        return false
    for id in required:
        remove(id, required[id])
    grant(result, cap)
    return true

## Create one guard for each root hit. Pass the same guard to all descendants.
class Chain:
    var _seen := {}
    var _budget: int

    func _init(limit: int = 8) -> void:
        _budget = maxi(0, limit)

    func claim(effect_id: String) -> bool:
        if _budget == 0 or effect_id.strip_edges().is_empty() or _seen.has(effect_id):
            return false
        _seen[effect_id] = true
        _budget -= 1
        return true
