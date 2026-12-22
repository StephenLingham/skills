extends RefCounted
# Add to a scene whose WorldEnvironment already has volumetric fog enabled.
# Never changes the host environment. Returns null on non-Forward+ renderers.
static func spawn(parent: Node3D, world_position: Vector3, tint: Color, duration: float = 2.0) -> FogVolume:
    if RenderingServer.get_current_rendering_method() != "forward_plus":
        return null
    var fog := FogVolume.new()
    fog.size = Vector3(4.0,3.0,4.0)
    var mat := ShaderMaterial.new()
    mat.shader = preload("res://vfx/optional/magic_fog.gdshader")
    mat.set_shader_parameter("fog_color",tint)
    fog.material = mat
    parent.add_child(fog)
    fog.global_position = world_position
    var tween := fog.create_tween()
    tween.tween_method(func(p: float):
        mat.set_shader_parameter("age",p*duration)
        mat.set_shader_parameter("strength",0.7*sin(PI*p)),0.0,1.0,maxf(duration,0.1))
    tween.tween_callback(fog.queue_free)
    return fog
