# Spell recipes

Each profile in `examples/demo/vfx/scripts/spell_library.gd` maps to a shader and secondary geometry. The demo uses a shared composition engine rather than fifteen unrelated scene trees. Use it as a starting point, not a requirement to preserve the exact appearance.

| Effect | Primary | Secondary / motion |
|---|---|---|
| Fire explosion | flame noise + shockwave | radial embers, outward flash, fading light |
| Frost nova | frost ring | sharp radial crystal polygons, snow motes |
| Arcane summoning | rune circle | rotating glyphs, inward charge, rising motes |
| Lightning strike | procedural Line2D-like polyline | branching path, impact flash and sparks |
| Void vortex | spiral shader | dark core, inward spirals, optional distortion |
| Healing aura | aura shader | rising plus-shaped motes, gentle pulses |
| Arcane missile | energy orb | motion trail, impact burst |
| Fireball | flame shader | projectile tail, orange burst |
| Laser beam | beam shader | direction-aligned strip, bright core, endpoint |
| Energy shield | hex shield | animated cells and rim, hit pulse |
| Poison cloud | noisy cloud | drifting wisps, soft boundary, non-additive blending |
| Black hole | vortex shader | dark disc, inward motes, lensing optional |
| Meteor strike | flame shader | descending trail, impact shockwave |
| Sword slash | arc shader | curved swipe, brief directional sparks |
| Holy smite | pillar shader | vertical light column, expanding floor ring |

## Composing new effects
- Charge: reverse shockwave expansion or use rune opacity/reveal. Release: spawn new layer at impact; do not tie damage to a shader's frame time.
- Projectiles: move with the authoritative projectile node or use the library's cosmetic travel path; trails can use Line2D with a width curve or sampled points and tapered width.
- Lightning: seeded midpoint displacement or segmented jitter; update at a limited rate and keep endpoints fixed. Draw a wide translucent colored stroke and narrow bright inner stroke.
- Areas: ring UV coordinates are normalized; size the quad to encompass the real radius plus padding. If radius changes with time, use a gameplay-matched separate telegraph.
- Distortion: optional bounded screen-reading pass, low strength, verify ordering and fallback. Never require it for readability.
- Particles: `particle_factory.gd` gives actual GPUParticles2D and CPUParticles2D variants. Prefer GPU for large bursts when verified; CPU for small compatibility fallback. Keep custom particle simulation separate from draw shaders.
