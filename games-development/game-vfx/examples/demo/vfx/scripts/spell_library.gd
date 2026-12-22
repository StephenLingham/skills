extends RefCounted
const Effect = preload("res://vfx/scripts/spell_effect.gd")
const PROFILES := {
    "fire_explosion": {"shader": preload("res://vfx/shaders/flame.gdshader"), "mode": "burst", "color": Color("#ff7029"), "radius": 100.0, "duration": 1.25},
    "frost_nova": {"shader": preload("res://vfx/shaders/frost_ring.gdshader"), "mode": "frost", "color": Color("#65dcff"), "radius": 115.0, "duration": 1.35},
    "arcane_summoning": {"shader": preload("res://vfx/shaders/rune_circle.gdshader"), "mode": "summon", "color": Color("#b56dff"), "radius": 100.0, "duration": 2.3},
    "lightning_strike": {"shader": preload("res://vfx/shaders/lightning_flash.gdshader"), "mode": "lightning", "color": Color("#89b5ff"), "radius": 95.0, "duration": 1.0},
    "void_vortex": {"shader": preload("res://vfx/shaders/vortex.gdshader"), "mode": "vortex", "color": Color("#a66aff"), "radius": 105.0, "duration": 2.5},
    "healing_aura": {"shader": preload("res://vfx/shaders/aura.gdshader"), "mode": "heal", "color": Color("#55f5a1"), "radius": 95.0, "duration": 2.6},
    "arcane_missile": {"shader": preload("res://vfx/shaders/orb.gdshader"), "mode": "projectile", "color": Color("#c39aff"), "radius": 42.0, "duration": 1.15},
    "fireball": {"shader": preload("res://vfx/shaders/flame.gdshader"), "mode": "projectile", "color": Color("#ff8b31"), "radius": 55.0, "duration": 1.3},
    "laser_beam": {"shader": preload("res://vfx/shaders/beam.gdshader"), "mode": "beam", "color": Color("#5ceeff"), "radius": 26.0, "duration": 1.25},
    "energy_shield": {"shader": preload("res://vfx/shaders/hex_shield.gdshader"), "mode": "shield", "color": Color("#5fa9ff"), "radius": 95.0, "duration": 2.4},
    "poison_cloud": {"shader": preload("res://vfx/shaders/cloud.gdshader"), "mode": "cloud", "color": Color("#83c94c"), "radius": 115.0, "duration": 2.8},
    "black_hole": {"shader": preload("res://vfx/shaders/vortex.gdshader"), "mode": "vortex", "color": Color("#7454e8"), "radius": 125.0, "duration": 2.7},
    "meteor_strike": {"shader": preload("res://vfx/shaders/flame.gdshader"), "mode": "meteor", "color": Color("#ffad48"), "radius": 100.0, "duration": 1.6},
    "sword_slash": {"shader": preload("res://vfx/shaders/slash.gdshader"), "mode": "slash", "color": Color("#85eaff"), "radius": 90.0, "duration": 0.72},
    "holy_smite": {"shader": preload("res://vfx/shaders/pillar.gdshader"), "mode": "pillar", "color": Color("#ffe196"), "radius": 85.0, "duration": 1.3},
}

static func names() -> Array[String]:
    var out: Array[String] = []
    for key in PROFILES:
        out.append(str(key))
    return out

static func cast(parent: Node2D, kind: String, world_origin: Vector2,
        world_target: Vector2, options: Dictionary = {}) -> Node2D:
    if not PROFILES.has(kind):
        push_warning("Unknown spell VFX: " + kind)
        return null
    var profile: Dictionary = PROFILES[kind].duplicate()
    profile.merge(options, true)
    var effect := Effect.new()
    parent.add_child(effect)
    effect.global_position = world_origin
    effect.configure(kind, profile, effect.to_local(world_target))
    return effect
