extends SceneTree
const Items = preload("../assets/items.gd")
var failures := 0

func check(ok: bool, label: String) -> void:
    if not ok:
        failures += 1
        push_error(label)

func _initialize() -> void:
    var inv := Items.new()
    check(inv.grant("a", 2, 4) == 2 and inv.grant("a", 2) == 0, "cap")
    check(not inv.qualifies({}) and not inv.qualifies({"a":0}), "bad recipe")
    check(not inv.fuse({"a":1,"b":1},"c",1) and inv.count("a")==2, "missing component")
    inv.grant("b",1)
    check(inv.distinct_members(["a","a","b","z"]) == 2, "distinct")
    check(inv.fuse({"a":1,"b":1},"c",1), "fusion")
    check(inv.count("a")==1 and inv.count("b")==0 and inv.count("c")==1, "balances")
    check(not inv.fuse({"a":1},"c",1) and inv.count("a")==1, "output full")
    check(not inv.fuse({"a":1},"a",3), "self fusion")
    check(not inv.remove("a",2) and inv.remove("a"), "removal")
    var chain := Items.Chain.new(2)
    check(chain.claim("frost") and not chain.claim("frost"), "repeat guard")
    check(chain.claim("bolt") and not chain.claim("wind"), "branch budget")
    check(Items.Chain.new().claim("bolt"), "new root")
    print("Item checks failed: ", failures)
    quit(1 if failures else 0)
