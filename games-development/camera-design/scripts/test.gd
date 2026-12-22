extends SceneTree
const Rig=preload("../assets/follow.gd")
var failures=0
func verify(ok:bool):
    if not ok: failures+=1
func _initialize():
    for hz in [30,60,144]:
        var pos=Vector3.ZERO
        for i in range(hz):
            pos=Rig.track(pos,Vector3(16,0,0),1.0/hz,0.25)
        verify(is_equal_approx(pos.x,15))
    verify(Rig.track(Vector3.ZERO,Vector3.ONE,0,0.1,true)==Vector3.ONE)
    verify(Rig.distance(5,6,2,0,1)==2)
    verify(Rig.distance(2,6,8,1,1)==4)
    verify(Rig.distance(2,6,-1,1,1)==0)
    verify(Rig.distance(2,6,4,1,1,true)==4)
    print("Camera failures ",failures)
    quit(int(failures>0))
