extends SceneTree
const VFX = preload("res://vfx/scripts/spell_library.gd")

func _initialize() -> void:
    call_deferred("run_tests")

func run_tests() -> void:
    var parent := Node2D.new()
    root.add_child(parent)
    var names := VFX.names()
    if names.size() != 15:
        push_error("Expected 15 profiles")
        quit(1)
        return
    for name in names:
        var effect := VFX.cast(parent,name,Vector2.ZERO,Vector2(150,20),{"duration":0.4,"lights":false,"particles":false,"seed":3})
        if effect == null:
            push_error("Could not create " + name)
            quit(1)
            return
    await create_timer(0.8).timeout
    await process_frame
    if parent.get_child_count() != 0:
        push_error("Effects did not clean up")
        quit(1)
        return
    print("PASS: 15 profiles instantiated and cleaned up. No visual validation performed.")
    quit(0)
