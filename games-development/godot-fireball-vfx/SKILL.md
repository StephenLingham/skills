---
name: godot-fireball-vfx
description: Recreate and adapt the approved Fireball V3 spell VFX for Godot 4.x 3D action games and roguelike arena shooters. Use for mage fireballs, additive polygon ember particles, bright emissive cores, smoke trails, inward charging beams, rotating atom-like elliptical orbits and horizontal radial impacts. Use when asked to implement, tune, preview or optimise this particular fireball design.
---
# Godot Fireball VFX — V3 Orbital

## Approved visual reference
Open `previews/fireball-v3-orbital.html` in a browser. This is the exact standalone V3 preview approved by the user on 13 December 2026. Drag to orbit, use Charge/Flight/Impact to inspect, and adjust sliders. Preserve this visual identity unless explicitly requested otherwise. It is a procedural projected-3D Canvas preview, not a Godot render.

## Non-negotiable art direction
- Bright, compact white-yellow core with warm yellow, orange and red falloff. Keep the core readable at gameplay camera scale even without bloom.
- **Charge:** Inward-moving tapered light beams converge on the cast origin. Three thin glowing elliptical rings precess on different inclined 3D planes, like electron orbits. Each carries a bright moving point and short luminous arc. Rings contract and fade before release.
- **Flight:** Use independently emitted flame petals, crystal shards and four-point star sparks with additive blending. Particles spawn along the path, rotate, drift, shrink and fade in world space. Never replace these with long continuous ribbons or a rigid tail. Keep the core bright and cohesive.
- **Smoke:** Subtle charcoal-grey, soft expanding puffs, alpha blended, with a little upward drift. Smoke belongs behind the projectile and must not wash out the core or obscure combat.
- **Impact:** Brief bright flash followed by particles exploding radially outward in all directions in the horizontal plane. Minimal vertical variation; no upward fountain or lobbed splash. Decelerate, shrink and fade. No mandatory lingering ring or crater.
- No paid assets, external textures, or addons required. Use included SVGs, procedural mesh geometry and built-in Godot resources.

## Workflow
1. Inspect project.godot, Godot version, renderer, gameplay camera, world units, spell architecture, pooling, pause/time-scale policy and particle budget. Do not change renderer, global glow or combat behaviour without permission. If general `godot-spell-vfx` is also installed, use its integration and profiling guidance; this skill overrides its generic fireball art direction.
2. Open the approved preview and read `references/implementation.md`. Inspect particle SVGs and optional shader templates only as needed. Match the phases, palette, relative sizes and motion first; treat demo timings as reference, not mandatory game balance.
3. Implement self-contained Node3D visual components for charge, projectile and impact. Keep collision and damage in gameplay code. Accept actual cast/release/hit/cancel events rather than guessing collisions or using a fixed timer to trigger damage. Expose scale, charge time, particle density, glow, smoke, beam/orbit visibility, impact radius and seed. Keep materials unique where per-instance uniforms differ.
4. Use world-space trail emitters (`local_coords = false`), unshaded additive energy materials, alpha smoke, no depth writes for transparent VFX, and preserve normal depth testing. Use cached meshes/textures and shared immutable materials. Ensure trails survive projectile deletion until their particles expire. Consider pooling when gameplay requires frequent firing.
5. Preview from the actual game camera, then orbit and inspect charge, release, flight, impact and overlap. Compare with V3 browser reference. If tool access permits, run headless Godot validation and render visual screenshots/video. Iterate at least once when possible.
6. Check worst-case simultaneous casts and performance. Offer low/medium/high density; reduce smoke overdraw and dynamic lights first. Avoid intense full-screen flashes and keep impact extent consistent with gameplay. Report actual engine version/renderer, checks run, changed files and known limitations. Never claim engine validation if it was not done.

## Bundled resources
- `previews/fireball-v3-orbital.html`: exact approved interactive visual reference (offline).
- `references/implementation.md`: phase timing, algorithms, Godot node/material mapping and validation checklist.
- `assets/`: original flame petal, crystal shard, star spark and soft radial masks, SVGs on transparent backgrounds.
- `shaders/energy_add.gdshader`: optional unlit additive particle draw material.
- `shaders/smoke_alpha.gdshader`: optional unlit alpha smoke material.

## Completion criteria
The spell should feel like energy being gathered, compressed, fired and released outward. Retain distinct polygon particles, clear white-hot centre and restrained smoke. Show the effect both at close range and the intended arena camera distance. Do not silently switch to a continuous ribbon, upward explosion, purely flat charge rings or opaque fire.
