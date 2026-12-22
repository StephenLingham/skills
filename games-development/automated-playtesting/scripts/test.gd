extends SceneTree
const Bot = preload("../assets/bot.gd")
var failures := 0

func check(ok: bool, message: String) -> void:
    if not ok:
        failures += 1
        push_error(message)

func _initialize() -> void:
    var obs = {"threat":Vector2(2,0),"elite":Vector2(-6,0),"reward":Vector2(0,-4),"escape":Vector2.DOWN,"range":5.0}
    var draft = [{"usable":false,"damage":9},{"survival":1},{"damage":1},{"mobility":1},{"damage":0.6,"synergy":1}]
    var picks = {"beginner":1,"defensive":1,"aggressive":2,"explorer":3,"optimiser":4}
    for style in Bot.PROFILES:
        var a = Bot.new(style,782)
        var b = Bot.new(style,782)
        check(a.choose([])==-1 and a.choose([draft[0]])==-1,"empty pool")
        for tick in range(100):
            obs.danger = tick % 2 == 1
            var x = a.decide(obs)
            check(x == b.decide(obs),"decision replay")
            check(not x.dodge and not x.interact,"action gates")
            check(x.aim.is_finite() and x.move.length()<=1.00001,"finite sticks")
            var choice = a.choose(draft)
            check(choice==b.choose(draft) and choice>0 and choice<5,"legal draft replay")
            if picks.has(style):
                check(choice==picks[style],"profile draft "+style)
            if not obs.danger:
                if style=="explorer": check(x.move==Vector2.UP,"route")
                if style=="aggressive": check(x.aim==Vector2.LEFT,"elite")
                if style=="defensive": check(x.move==Vector2.DOWN,"retreat")
    var safe = Bot.new("defensive",5)
    var result = safe.decide({"danger":true,"can_dodge":true,"can_interact":true,"threat":Vector2.INF})
    check(result.dodge and result.interact and not result.fire,"actions")
    print("Bot policy failures: ",failures)
    quit(1 if failures else 0)
