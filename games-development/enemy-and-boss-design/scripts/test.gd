extends SceneTree
const Attack = preload("../assets/attack.gd")
var failed := 0

func verify(value: bool, label: String):
    if not value:
        failed += 1
        push_error(label)

func _init():
    var a = Attack.new()
    verify(not a.start(Vector3.ZERO, 0, 1, 1), "invalid timing")
    verify(a.start(Vector3.ONE, 2, 2, 1), "valid start")
    var cast: int = a.serial
    verify(not a.start(Vector3.ZERO, 1, 1, 1) and a.aim == Vector3.ONE, "locked aim")
    verify(not a.advance() and not a.claim_hit(1, cast), "warning")
    verify(a.advance() and a.claim_hit(1, cast), "activation")
    verify(not a.advance() and not a.claim_hit(1, cast) and a.claim_hit(2, cast), "one hit per target")
    verify(not a.advance() and a.phase == Attack.Phase.RECOVERY and not a.claim_hit(3, cast), "recovery")
    a.advance()
    verify(a.start(Vector3.ZERO, 1, 1, 1), "reuse")
    verify(a.advance() and not a.claim_hit(1, cast) and a.claim_hit(1, a.serial), "stale contact")
    a.cancel()
    verify(not a.advance() and not a.claim_hit(2, a.serial), "cancel active")
    a.start(Vector3.ONE, 1, 1, 1)
    a.cancel()
    verify(not a.advance() and a.phase == Attack.Phase.READY, "cancel warning")
    print("Attack checks failed: ", failed)
    quit(1 if failed else 0)
