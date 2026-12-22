extends SceneTree
const Feedback = preload("../assets/feedback.gd")
var failures := 0

func check(ok: bool, label: String) -> void:
    if not ok:
        failures += 1
        push_error(label)

func _initialize() -> void:
    var f := Feedback.new()
    check(f.submit(-1,0,"hit").is_empty(), "negative time")
    check(f.submit(5,-1,"hit").is_empty(), "negative key")
    check(f.submit(5,0,"misspelt").is_empty(), "bad kind")
    check(f.submit(0,0,"crit").shake > 0.0, "onset")
    check(f.submit(0,0,"crit").is_empty(), "duplicate")
    check(f.submit(1,0,"kill").flash == 0.0, "quiet period")
    check(f.submit(0,1,"hit").is_empty(), "late")
    var bursts := 0
    for id in range(1000):
        var packet := f.submit(24,id,"hit")
        if packet.burst:
            bursts += 1
    check(bursts==4, "burst cap")
    var warning := f.submit(24,1000,"warning")
    check(warning.priority==3 and not warning.burst and warning.cue=="warning", "warning survives")
    check(f.submit(24,1001,"hurt").priority==2, "hurt survives")
    f.reduced_motion=true
    var reduced := f.submit(25,1,"hurt")
    check(reduced.flash>0.0 and reduced.shake==0.0, "motion")
    f.reduced_flash=true
    f.reset()
    var quiet := f.submit(0,0,"crit")
    check(quiet.shake==0.0 and quiet.flash==0.0 and quiet.cue=="crit", "reset keeps preferences")
    f.burst_cap=0
    check(not f.submit(1,0,"blocked").burst, "zero cap")
    print("Combat feedback failures: ", failures)
    quit(int(failures>0))
