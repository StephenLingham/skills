---
name: godot-samurai-slice-vfx
description: Implement, recreate, tune and preview the approved Samurai Multi-Slice V3 enemy death effect in Godot 4.x 3D games. Use for fast sword kills, independent random cut planes per enemy, procedural mesh slicing, two separated mesh halves, restrained silver-blue slash accents, fast stylised blood droplets and ground splatter in roguelike arena shooters.
---
# Godot Samurai Slice VFX — V3

## Visual reference
Open `previews/samurai-random-slices.html`, the original standalone preview from the V3 iteration. Drag to orbit; change enemy count, speed, blood amount, slash intensity and zoom. Use Next slash to generate new cutting planes. This is a procedural projected-3D browser simulation, not a Godot capture. Match the visual result rather than assuming its simplified physics are production-ready.

## Art direction
- Every affected enemy gets its own distinct, randomly chosen cutting plane through its torso. Mix horizontal, diagonal and vertical orientations; vary them again on each attack. Do not use one shared plane or a continuous group-wide slash.
- Samurai-fast release: all enemies are cut nearly simultaneously, with only a tiny stagger if desired. The actual slash lasts roughly 75 ms and its faint afterimage fades by roughly 140 ms after contact. The aftermath is longer for readability.
- Subtle, narrow, desaturated silver-blue slash per enemy, aligned with its own cut plane. Default visual intensity 40%. No bright bloom, giant sword arc, full-screen flash or thick glowing ribbon.
- Divide each enemy into two actual geometric halves where feasible. Separate immediately along opposite plane normals; rotate and fall with gravity. Use flat, muted cut caps, not detailed anatomy. Preserve the enemy's stylised low-poly art direction. Do not simulate the cut by simply hiding the whole enemy unless the user explicitly chooses a fallback.
- Emit a short burst of independent crimson liquid-shaped particles from the cut surface, with fast outward velocities on both sides. Use alpha blending, not additive glow. Stretch particles in their velocity direction, with subtle shading. Gravity takes them to the floor quickly; small irregular splats remain temporarily. Avoid slow fountains or a lingering spray.
- No paid assets or required external addons. Keep visual geometry and particle budgets bounded. Offer blood-off mode that retains slice and separation with optional neutral particles.

## Workflow
1. Inspect project.godot, engine version, renderer, enemy mesh structure (static/skinned/multi-surface), death event, collision, camera, asset scale, existing pooling and VFX quality options. Do not alter damage, collision rules, renderer, global postprocessing or animation systems without permission.
2. Read `references/implementation.md`. Inspect the bundled preview and compare the intended timing and silhouette. Treat the preview scale as illustrative; adapt to gameplay scale and actual death events.
3. Implement a self-contained Node3D death visual service receiving a batch of confirmed deaths and a deterministic attack seed. Choose separate plane normals per enemy, local to the mesh or consistently transformed from world space. Store the seed and generated planes once per attack; never randomise every frame.
4. Generate two capped meshes with the original material surfaces and attributes preserved where practical. Use pre-sliced variants for frequent complex/skinned enemies when runtime slicing is not viable. Never claim an approximation is exact geometry. Keep collision/loot/AI/death state authoritative in gameplay. Use visual-only halves and bounded lifetimes.
5. Emit world-space droplets from sampled actual cut caps, oriented along the velocity, with two-sided velocity distribution. Keep splat placement consistent with collision. Use the included SVGs and optional alpha shader, cache textures and meshes, and pool emitters/decals where useful. Use a bounded CPU or GPU particle method based on whether collision callbacks are needed.
6. Run project headless validation, test in the actual renderer, inspect 1/3/5 targets and busy combat scenes. Compare normal speed, slow motion and top-down camera. Profile simultaneous deaths; degrade particle count and decals before removing the distinctive independent cuts. Report what was actually tested, limitations and any fallback used.

## Resources
- `previews/samurai-random-slices.html`: original V3 interactive preview, offline.
- `references/implementation.md`: implementation algorithm, timing, material and node mapping, edge cases and validation checklist.
- `assets/`: original transparent SVG droplet, streak and splat masks.
- `shaders/particle_alpha.gdshader`: optional alpha-blended unlit draw-pass shader template.

## Acceptance criteria
At normal gameplay speed the strike feels nearly instantaneous; enemies in one attack show visibly different cutting directions. The slash itself remains understated, both halves separate, particles originate at each cut surface, then rapidly settle. The effect reads clearly from an arena camera and remains bounded under repeated multi-kills. Never claim Godot runtime validation unless actually performed.
