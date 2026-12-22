extends SceneTree
const Egg=preload("../assets/egg.gd")
var errors=0
func verify(ok:bool):
    if not ok:
        errors+=1
func _initialize():
    var e=Egg.new(["a","a","b"])
    verify(not e.feed(0,"a") and not e.feed(0,"a") and e.progress()==1)
    verify(not e.feed(1,"x") and e.progress()==0)
    e.feed(2,"a")
    e.interrupt()
    verify(e.progress()==0 and not e.feed(2,"a"))
    for i in range(3,6):
        verify(not e.feed(i,"a"))
    verify(e.progress()==2 and e.feed(6,"b"))
    verify(not e.feed(7,"b") and e.discovered)
    verify(not Egg.new(["a"],true).feed(1,"a"))
    verify(not Egg.new([]).feed(1,"a"))
    verify(Egg.new(["a"]).feed(1,"a"))
    print("Secret failures: ",errors)
    quit(int(errors>0))
