extends SceneTree
const Clock = preload("../assets/weapon.gd")
var failures := 0
func check(ok: bool, reason: String) -> void:
    if not ok:
        failures += 1
        push_error(reason)

func _init() -> void:
    var w := Clock.new()
    check(w.step(true, true).is_empty(), "unconfigured")
    check(not w.configure(3,0,2), "zero interval")
    check(w.configure(5,4,6,3,2), "valid config")
    var ticks := []
    var bursts := []
    for t in 17:
        var event := w.step(true,true)
        if not event.is_empty():
            ticks.append(event.tick)
            bursts.append(event.burst)
            check(event.ammo >= 0, "negative ammo")
    check(ticks == [0,2,4,8,10,16], "partial burst and reload")
    check(bursts == [1,1,1,2,2,3], "serial")
    w.configure(4,3,1,2)
    check(w.step(true,true).ammo == 3, "first volley")
    check(w.step(false,false).is_empty() and w.ammo == 3, "lost aim")
    check(w.step(false,true).last, "committed burst resumes")
    w.configure(4,3,1,2)
    w.step(true,true)
    w.cancel_burst()
    check(w.step(true,true).is_empty() and w.step(true,true).is_empty(), "cancel respects recovery")
    check(w.step(true,true).burst == 2, "restart")
    w.configure(1,4,2)
    var count := 0
    for t in 600:
        if not w.step(true,true).is_empty():
            count += 1
    check(count == 150, "reload cannot bypass interval")
    print("Weapon clock failures: ", failures)
    quit(int(failures > 0))
