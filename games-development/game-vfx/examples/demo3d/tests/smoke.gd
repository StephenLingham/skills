extends SceneTree
const VFX = preload("res://vfx/spell_library_3d.gd")
func _initialize() -> void:
    call_deferred("run_tests")
func run_tests() -> void:
    var parent := Node3D.new()
    root.add_child(parent)
    var names := VFX.names()
    if names.size()!=40:
        push_error("Expected 40 3D profiles")
        quit(1)
        return
    for kind in names:
        var effect := VFX.cast(parent,kind,Vector3(-3,0,0),Vector3.ZERO,
            {"duration":0.4,"native_trails":false,"lights":false,"particles":false,"seed":42})
        if effect==null:
            push_error("Failed to create: "+kind)
            quit(1)
            return
    var chain_effect := VFX.cast(parent,"chain_lightning",Vector3(-3,0,0),Vector3.ZERO,
        {"chain_points":[Vector3.ZERO,Vector3(1,0,2)],"duration":0.4,"lights":false,"particles":false})
    if chain_effect == null:
        quit(1)
        return
    chain_effect.call("cancel")
    await create_timer(0.9).timeout
    await process_frame
    if parent.get_child_count()!=0:
        push_error("3D effects failed to clean up")
        quit(1)
        return
    print("PASS: 40 3D profiles instantiated and cleaned up. No visual validation performed.")
    quit(0)
