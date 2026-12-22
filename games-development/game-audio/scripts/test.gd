extends SceneTree
const Budget=preload("../assets/audio.gd")
var failures := 0
func check(ok:bool,label:String):
    if not ok:
        failures+=1
        push_error(label)
func _initialize():
    var b=Budget.new(3,1)
    var a=b.request(0,"hit",0,100,20,1)
    check(a.accepted and a.voice==0,"first")
    check(b.request(19,"hit",0,100,20,1).reason=="cooldown","rate")
    check(b.request(20,"hit",0,100,20,1).reason=="group_cap","cap")
    check(b.request(20,"step",0,100).voice==1,"second")
    check(b.request(21,"dust",0,100).reason=="reserve","reserve")
    var c=b.request(21,"rare",2,100)
    check(c.stolen=="hit" and c.voice==0,"oldest tie")
    check(not b.release(0,a.serial),"stale release")
    check(b.request(21,"boss",3,100).voice==2,"urgent")
    check(b.request(22,"danger",3,100).stolen=="step","lowest first")
    check(b.request(23,"pain",3,100).stolen=="rare","critical steals")
    check(b.request(24,"hazard",3,100).reason=="capacity","saturation")
    check(b.request(23,"bad",1,1).reason=="invalid","clock rewind")
    check(b.request(121,"new",1,1).accepted,"expiry")
    check(not Budget.new(0,0).request(0,"zero",3,1).accepted,"zero")
    var d=Budget.new(4,1)
    var admits=0
    for i in range(1000):
        if d.request(0,"swarm",1,100).accepted:
            admits+=1
    check(admits==3 and d.request(0,"warning",3,100).accepted,"burst")
    var e=Budget.new(1,0)
    var v=e.request(0,"a",1,30,20)
    check(e.release(v.voice,v.serial) and not e.release(v.voice,v.serial),"release once")
    check(e.request(20,"a",1,1).accepted,"cooldown boundary")
    print("Audio budget failures: ",failures)
    quit(int(failures>0))
