extends RefCounted
# Optional native Godot 4.8 Trail3D; returns null on older engines.
# Keep a mesh ribbon fallback (advanced_effect_3d.gd). Native Trail3D works on all renderers.
static func attach(parent: Node3D, tint: Color, width: float = 0.15, lifetime: float = 0.3) -> Node3D:
    if not ClassDB.class_exists("Trail3D") or not ClassDB.can_instantiate("Trail3D"):
        return null
    var trail := ClassDB.instantiate("Trail3D") as Node3D
    if trail == null:
        return null
    trail.set("emitting", false)
    trail.set("width", width)
    trail.set("lifetime", lifetime)
    trail.set("min_section_length", 0.08)
    trail.set("color", tint)
    var curve := Curve.new()
    curve.add_point(Vector2(0.0, 0.0))
    curve.add_point(Vector2(1.0, 1.0))
    trail.set("width_curve", curve)
    var gradient := Gradient.new()
    gradient.set_color(0, Color(1,1,1,0))
    gradient.set_color(1, Color.WHITE)
    trail.set("color_gradient", gradient)
    parent.add_child(trail)
    trail.set("emitting", true)
    return trail
