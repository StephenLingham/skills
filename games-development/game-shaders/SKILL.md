---
name: game-shaders
description: Design, port, debug and profile Godot 4 shaders for magical glow, materials, stylised rendering, dissolves, procedural textures, particle simulation, environment, screen effects and UI. Use for GLSL or ShaderToy adaptation, shader references and licensing, shader parameters or renderer fallbacks.
---
# Game shaders

1. Identify the target object, coordinates, camera, platform, engine build, renderer, approved style, animation clock, peak count and fallback. Respect grill-me and plan approval for new games. Preserve the project renderer. Prefer Godot 3D for an unspecified Godot example. Stay in chat for advice.
2. Use a built-in material for straightforward additive particles. Choose a shader when custom surface animation, distortion, spatial masks or procedural drawing justifies it. Read references/catalogue.md for example sources and selection. Prefer original small shaders. Check licences before importing code or assets.
3. Agree inputs and outputs. game-vfx owns cast, travel, impact and cleanup. particle-effects owns emitter motion, draw passes and alpha curves. Own custom GPU math and uniform names, units, ranges, defaults, coordinate space and fallback. Keep actual damage timing and geometry authoritative. Align with art-direction, combat-feedback and game-performance. Never change global glow to fix a local asset without approval.
4. Use references/porting.md for implementation, debugging and renderer checks. Start from the nearest example in assets/gallery. Keep shader resources shared where practical and isolate mutable material parameters. Provide a short integration recipe and credit any third-party source used.
5. Verify the project at gameplay scale, both alone and under load. Record engine, renderer, capture settings, changed paths, timing evidence, source ledger, fallback and untested conditions. Distinguish script loading from actual GPU compilation, rendered output and player judgement.

## Original study
Copy assets/gallery to a scratch project and launch Godot there. The 3D ward uses a translucent additive rim, the opaque crystal uses vertex displacement, and the 2D sigil uses an analytic line and halo. B switches background, S slows, R orbits, and 1–3 toggle the ward, sigil and crystal individually. The sigil is a screen-space illustration. Use a world-space mesh for a gameplay boundary. Animate phase in seconds. Supply game time for pause and replay. Run the copied project with godot --headless --script res://check.gd for wiring checks only. Repeat with a real display for GPU validation.

## Review
Follow creator-critic-loop for authorised implementation. Only the director delegates. Workers never start nested reviews. Group a material with its consuming effect when appropriate. Standard defaults to one creator and a separate fresh critic, with one consolidated correction and targeted recheck. Honour Economy self-review, Thorough and Gauntlet budgets. Keep advice and standalone critique outside the implementation loop. Disclose unavailable independence.

Give the critic target constraints, raw before and after clips, code, licence record, compiler logs and timing measurements. Ask for reproducible defects at boundaries, mismatched spaces, flashing, hidden hazards, stale instance parameters, missing licences and costly overdraw. Require evidence, severity and retest conditions. Flag missing rendered checks.
