extends SceneTree
# Supply trusted absolute paths to feedback.gd, audio.gd, ui.gd.
var failures := 0

func verify(ok: bool, label: String):
    if not ok:
        failures += 1
        if failures<=10:
            push_error(label)

func _initialize():
    var args=OS.get_cmdline_user_args()
    if args.size()!=3:
        quit(2)
        return
    var modules=[]
    for path in args:
        if not FileAccess.file_exists(path):
            quit(2)
            return
        var m=load(path)
        if m==null or not m.can_instantiate():
            quit(2)
            return
        modules.append(m)
    for reduced in [false,true]:
        for mute in [false,true]:
            for position in [0,500,1000]:
                trial(modules,reduced,mute,position)
    print("12 synthetic presentation trials. Failed checks: ",failures)
    quit(int(failures>0))

func trial(m:Array,reduced:bool,mute:bool,position:int):
    var fx=m[0].new()
    fx.reduced_motion=reduced
    fx.reduced_flash=reduced
    var mix=m[1].new(4,1)
    var hud=m[2].new()
    for kind in ["hit","crit","kill","blocked","hurt","warning"]:
        verify(fx.PRIORITY[kind]==hud.PRIORITY[kind],"mismatched "+kind)
    var bursts=0
    var voices={}
    var warnings=0
    var accents=0
    for i in range(1001):
        var kind="warning" if i==position else ("crit" if i%4==0 else "hit")
        var cue=fx.submit(60,i,kind)
        if cue.is_empty():
            verify(false,"missing cue")
            continue
        if cue.burst:
            bursts+=1
        if cue.shake>0 or cue.flash>0:
            accents+=1
        hud.submit(60,i,kind)
        if not mute:
            var allocation=mix.request(1000,cue.cue,cue.priority,200)
            if allocation.accepted:
                if kind=="warning":
                    warnings+=1
                verify(voices.get(allocation.voice,"")==allocation.stolen,"slot mismatch")
                voices[allocation.voice]=kind
    verify(fx.submit(60,position,"warning").is_empty(),"repeat")
    verify(hud.top(60).get("event_id",-1)==position,"warning obscured")
    verify(hud.top(120).is_empty(),"stale indicator")
    verify(bursts==4 and accents==(0 if reduced else 1),"effect cap")
    verify(voices.size()==(0 if mute else 4) and warnings==(0 if mute else 1) and (mute or voices.values().has("warning")),"voice budget")
    verify(hud.focus_after(["slotB","slotC"],"slotC")=="slotC","lost menu focus")
