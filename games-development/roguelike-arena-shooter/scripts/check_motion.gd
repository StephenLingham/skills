extends SceneTree
func _initialize():
    var paths=OS.get_cmdline_user_args()
    if paths.size()!=3:
        quit(2)
        return
    var m=[]
    for path in paths:
        if not FileAccess.file_exists(path):
            quit(2)
            return
        m.append(load(path))
    var grid=m[2].new(3.0)
    var p=Vector2.ZERO
    var v=Vector2.ZERO
    var cam=Vector3.ZERO
    var arm=6.0
    var errors=0
    for i in range(600):
        var dt=1.0/60
        var prev=p
        v=m[0].planar(v,Vector2.RIGHT if i%120<60 else Vector2.LEFT,8,40,32,dt)
        p+=v*dt
        if i==300:
            p=Vector2(90,70)
            prev=p
        var target=Vector3(p.x,0,p.y)
        cam=m[1].track(cam,target,dt,0.08,i==300)
        var clearance=1.5 if i%90<25 else 6.0
        arm=m[1].distance(arm,6,clearance,dt,0.12,i==300)
        grid.clear()
        grid.insert(1,prev,p,0.5)
        var candidates=grid.query(p-Vector2(0,4),p+Vector2(0,4),0.1)
        if candidates!=[1] or arm>clearance or not cam.is_finite() or (i==300 and cam!=target):
            errors+=1
    print("600 motion steps, failures ",errors)
    quit(int(errors>0))
