extends SceneTree
const VFX = preload("res://vfx/spell_library_3d.gd")
var failures := 0

func check(ok: bool, message: String) -> void:
    if not ok:
        failures += 1
        push_error(message)

func _initialize() -> void:
    call_deferred("run_checks")

func run_checks() -> void:
    var frame := Node3D.new()
    root.add_child(frame)
    var source := Vector3(-3,0,4)
    var end := Vector3(4,0,-1)
    var opts := {"duration":1.0,"native_trails":false,"lights":false,"gpu":false}
    var dome = VFX.cast(frame,"ward_dome",source,end,opts)
    dome._process(0.5)
    var rim: MeshInstance3D = dome.solids[0]
    check(is_equal_approx(rim.global_position.y+rim.get_aabb().position.y,end.y),"Floating dome")
    for kind in ["ice_lance","homing_missiles","air_blade","tidal_wave","arcane_missile","fireball","meteor_strike"]:
        var shot = VFX.cast(frame,kind,source,end,opts)
        shot._process(0.67)
        check(not shot.released,kind+" premature impact")
        shot._process(0.02)
        check(shot.released,kind+" missing impact")
        var burst := shot.get_child(-1) as CPUParticles3D
        check(burst != null,kind+" missing particles")
        if burst != null:
            check(is_equal_approx(burst.global_position.x,end.x) and is_equal_approx(burst.global_position.z,end.z),kind+" wrong endpoint")
            check(burst.lifetime<=0.31,kind+" clipped lifetime")
            if kind in ["ice_lance","homing_missiles"]:
                for solid in shot.solids:
                    check(solid.global_position.is_equal_approx(burst.global_position),kind+" impact mismatch")
            elif kind in ["arcane_missile","fireball","meteor_strike"]:
                check(shot.main_mesh.global_position.is_equal_approx(burst.global_position),kind+" impact mismatch")
    frame.queue_free()
    await process_frame
    if failures==0:
        print("PASS: grounded dome and seven projectile impacts.")
    quit(1 if failures else 0)
