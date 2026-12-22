extends SceneTree
const Arena = preload("../assets/arena.gd")
var failed := 0

func check(ok: bool, label: String) -> void:
	if not ok:
		failed += 1
		printerr(label)

func _init() -> void:
	var a := Vector3(3, 0, 0)
	var b := Vector3(4, 0, 0)
	var c := Vector3(-3, 0, 0)
	var sites := {"a":a,"b":b,"c":c,"near":Vector3.ZERO,"bad":Vector3.INF,"wrong":0}
	for i in range(100):
		var picked := Arena.choose(sites, Vector3.ZERO, 5, 3, 6, i)
		check(picked.size() == 2 and picked.has("c") and (picked.has("a") or picked.has("b")), "spacing/clearance")
		check(picked == Arena.choose({"c":c,"b":b,"a":a},Vector3.ZERO,5,3,6,i), "seed replay")
	check(Arena.choose(sites,Vector3.ZERO,1,3,6,0).size() == 1, "quota")
	check(Arena.choose({"x":a,"y":a},Vector3.ZERO,2,0,0,0).size() == 1, "duplicate")
	check(Arena.choose(sites,Vector3.ZERO,3,NAN,0,0).is_empty(), "invalid")
	check(Arena.choose({},Vector3.ZERO,3,0,0,0).is_empty(), "empty")
	print("Arena checks failed: ", failed)
	quit(1 if failed else 0)
