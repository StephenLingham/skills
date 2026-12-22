# Effect-to-source lookup

Use this index to inspect the closest working example rather than browsing whole libraries. Paths below are upstream navigation hints, not local resources; use the upstream README if a path changes. Pin a version before reuse. All entries are references only.

| Effect | 2D source and relevant file | 3D source and relevant file |
|---|---|---|
| Fireball / explosion | [REEBOO 2D](https://github.com/REEBO0/godot-stylized-2d-vfx-lite): `addons/reeboo_fx2d/effects/explosion_small.tscn`; [VFX Library](https://github.com/haowg/GODOT-VFX-LIBRARY/blob/main/CHANGELOG.md): `fireball_trail.tscn`. | [CC0 sampler](https://squigglyfish.itch.io/godot-elemental-spells-vfx-sfx-sampler): Fireball and Fire Aura; [Maneki](https://github.com/francosae/maneki-vfx) fire examples (4.7+). |
| Ice lance / nova | [VFX Library](https://github.com/haowg/GODOT-VFX-LIBRARY/blob/main/addons/vfx_library/demo/README.md): ice particle demo; frozen status shader. | [Ice Spike VFX](https://github.com/358100557/godot-ice-spike-vfx): `FrostLanceExperiment.tscn`, `scripts/CrystalGeometryBuilder.gd`, `scripts/FrostLanceParticles.gd`, `shaders/` (4.7+). |
| Lightning | [VFX Library changelog](https://github.com/haowg/GODOT-VFX-LIBRARY/blob/main/CHANGELOG.md): `lightning_chain.tscn`. | [CC0 sampler](https://squigglyfish.itch.io/godot-elemental-spells-vfx-sfx-sampler): Lightning Cast and Strike; [Maneki](https://github.com/francosae/maneki-vfx): lightning example. |
| Runes / summoning | [Direct CanvasItem code](https://godotshaders.com/shader/procedural-magic-circle/). | [Direct spatial code](https://godotshaders.com/shader/procedural-magic-circle-2/). |
| Shield / force field | [VFX Library](https://github.com/haowg/GODOT-VFX-LIBRARY): energy barrier shader. | [Kiln](https://github.com/jamespadgett/kiln-godot-shaders): `force_field` shader (4.7 tested). |
| Slash / hit spark | [REEBOO 2D](https://github.com/REEBO0/godot-stylized-2d-vfx-lite): `slash_arc.tscn`, `hit_spark.tscn`. | [REEBOO 3D](https://github.com/reeboolabs/reeboo-stylized-vfx-free): `addons/reeboo_vfx/effects/slash.tscn`, `hit_spark.tscn`. |
| Projectile ribbons | [VFX Library](https://github.com/haowg/GODOT-VFX-LIBRARY): fireball/dash trails; native Line2D. | [GPUTrail](https://github.com/celyk/GPUTrail), [GDScript trail](https://gist.github.com/JohanAR/d4ad3ee23a14296b73ccfc97b6cfc0dd); use CPU ribbons on Compatibility. |
| Portal / void | [VFX Library](https://github.com/haowg/GODOT-VFX-LIBRARY): portal vortex and radial blur. | [Spatial shader collection](https://godotshaders.com/shader-type/spatial/) for research; use bundled `examples/demo3d/vfx/shaders/vortex.gdshader` first (no specific external portal implementation verified). |
| Smoke / fog | [VFX 2D Free](https://github.com/Spyridon-Pikoulas/godot-vfx-2d-free): smoke effect. | [Official fog demo](https://github.com/godotengine/godot-demo-projects/blob/master/3d/volumetric_fog/README.md) and [particle demo](https://github.com/godotengine/godot-demo-projects/blob/master/3d/particles/project.godot). |
| Healing / aura | [REEBOO 2D](https://github.com/REEBO0/godot-stylized-2d-vfx-lite): pickup glints; adapt into upward healing particles. | [REEBOO 3D](https://github.com/reeboolabs/reeboo-stylized-vfx-free): pickup sparkle; combine with bundled aura shader. |
| Hit-stop / impact | [KapowFX Starter](https://github.com/tavryxlabs-lab/kapowfx-starter): shake, hit-stop, flashes. | [Ice Spike VFX](https://github.com/358100557/godot-ice-spike-vfx): `scripts/FrostLanceFeedback.gd`; port if needed. |

## Procedural adaptation patterns
- Fire: sharp initial emissive core, fast expanding flame layer, slower non-additive smoke, sparks and short light pulse. For 3D use camera-facing quads or mesh shells.
- Ice: stagger crystalline mesh or polygon growth along cast direction, impact ring and falling shards; scale crystal height independently of width.
- Lightning: deterministic midpoint displacement along origin-to-target; branch sparingly, add thin bright core and fading outer glow; update at a deliberate rate instead of per-pixel noise everywhere.
- Magic circles: polar coordinates and SDF rings; angular repeats and counter-rotation; drive reveal with explicit cast progress instead of absolute time.
- Shields: Fresnel in 3D, radial/edge mask in 2D; optional depth intersection; use local hit coordinates and independently timed ripple uniforms.
- Trails: sample world positions by minimum distance; maintain bounded ring buffer; width and alpha taper by sample age; handle teleports and paused time.
- Volumetrics: use Forward+ fog only where available; otherwise billboard noise layers with soft opacity; never make fog a hard gameplay dependency.

These are design patterns, not copied upstream code. For a fully offline implementation, start with the original bundled shader and spell scenes, then validate as described in `validation.md`.

## Expanded 3D lookup (v4)
| Effect | Bundled preset(s) | External sources (see online-3d.md for links/licences) |
|---|---|---|
| Air / wind | wind_gust, tornado, air_blade, wind_dash, air_burst, sandstorm | 3D Winds, Wind Area Effect, Wind shader, native Trail3D |
| Fire / storm | fire_tornado, flame_breath, meteor_shower, electric_storm | Pixelated Fire, Fresnel Bubble smoke, 3D Lightning shader |
| Frost | ice_lance, blizzard | Ice Spike VFX, Spatial Ice Shader, Parallax Ice |
| Water | water_jet, tidal_wave | Water Ripples, Animated Wave Distortion, Absorption Based Stylized Water |
| Electricity | chain_lightning, electric_storm | Lightning arc, 3D Lightning shader, Lightning Ball |
| Nature / earth | earth_eruption, nature_roots | procedural meshes in bundled advanced example; Wind shader for foliage |
| Portals / summon | portal_gate, teleport_blink, elemental_serpent | Portals, Vertical Dissolve, 3D Procedural Magic Circle |
| Shield / gravity | ward_dome, gravity_implosion | Bubble/Forcefield, Kiln Shader Kit, Fresnel Bubble smoke |
| Trails / missiles | wind_dash, homing_missiles, life_drain | native Trail3D, GPUTrail, particle trails |
