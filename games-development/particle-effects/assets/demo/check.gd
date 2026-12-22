extends SceneTree

func _initialize():
	call_deferred("run")

func run():
	var count := 0
	for cpu in [true,false]:
		for key in preload("effect.gd").PRESETS:
			var fx = preload("effect.tscn").instantiate()
			fx.preset = key
			fx.cpu = cpu
			fx.destination = Vector3(130, 25, -6)
			root.add_child(fx)
			var e = fx.emitter
			assert(e != null and e.amount == fx.PRESETS[key][1] and e.emitting)
			var mat = e.mesh.material if cpu else e.draw_pass_1.material
			assert((mat.blend_mode == BaseMaterial3D.BLEND_MODE_ADD) == fx.PRESETS[key][9])
			assert(fx.is_processing() == (key in ["Orbit","Souls"]))
			fx._process(2.)
			if key == "Souls":
				assert(not e.emitting and not fx.is_processing())
				assert(e.global_position.is_equal_approx(fx.destination))
				if not cpu:
					assert(e.visibility_aabb.has_point(e.to_local(fx.origin)))
				fx.replay()
				assert(fx.is_processing() and e.emitting)
				assert(e.global_position.is_equal_approx(fx.origin))
			fx.stop()
			assert(not fx.is_processing() and not e.emitting)
			fx.density = 0.
			fx.rebuild()
			assert(fx.get_child_count()==0 and not fx.is_processing())
			fx.free()
			count += 1
	print("Verified %s emitter configurations" % count)
	quit()
