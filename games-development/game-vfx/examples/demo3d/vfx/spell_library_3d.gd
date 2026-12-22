extends RefCounted
const Effect = preload("res://vfx/spell_effect_3d.gd")
const Advanced = preload("res://vfx/advanced_effect_3d.gd")
const PROFILES := {
    "fire_explosion": {"shader": preload("res://vfx/shaders/flame.gdshader"), "mode": "burst", "color": Color("#ff7029"), "radius": 2.2, "duration": 1.5},
    "frost_nova": {"shader": preload("res://vfx/shaders/frost.gdshader"), "mode": "frost", "color": Color("#65dcff"), "radius": 2.8, "duration": 1.8},
    "arcane_summoning": {"shader": preload("res://vfx/shaders/rune_circle.gdshader"), "mode": "summon", "color": Color("#b56dff"), "radius": 2.5, "duration": 2.5},
    "lightning_strike": {"shader": preload("res://vfx/shaders/shockwave.gdshader"), "mode": "lightning", "color": Color("#89b5ff"), "radius": 2.4, "duration": 1.2},
    "void_vortex": {"shader": preload("res://vfx/shaders/vortex.gdshader"), "mode": "vortex", "color": Color("#a66aff"), "radius": 2.4, "duration": 2.8},
    "healing_aura": {"shader": preload("res://vfx/shaders/aura.gdshader"), "mode": "heal", "color": Color("#55f5a1"), "radius": 2.2, "duration": 2.7},
    "arcane_missile": {"shader": preload("res://vfx/shaders/orb.gdshader"), "mode": "projectile", "color": Color("#c39aff"), "radius": 0.45, "duration": 1.5},
    "fireball": {"shader": preload("res://vfx/shaders/orb.gdshader"), "mode": "projectile", "color": Color("#ff8b31"), "radius": 0.65, "duration": 1.5},
    "laser_beam": {"shader": preload("res://vfx/shaders/beam.gdshader"), "mode": "beam", "color": Color("#5ceeff"), "radius": 0.24, "duration": 1.3},
    "energy_shield": {"shader": preload("res://vfx/shaders/shield.gdshader"), "mode": "shield", "color": Color("#5fa9ff"), "radius": 1.7, "duration": 2.5},
    "poison_cloud": {"shader": preload("res://vfx/shaders/cloud.gdshader"), "mode": "cloud", "color": Color("#83c94c"), "radius": 2.6, "duration": 3.2},
    "black_hole": {"shader": preload("res://vfx/shaders/vortex.gdshader"), "mode": "vortex", "color": Color("#7454e8"), "radius": 3.0, "duration": 2.9},
    "meteor_strike": {"shader": preload("res://vfx/shaders/flame.gdshader"), "mode": "meteor", "color": Color("#ffad48"), "radius": 2.5, "duration": 1.8},
    "sword_slash": {"shader": preload("res://vfx/shaders/slash.gdshader"), "mode": "slash", "color": Color("#85eaff"), "radius": 2.5, "duration": 0.8},
    "holy_smite": {"shader": preload("res://vfx/shaders/pillar.gdshader"), "mode": "pillar", "color": Color("#ffe196"), "radius": 1.4, "duration": 1.6},
    "wind_gust": {"shader": preload("res://vfx/shaders/wind_streak.gdshader"), "mode": "gust", "color": Color("#c9f8f2"), "radius": 2.0, "duration": 1.4, "advanced": true},
    "tornado": {"shader": preload("res://vfx/shaders/wind_funnel.gdshader"), "mode": "helix", "color": Color("#b8e9e5"), "radius": 2.4, "duration": 3.5, "advanced": true},
    "air_blade": {"shader": preload("res://vfx/shaders/air_edge.gdshader"), "mode": "blade", "color": Color("#b9fff3"), "radius": 1.4, "duration": 1.1, "advanced": true},
    "wind_dash": {"shader": preload("res://vfx/shaders/dash_ribbon.gdshader"), "mode": "dash", "color": Color("#a0f7ed"), "radius": 1.2, "duration": 1.0, "advanced": true},
    "air_burst": {"shader": preload("res://vfx/shaders/pressure_wave.gdshader"), "mode": "radial", "color": Color("#ddfff7"), "radius": 2.8, "duration": 1.1, "advanced": true},
    "sandstorm": {"shader": preload("res://vfx/shaders/sand_haze.gdshader"), "mode": "helix", "color": Color("#d7b77a"), "radius": 3.0, "duration": 3.6, "advanced": true},
    "fire_tornado": {"shader": preload("res://vfx/shaders/flame_ribbon.gdshader"), "mode": "helix", "color": Color("#ff7229"), "radius": 2.5, "duration": 3.2, "advanced": true},
    "flame_breath": {"shader": preload("res://vfx/shaders/flame_cone.gdshader"), "mode": "cone", "color": Color("#ff9b3e"), "radius": 2.0, "duration": 1.8, "advanced": true},
    "ice_lance": {"shader": preload("res://vfx/shaders/ice_facets.gdshader"), "mode": "lance", "color": Color("#9eeaff"), "radius": 0.9, "duration": 1.4, "advanced": true},
    "blizzard": {"shader": preload("res://vfx/shaders/snow_stream.gdshader"), "mode": "helix", "color": Color("#c4eaff"), "radius": 3.1, "duration": 3.6, "advanced": true},
    "chain_lightning": {"shader": preload("res://vfx/shaders/electric_filament.gdshader"), "mode": "chain", "color": Color("#8faeff"), "radius": 0.7, "duration": 1.2, "advanced": true},
    "electric_storm": {"shader": preload("res://vfx/shaders/storm_flash.gdshader"), "mode": "storm", "color": Color("#c1b8ff"), "radius": 3.0, "duration": 2.5, "advanced": true},
    "water_jet": {"shader": preload("res://vfx/shaders/water_stream.gdshader"), "mode": "jet", "color": Color("#50cfff"), "radius": 1.0, "duration": 1.8, "advanced": true},
    "tidal_wave": {"shader": preload("res://vfx/shaders/water_crest.gdshader"), "mode": "wave", "color": Color("#4dd9ed"), "radius": 3.0, "duration": 2.0, "advanced": true},
    "earth_eruption": {"shader": preload("res://vfx/shaders/stone_cracks.gdshader"), "mode": "spikes", "color": Color("#c5a27a"), "radius": 2.8, "duration": 2.0, "advanced": true},
    "nature_roots": {"shader": preload("res://vfx/shaders/vine_growth.gdshader"), "mode": "roots", "color": Color("#7cd26a"), "radius": 2.6, "duration": 2.8, "advanced": true},
    "portal_gate": {"shader": preload("res://vfx/shaders/portal_swirl.gdshader"), "mode": "portal", "color": Color("#ad71ff"), "radius": 2.0, "duration": 3.0, "advanced": true},
    "teleport_blink": {"shader": preload("res://vfx/shaders/blink_bands.gdshader"), "mode": "blink", "color": Color("#d0a7ff"), "radius": 1.6, "duration": 1.2, "advanced": true},
    "gravity_implosion": {"shader": preload("res://vfx/shaders/gravity_lens.gdshader"), "mode": "implosion", "color": Color("#a76bff"), "radius": 3.2, "duration": 2.4, "advanced": true},
    "ward_dome": {"shader": preload("res://vfx/shaders/ward_hex.gdshader"), "mode": "dome", "color": Color("#66baff"), "radius": 2.2, "duration": 3.0, "advanced": true},
    "solar_flare": {"shader": preload("res://vfx/shaders/solar_rays.gdshader"), "mode": "radial", "color": Color("#ffdf82"), "radius": 3.4, "duration": 1.6, "advanced": true},
    "life_drain": {"shader": preload("res://vfx/shaders/drain_pulse.gdshader"), "mode": "drain", "color": Color("#b366ee"), "radius": 0.8, "duration": 2.2, "advanced": true},
    "elemental_serpent": {"shader": preload("res://vfx/shaders/serpent_scales.gdshader"), "mode": "serpent", "color": Color("#ff9848"), "radius": 1.3, "duration": 3.2, "advanced": true},
    "meteor_shower": {"shader": preload("res://vfx/shaders/meteor_tail.gdshader"), "mode": "shower", "color": Color("#ff9e55"), "radius": 3.0, "duration": 3.4, "advanced": true},
    "homing_missiles": {"shader": preload("res://vfx/shaders/electric_filament.gdshader"), "mode": "missiles", "color": Color("#d2a5ff"), "radius": 1.1, "duration": 2.0, "advanced": true},
}

static func names() -> Array[String]:
    var result: Array[String] = []
    for key in PROFILES:
        result.append(str(key))
    return result

static func cast(parent: Node3D, kind: String, world_origin: Vector3,
        world_target: Vector3, options: Dictionary = {}) -> Node3D:
    if not PROFILES.has(kind):
        push_warning("Unknown 3D spell VFX: " + kind)
        return null
    var profile: Dictionary = PROFILES[kind].duplicate()
    profile.merge(options, true)
    var effect: Node3D
    if bool(profile.get("advanced", false)):
        effect = Advanced.new()
    else:
        effect = Effect.new()
    parent.add_child(effect)
    effect.global_position = world_origin
    effect.configure(profile, effect.to_local(world_target))
    return effect
