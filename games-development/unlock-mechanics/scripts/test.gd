extends SceneTree
const Wallet=preload("../assets/unlock.gd")
var errors=0
func verify(value:bool):
    if not value:
        errors+=1
func _initialize():
    var w=Wallet.new()
    var paths=[{"cost":0,"needs":{"lamps":3}},{"cost":240}]
    w.balance=239
    verify(w.claim("lamp",paths,1)=="insufficient" and w.balance==239)
    verify(w.claim("lamp",paths,0)=="unfinished")
    w.balance=240
    verify(w.claim("lamp",paths,1)=="granted" and w.balance==0)
    verify(w.claim("lamp",paths,1)=="already_owned")
    var q=Wallet.new()
    q.balance=500
    q.progress.lamps=3
    verify(q.claim("lamp",paths,0)=="granted" and q.balance==500)
    verify(q.claim("lamp",paths,1)=="already_owned" and q.balance==500)
    verify(q.claim("hat",[{"cost":-1}],0)=="invalid")
    verify(q.claim("hat",[{"cost":1,"owned":["bell"]}],0)=="locked")
    verify(q.claim("hat",[{"cost":1,"owned":["lamp"]}],0)=="granted" and q.balance==499)
    verify(q.claim("ring",paths,-1)=="invalid")
    print("Unlock failures: ",errors)
    quit(int(errors>0))
