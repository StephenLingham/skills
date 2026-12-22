extends SceneTree
const Bot = preload("../assets/bot.gd")
# A synthetic pursuit on an open plane. One decision per 0.2 seconds.
func _initialize() -> void:
    var args = OS.get_cmdline_user_args()
    var count = int(args[0]) if args.size() else 4
    var speed = float(args[1]) if args.size()>1 else 3.0
    if count<1 or not is_finite(speed) or speed<=0:
        quit(2)
        return
    for n in range(1,count+1):
        for style in Bot.PROFILES:
            print("ARENA ",JSON.stringify(trial(n,style,speed)))
    quit()

func trial(n:int, style:String, speed:float) -> Dictionary:
    var rng = RandomNumberGenerator.new()
    rng.seed=n
    var bot = Bot.new(style,n+1000)
    var player=Vector2.ZERO
    var foe=Vector2.RIGHT.rotated(rng.randf_range(-PI,PI))*rng.randf_range(6,12)
    var shrine=Vector2(3,2)
    var collected=false
    var hp=3
    var enemy_hp=18
    var ticks=0
    var next_dodge=0
    var next_hit=0
    for i in range(100):
        ticks+=1
        var delta_pos=foe-player
        var intent=bot.decide({"threat":delta_pos,"reward":Vector2.ZERO if collected else shrine-player,
            "escape":-delta_pos,"danger":delta_pos.length()<2.0,"range":5.0,"can_dodge":i>=next_dodge,
            "can_interact":not collected and player.distance_to(shrine)<1})
        if intent.interact:
            collected=true
        if intent.fire and delta_pos.length()<=5 and intent.aim.dot(delta_pos.normalized())>0.9:
            enemy_hp-=2 if collected else 1
        if enemy_hp<=0:
            break
        player+=intent.move*(2.2 if intent.dodge else 0.65)
        if intent.dodge:
            next_dodge=i+10
        foe=foe.move_toward(player,speed*0.2)
        if foe.distance_to(player)<0.8 and i>=next_hit:
            hp-=1
            next_hit=i+5
        if hp<=0:
            break
    return {"seed":n,"bot":style,"build":"starter","difficulty":"normal","win":enemy_hp<=0,
        "seconds":ticks*0.2,"hp":hp,"shrine":int(collected),"speed":speed,"fixture":true,
        "cause":"clear" if enemy_hp<=0 else ("contact" if hp<=0 else "deadline")}
