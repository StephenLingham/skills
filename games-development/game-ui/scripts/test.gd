extends SceneTree
const HUD = preload("../assets/ui.gd")
var failures := 0

func check(ok:bool, label:String):
    if not ok:
        failures += 1
        push_error(label)

func _initialize():
    var hud = HUD.new()
    check(hud.top(0).is_empty(), "idle")
    check(hud.submit(0,1,"blocked") and hud.top(0).priority==0,"block priority")
    check(not hud.submit(100,1,"bogus"),"ignore bad event")
    check(hud.submit(1,0,"hit") and hud.top(1).priority < 3,"normal hit")
    check(hud.submit(1,2,"warning") and not hud.submit(1,2,"kill"),"same event")
    for i in range(3,1003):
        hud.submit(1,i,"hit")
    check(hud._queue.size()==8 and hud.top(1).event_id==2,"bounded queue")
    var copy = hud.top(2)
    copy.kind = "blocked"
    check(hud.top(2).kind=="warning" and hud.top(2).priority==3,"priority and independence")
    check(not hud.submit(1,4,"warning"),"late")
    check(hud.submit(48,3,"hurt") and hud.top(48).kind=="warning","active warning")
    check(hud.top(49).kind=="hurt" and hud.top(84).is_empty(),"expiry boundary")
    check(hud.focus_after(["a","b"],"b")=="b","restore")
    check(hud.focus_after(["","a"],"b")=="a","removed")
    check(hud.focus_after([],"a")=="","empty")
    print("HUD failures: ", failures)
    quit(int(failures>0))
