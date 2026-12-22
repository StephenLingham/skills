---
name: godot-arcane-bolt-vfx
description: Recreate, implement, tune and optimise the Arcane Bolt VFX for Godot 4.x 3D action games and roguelike arena shooters. Use for mage projectiles featuring a luminous violet magical orb with diamonds, rune glyphs, star sparks, purple wisps and radial energy shockwaves, additive particles, inward charging beams, rotating elliptical orbits and radial collision effects.
---
# Godot Arcane Bolt VFX — V1

## Reference and visual requirements
- Core: Compact white-magenta centre, layered violet halo and a thin rotating hexagonal energy outline around the projectile axis; keep a cohesive luminous orb.
- Palette (halo to white): #8435ff, #d68aff, #a752f5, #e4baff, #fff2ff.
- Charge: inward tapered light beams converge on the cast socket. 3 thin glowing elliptical rings on distinct rotating 3D planes carry moving bright points and luminous arcs. Contract and fade the rings before release.
- Flight: independently emitted energy-diamond, diamond-rune and star-spark particles; additive blending, world-space emission, independent rotation, drift, shrinking and fading. No rigid or continuous ribbon tail.
- Mist: subtle soft #9566bd puffs with alpha blending, expanding and dissipating behind the projectile. Do not obscure combat.
- Impact: Horizontal radial magical burst of diamonds, glyphs and stars with two expanding concentric energy shockwaves on the plane through the impact point, fading quickly. No upward fountain. Brief bright central flash; sparks decelerate, shrink and fade.
- Keep the spell readable at arena camera distance without bloom; avoid unnecessary full-screen flashes or visual clutter.

## Workflow
1. Inspect the host Godot 4.x project, renderer, actual camera, world scale, spell architecture and existing pooling. Do not change gameplay, collision, renderer or global post-processing without permission.
2. Open `previews/frost-arcane-bolts.html`, which defaults to this spell, and read `references/implementation.md`. Match its palette, motion and relative size before adding optional embellishments. The preview is a procedural Canvas projection, not an engine capture.
3. Implement self-contained Node3D charge, projectile and impact VFX, driven by the host's cast/release/hit/cancel events. Keep damage and collision in gameplay. Expose charge time, visual size, brightness, particles, mist, orbit/beam intensity, impact radius, seed and quality. Follow pause and time-scale policy.
4. Use world-space flight emitters (`local_coords = false`), additive unshaded energy draw materials and alpha-blended mist. Preserve depth testing; disable depth writes on transparent materials. Share immutable resources and use separate material instances for differing animated uniforms. Stop emission on collision and retain trails until they expire; handle interruption and cleanup.
5. Test in the installed Godot version with headless import and normal rendering. Inspect charge, flight, impact, top-down camera and simultaneous casts; compare with the browser reference. Profile and offer quality tiers. No mandatory bloom, external assets or addons. Report what was actually tested and any limitations.

## Resources
- `previews/frost-arcane-bolts.html`: offline rotatable reference for both elements; defaults to this skill's spell.
- `assets/`: transparent original SVG particle shapes and soft radial mask.
- `shaders/energy_add.gdshader`: additive draw material template.
- `shaders/mist_alpha.gdshader`: alpha mist material template.
- `references/implementation.md`: timings, recipes, algorithms, integration and validation.

Standalone skill; compatible with the general `godot-spell-vfx` and `godot-fireball-vfx` skills. This skill provides art direction, assets and shader starting points, not a complete engine-tested scene.
