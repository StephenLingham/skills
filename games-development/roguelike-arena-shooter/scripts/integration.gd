extends SceneTree
# Headless contract test, no project scenes. Give seven absolute .gd paths after --.
var failures := 0

func check(ok: bool, label: String) -> void:
    if not ok:
        failures += 1
        push_error(label)

func _initialize() -> void:
    var paths = OS.get_cmdline_user_args()
    if paths.size() != 7:
        printerr("Expected arena character loot items weapon director attack paths")
        quit(2)
        return
    var modules = []
    for path in paths:
        var script = load(path)
        if script == null or not script.can_instantiate():
            printerr("Cannot load ",path)
            quit(2)
            return
        modules.append(script)
    for seed_id in range(100):
        trial(modules,seed_id)
    print("Seven-helper trials: 100, failures: ", failures)
    quit(1 if failures else 0)

func trial(m: Array, seed_id: int) -> void:
    var sites = {"ridge":Vector3(20,0,0),"vault":Vector3(0,0,20),"bell":Vector3(-20,0,0)}
    var stops = m[0].choose(sites,Vector3.ZERO,2,8.0,10.0,seed_id)
    if stops.size()!=2:
        check(false,"route")
        return
    var hero = m[1].new(2,300)
    hero.visit(1,1,stops[0])
    check(hero.visit(100,2,stops[1]) and hero.spend(101) and not hero.spend(101),"charge")
    var reward = m[2].new(seed_id+1000)
    var tier = reward.draw([50,28,15,5,1.9,0.1],20.0)
    check(tier>=0 and tier<6,"tier")
    var bag = m[3].new()
    bag.grant("mark",1)
    bag.grant("echo",1)
    check(bag.fuse({"mark":1,"echo":1},"relay",1),"fusion")
    var gun = m[4].new()
    check(gun.configure(6,15,90),"weapon")
    var director = m[5].new(seed_id+2000)
    var boss = m[6].new()
    check(boss.start(sites[stops[1]],60,3,30),"aim")
    var shots = 0
    var contacts = 0
    var adds = 0
    for tick in range(600):
        var shot = gun.step(true,true)
        if not shot.is_empty():
            shots+=1
            var chain = m[3].Chain.new(2)
            check(chain.claim("relay") and not chain.claim("relay"),"chain")
        if boss.advance():
            contacts+=1
            check(boss.claim_hit(1,boss.serial) and not boss.claim_hit(1,boss.serial),"duplicate contact")
        if tick%60==0:
            var cards = [{"id":"guard","cost":2,"weight":1.0}]
            var spawned = director.advance(1.0,adds,adds*2,cards,func(_card): return tick>=120)
            if tick<120:
                check(spawned.is_empty(),"protected window")
            adds+=spawned.size()
    check(shots==24 and contacts==1 and adds>0 and adds*2<=director.live_cap,"trial totals")
