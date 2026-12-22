extends SceneTree
func _initialize():
    var args=OS.get_cmdline_user_args()
    if args.size()!=2:
        quit(2)
        return
    if not FileAccess.file_exists(args[0]) or not FileAccess.file_exists(args[1]):
        quit(2)
        return
    var egg=load(args[0]).new(["tap","ring"])
    var paths=[{"cost":0,"needs":{"bell":1}},{"cost":50}]
    var free=load(args[1]).new()
    var paid=load(args[1]).new()
    free.balance=50
    paid.balance=50
    var ok=free.claim("hat",paths,0)=="unfinished" and paid.claim("hat",paths,1)=="granted"
    if not egg.feed(0,"tap") and egg.feed(1,"ring"):
        for profile in [free,paid]:
            profile.progress.bell=1
    ok=ok and free.claim("hat",paths,0)=="granted" and free.balance==50
    ok=ok and paid.claim("hat",paths,0)=="already_owned" and paid.balance==0
    ok=ok and not egg.feed(2,"ring")
    print("Secret and unlock integration passed: ",ok)
    quit(0 if ok else 1)
