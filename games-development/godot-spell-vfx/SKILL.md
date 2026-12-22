---
name: godot-spell-vfx
description: Design, implement, preview, debug and optimise impressive procedural spell-cast VFX in Godot 4.x, for both 2D and 3D action games, fantasy RPGs and roguelike arena shooters. Use for magic projectiles, explosions, trails, lightning, magic circles, shields, elemental auras, shaders, GPU/CPU particles, lighting, distortion, hit feedback, VFX polish and renderer-compatible spell scenes. Also use when asked to recreate a visual effect without authored textures or sprite sheets.
---
# Godot Spell VFX

Create readable, layered, reusable, art-directed effects, not just a shader that compiles. Default to Godot 4.8 stable, 3D-first for new unspecified projects, GDScript, no external assets or addons. Respect the installed host engine version (4.6/4.7 supported as porting targets, not certified). Generated textures, procedural geometry and built-in resources are allowed. Respect the project's existing art style, architecture and renderer; prefer Forward+ for new desktop 3D projects; use Mobile for mobile targets and Compatibility for Web or low-end hardware.

## Workflow
1. Inspect `project.godot`, relevant spell scenes/scripts, gameplay scale, camera zoom, renderer, existing style and quality settings. Do not change global renderer, postprocessing, physics, input or game balance without permission. Determine whether the project is 2D or 3D before implementing; use the corresponding bundled demo. In a new project with no dimension specified, default to 3D unless gameplay context clearly indicates 2D.
2. Identify cast origin, target, radius, duration, damage/telegraph timing, movement and visual intensity. Infer safe visual defaults if unspecified. Keep gameplay collisions and damage separate from VFX. Confirm world/local coordinate conventions and whether spells can overlap.
3. Read `references/art-direction.md` for the visual recipe; choose patterns from `references/recipes.md`. Inspect only the relevant files in `examples/demo/vfx/` (2D) or `examples/demo3d/vfx/` (3D). For 3D, read `references/3d-integration.md`, `references/3d-art-direction-v4.md` and `references/3d-presets-v4.md`. Read `references/godot-integration.md` for renderer and particle details.
4. For unfamiliar effects or when the user wants higher fidelity, consult `references/online-sources.md` and the dimension-specific source list (`online-2d.md` or `online-3d.md`), then `effect-source-map.md` for concrete implementations. Inspect the best 1–3 relevant examples if network access permits. Use `online-shared.md` for cross-dimensional tools. Follow the reuse protocol; never install a third-party dependency automatically. If offline, use the bundled examples.
5. Plan 3–6 layers: silhouette/telegraph, core, secondary shape, particles/trail, optional environmental light/distortion. Use staged timing: anticipation, release, decay; persistent spells also need sustain and shutdown. Prefer coherent motion and a clear shape over simply adding particles.
6. Implement a self-contained Node2D or Node3D scene or equivalent existing project pattern. Expose color, duration, radius/length, intensity, seed and quality as appropriate. Use per-instance material parameters or unique ShaderMaterials for animated uniforms. Generate reusable textures once and cache them. Use explicit progress for one-shots, local time for sustained motion, and deterministic seeds for geometry. Do not depend on global TIME for cast age. Provide cleanup, cancellation, and safe overlap. Follow the host game's pause/time-scale policy.
7. Integrate minimally. Default API concept: `cast(parent, kind, world_origin, world_target, options) -> Node2D or Node3D`. For an existing project use its established spawn and pooling API instead. Include reasonable usage example and explain file paths. Never overwrite an existing scene silently.
8. Run validation following `references/validation.md`. Find the installed Godot executable; run the project headlessly for script/resource errors, then render in the target renderer. If available, use the user's Godot MCP or screenshot tooling to inspect anticipation, release, decay, and a busy combat scene. Iterate visibly at least once if the tooling allows. Never claim engine-tested or visually inspected unless actually done.
9. Benchmark representative overlapping casts, reduce overdraw/light count/particles if needed, and expose quality tiers. For Web/Compatibility avoid mandatory HDR glow, screen effects and unsupported renderer features. Keep gameplay readable when glow is disabled. Respect reduced-motion and flashing settings.
10. Report files changed, visual design, tested renderer, commands/results, known limitations and integration steps. If Godot is unavailable, say so and provide the exact commands for the user to run.

## Bundled examples
- `examples/demo3d/project.godot`: standalone 3D demo, 40 spell profiles, 36 core spatial shaders, procedural meshes, trails, CPU/GPU particles and OmniLight3D; click ground to cast, Q/E orbit camera, stress x20.
- `examples/demo3d/vfx/spell_library_3d.gd`: 3D factory; `spell_effect_3d.gd` and `particle_factory_3d.gd` compose effects.
- `references/3d-integration.md`: 3D lighting, world-space geometry, trails, renderer limitations and API.
- `examples/demo/project.godot`: standalone, dependency-free Godot project; import in Godot 4.6 and press F5 (main scene is set). Click the arena to cast, select a spell, toggle quality, or use stress test.
- `examples/demo/vfx/scripts/spell_library.gd`: 15 spell profiles and spawning API.
- `examples/demo/vfx/scripts/spell_effect.gd`: reusable shader, geometry, particles, animated lighting and lifecycle composition.
- `examples/demo/vfx/shaders/`: original reusable CanvasItem shaders, plus optional screen-distortion and GPU particle shaders.
- `examples/demo/vfx/scripts/particle_factory.gd`: generated particle texture, CPU/GPU emitters, and radial light texture.
- `references/online-sources.md`: curated source index with separate 2D, 3D and shared libraries, direct effect lookup, compatibility and licensing cautions. Do not import entire repositories blindly. Check upstream versions and licenses before copying; preserve copyright notices. Prefer original code or verified permissive code.
- `previews/gallery.html`: offline browser animation sketches for visual ideas; not Godot captures and not a substitute for engine tests.

## Quality bar
A spell must be distinguishable by silhouette and movement even in greyscale and without bloom. Its peak must align with gameplay. Its visual footprint must not misrepresent danger. Avoid constant full-screen flashes, excessive shake and persistent clutter. Use actual shader/particle/lighting features only where useful; a simple high-quality effect is preferable to an expensive stack.

## 3D-first v4 additions
- `examples/demo3d/vfx/advanced_effect_3d.gd`: 25 extra selectable presets with animated crossed ribbons, procedural meshes, branching electrical paths, motion, optional particles and lights. Read the preset index for precise limits.
- Wind is a first-class element: gust, tornado, air blade, wind dash, pressure burst, sandstorm; plus fire tornado and blizzard. Also water, earth, roots, lightning, portals, wards, gravity, light, summon, meteor and curved missile families.
- `examples/demo3d/vfx/native_trail_3d.gd`: feature-gated native Trail3D helper, used by legacy projectile presets; fallback on older versions.
- `examples/demo3d/vfx/optional/`: Forward+ fog sample and optional screen refraction shader; neither is required by default.
- Consult `references/online-3d.md` and `references/effect-source-map.md` for relevant existing implementations. Choose a few relevant sources, inspect exact license/version/code, and cite source and commit if reused. Do not make online access a hard dependency.
- New 3D demo defaults to Forward+ in Godot 4.8. For older versions or Web, try `--rendering-method gl_compatibility`, check feature gating, and do not claim verified compatibility without running the engine.
