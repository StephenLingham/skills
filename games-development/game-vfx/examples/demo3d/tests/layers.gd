extends SceneTree
const Lab = preload("res://main.gd")
const Bursts = preload("res://vfx/particle_factory_3d.gd")

func _initialize() -> void:
    call_deferred("run_tests")

func run_tests() -> void:
    var lab := Lab.new()
    root.add_child(lab)
    lab.light_toggle.button_pressed = false
    lab.gpu_toggle.button_pressed = false
    for gpu in [false,true]:
        var burst := Bursts.burst(lab,Vector3.ZERO,Color.ORANGE,10,0.2,2.0,gpu)
        var mesh = burst.draw_pass_1 if gpu else burst.mesh
        if mesh.material.blend_mode != BaseMaterial3D.BLEND_MODE_ADD or mesh.material.albedo_texture == null:
            quit(1)
            return
        burst.queue_free()
    for count in [1,10,50,100]:
        lab.preview_count(count)
        await process_frame
        await process_frame
        if lab.effects.get_child_count() != count:
            push_error("Unexpected concurrent count")
            quit(1)
            return
    await create_timer(2.0).timeout
    if lab.effects.get_child_count() != 0:
        quit(1)
        return
    print("PASS: additive materials, cast counts and cleanup. No GPU or image validation.")
    quit(0)
