extends RefCounted
# Supply trusted rules from a project registry. Each path has cost, needs and owned.
var balance: int = 0
var owned := {}
var progress := {}

func check(id: String, path: Dictionary) -> String:
    if id.strip_edges().is_empty() or not path.has("cost"):
        return "invalid"
    if owned.has(id):
        return "already_owned"
    var cost = path.cost
    var needs = path.get("needs", {})
    var required = path.get("owned", [])
    if typeof(cost) != TYPE_INT or cost < 0 or not needs is Dictionary or not required is Array:
        return "invalid"
    for key in required:
        if not key is String or key.is_empty():
            return "invalid"
        if not owned.has(key):
            return "locked"
    for key in needs:
        if not key is String or key.is_empty() or typeof(needs[key]) != TYPE_INT or needs[key] <= 0:
            return "invalid"
        if progress.get(key,0) < needs[key]:
            return "unfinished"
    if balance < cost:
        return "insufficient"
    return "ready"

func claim(id: String, paths: Array, index: int) -> String:
    if index < 0 or index >= paths.size() or not paths[index] is Dictionary:
        return "invalid"
    var path: Dictionary = paths[index]
    var state := check(id,path)
    if state != "ready":
        return state
    balance -= path.cost
    owned[id] = true
    return "granted"
