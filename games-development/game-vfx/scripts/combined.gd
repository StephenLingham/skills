extends SceneTree
const V = preload("res://vfx/spell_library_3d.gd")
const Trail = preload("res://effect.tscn")
const Ward = preload("res://ward.gdshader")
func _initialize():
    call_deferred("run")
func run():
    var scope = Node3D.new()
    root.add_child(scope)
    var shield = MeshInstance3D.new()
    shield.mesh = SphereMesh.new()
    var m = ShaderMaterial.new()
    m.shader = Ward
    m.set_shader_parameter("phase",0.75)
    shield.material_override = m
    scope.add_child(shield)
    assert(m.get_shader_parameter("phase")==0.75)
    for cpu in [false,true]:
        var shot = V.cast(scope,"fireball",Vector3.ZERO,Vector3(3,0,0),{"duration":1.0,"native_trails":false,"lights":false,"gpu":not cpu})
        var t=Trail.instantiate()
        t.preset="Trail"
        t.cpu=cpu
        shot.main_mesh.add_child(t)
        shot._process(0.4)
        assert(not shot.released and not t.emitter.local_coords)
        shot._process(0.29)
        assert(shot.released)
        var pos=t.global_position
        t.stop()
        t.reparent(scope,true)
        assert(not t.emitter.emitting and t.global_position.is_equal_approx(pos))
        await create_timer(0.8).timeout
        t.queue_free()
        await process_frame
        assert(scope.get_child_count()==1)
    print("Combined fireball, emitter lifecycle and ward wiring passed")
    quit()
