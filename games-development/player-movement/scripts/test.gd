extends SceneTree
const Motor=preload("../assets/motor.gd")
var errors=0
func check(ok:bool):
    if not ok: errors+=1
func _initialize():
    var m=Motor.new()
    for rate in [30,60,120]:
        var v=Vector2.ZERO
        for i in range(rate):
            v=Motor.planar(v,Vector2.ONE,8,40,32,1.0/rate)
        check(is_equal_approx(v.length(),8))
        for i in range(rate):
            v=Motor.planar(v,Vector2.ZERO,8,40,32,1.0/rate)
        check(v.is_zero_approx())
    check(Motor.planar(Vector2.ZERO,Vector2(0.5,0),8,40,32,1)==Vector2(4,0))
    for gap in [5,6]:
        m.reset()
        m.jump(true,false)
        for i in range(gap-1): m.jump(false,false)
        check(m.jump(false,true)==(gap==5))
        m.reset()
        m.jump(false,true)
        for i in range(gap-1): m.jump(false,false)
        check(m.jump(true,false)==(gap==5))
        check(not m.jump(false,false))
    print("Motor failures ",errors)
    quit(int(errors>0))
