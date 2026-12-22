extends RefCounted
## Decision-level helper. Feed relative offsets in a common 2D plane.
const PROFILES = ["beginner", "aggressive", "explorer", "defensive", "optimiser", "random"]
var profile: String
var _rng := RandomNumberGenerator.new()

func _init(style: String, seed_value: int) -> void:
    profile = style
    _rng.seed = seed_value

func _offset(o: Dictionary, key: String) -> Vector2:
    var value = o.get(key, Vector2.ZERO)
    return value if value is Vector2 and value.is_finite() else Vector2.ZERO

func decide(observation: Dictionary) -> Dictionary:
    var result := {"move":Vector2.ZERO, "aim":Vector2.ZERO, "fire":false, "dodge":false, "interact":false}
    if not PROFILES.has(profile):
        push_error("Unknown bot profile " + profile)
        return result
    var target := _offset(observation,"threat")
    var elite := _offset(observation,"elite")
    var reward := _offset(observation,"reward")
    var escape := _offset(observation,"escape")
    var danger := bool(observation.get("danger", false))
    var reach := maxf(0.0, float(observation.get("range", 5.0)))
    if escape == Vector2.ZERO:
        escape = -target
    if target == Vector2.ZERO or (profile == "aggressive" and elite != Vector2.ZERO):
        target = elite
    var move := target if target.length() > reach else Vector2.ZERO
    var aim := target.normalized()
    var dodge := danger
    var interact := true
    match profile:
        "random":
            move = Vector2.RIGHT.rotated(_rng.randf_range(-PI,PI))
            aim = Vector2.RIGHT.rotated(_rng.randf_range(-PI,PI))
            interact = _rng.randf() < 0.5
            dodge = _rng.randf() < 0.25
        "beginner":
            dodge = danger and _rng.randf() < 0.65
            if dodge:
                move = escape
            elif target == Vector2.ZERO:
                move = reward
        "aggressive":
            if danger:
                move = escape
            elif target == Vector2.ZERO:
                move = reward
        "explorer":
            if danger:
                move = escape
            elif reward != Vector2.ZERO:
                move = reward
        "defensive":
            if danger or (target != Vector2.ZERO and target.length() < reach):
                move = escape
            elif target == Vector2.ZERO:
                move = reward
        "optimiser":
            if danger:
                move = escape
            elif reward != Vector2.ZERO and (target == Vector2.ZERO or reward.length() < target.length()):
                move = reward
            elif target != Vector2.ZERO and target.length() < reach * 0.5:
                move = escape
    result.move = move.normalized()
    result.aim = aim
    result.fire = aim != Vector2.ZERO and bool(observation.get("can_fire",true))
    result.dodge = dodge and bool(observation.get("can_dodge",false))
    result.interact = interact and bool(observation.get("can_interact",false))
    return result

func choose(offers: Array) -> int:
    var best := -1
    var score := -INF
    if not PROFILES.has(profile):
        return -1
    for i in offers.size():
        var item = offers[i]
        if not item is Dictionary or not item.get("usable",true):
            continue
        var damage := float(item.get("damage",0))
        var survival := float(item.get("survival",0))
        var value := 0.0
        match profile:
            "beginner": return i
            "random": value = _rng.randf()
            "aggressive": value = damage
            "explorer": value = float(item.get("mobility",0))
            "defensive": value = survival
            "optimiser": value = damage + survival + float(item.get("synergy",0))
        if is_finite(value) and value > score:
            best = i
            score = value
    return best
