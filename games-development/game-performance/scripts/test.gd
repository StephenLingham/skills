extends SceneTree
const Grid=preload("../assets/grid.gd")
func _initialize():
    var grid=Grid.new(4)
    var rng=RandomNumberGenerator.new()
    rng.seed=27
    var points=[]
    for i in range(1000):
        var p=Vector2(rng.randf_range(-80,80),rng.randf_range(-80,80))
        points.append(p)
        grid.insert(i,p,p,0.5)
    var misses=0
    var candidates=0
    for j in range(1000):
        var a=points[j]+Vector2(-6,0)
        var b=a+Vector2(12,0)
        var ids=grid.query(a,b,0.25)
        candidates+=ids.size()
        for i in points.size():
            var p:Vector2=points[i]
            var d=p-Vector2(clampf(p.x,a.x,b.x),a.y)
            if d.length_squared()<=0.5625 and not ids.has(i):
                misses+=1
    grid.clear()
    grid.insert(4,Vector2(-8,-8),Vector2(8,8),0)
    if grid.query(Vector2(-4,0),Vector2(4,0),0)!=[4]:
        misses+=1
    print("Candidates ",candidates," / 1000000. Missed checks ",misses)
    quit(int(misses>0))
