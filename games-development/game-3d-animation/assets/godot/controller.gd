extends Node3D
## Drive this wrapper from gameplay intent. No physics, damage or root displacement here.
var player: AnimationPlayer
var moving := false
var acting := false

func _ready() -> void:
    var players := find_children("*", "AnimationPlayer", true, false)
    if players.is_empty():
        return
    player = players[0]
    player.animation_finished.connect(_finish)
    for clip in ["Idle", "Walk"]:
        if player.has_animation(clip):
            player.get_animation(clip).loop_mode = Animation.LOOP_LINEAR
    _locomotion()

func set_moving(value: bool) -> void:
    moving = value
    if not acting:
        _locomotion()

func _locomotion() -> void:
    var clip := "Walk" if moving else "Idle"
    if player and player.has_animation(clip) and player.current_animation != clip:
        player.play(clip, 0.12)

func play_action(clip: StringName) -> bool:
    if not player or acting or not player.has_animation(clip):
        return false
    if player.get_animation(clip).loop_mode != Animation.LOOP_NONE:
        return false
    acting = true
    player.play(clip, 0.06)
    return true

func cancel_action() -> void:
    if acting:
        acting = false
        player.stop()
        _locomotion()

func _finish(_clip: StringName) -> void:
    if acting:
        acting = false
        _locomotion()
