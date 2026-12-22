---
name: game-3d-modelling
description: Create, modify, optimise and review original game-ready 3D models with Blender Python (bpy and BMesh). Guide new designs from numbered 2D concepts through multi-view reference sheets to 3D. Use for low-poly characters, enemy meshes, equipment, stylised props, environments, procedural mesh generators, topology, surface materials, GLB export and interactive model previews for Godot.
---
# Build an inspectable game model

Own geometry, UVs, base materials, pivots, sockets and model export. Resolve gameplay constraints from character-design, weapon-design, enemy-and-boss-design and arena-design. Use the approved art-direction guide and game-naming vocabulary. Hand rigs, weighting and motion to game-3d-animation. Leave custom GPU effects to game-shaders and measured runtime budgets to game-performance. For an animation-only task preserve the supplied mesh unless a concrete rigging fault requires an approved change.

## Design approval for new models

Follow these stages for new designs, including requests delegated by a game project. The director handles user selection before assigning modelling work. Resume from the latest stage already completed. Preserve an explicitly chosen design, reuse existing views and skip exploration for repairs, conversions or optimisation of an existing asset. Follow explicit requests to skip a stage or delegate the choice.

1. **Show numbered 2D concepts.** Use image generation to make one phone-readable sheet, normally six distinct ideas numbered 1–6 in two rows. Keep scale, angle and lighting comparable, show the whole subject and vary silhouette, proportions and defining features. Show the image and ask which number to develop. Stop here until the user chooses. Do not start a mesh or turnarounds in parallel. If image generation is unavailable, explain the limitation and ask for a reference or permission to proceed another way.
2. **Refine the choice.** If the user wants more ideas or a combination, carry the requested traits into a fresh numbered sheet and wait for selection again. Track the sheet and number together. Once selected, retain the actual image and record the agreed silhouette, materials, colours, asymmetry and signature details.
3. **Show the selected design from multiple angles.** Use the chosen image as visual input. Generate a labelled turnaround of that single design with aligned front, side or edge, back and three-quarter views. Use matching scale, pose and landmarks, neutral lighting and an uncluttered background. Add top or detail views only where useful. Check handedness, thickness, attachment points and hidden surfaces. Resolve drift against the chosen concept and correct mismatches before modelling. If a consequential ambiguity remains, ask the user. For a reference-only request, stop after showing the sheet.
4. **Build from the images.** When the requested scope includes a model, proceed after showing the turnaround unless the user requested a further checkpoint. Give the creator and critic both the selected concept and the turnaround. Use the front to establish outline and proportions, side for depth, rear for construction and three-quarter for volume. Compare matched renders of the actual mesh with these images before detailing and again after export. Preserve the same landmarks across requested detail levels. Keep concept art clearly separate from actual 3D renders.

## Production

1. Inspect the target game, references, neighbouring assets, Blender and engine versions, camera size, units, forward axis, pivot, required poses and expected visible count. For new games use grill-me before production. Stay in chat for advice. Reuse decisions on narrow tasks.
2. Set a silhouette, proportions, palette and detail budget. For a new friendly fantasy design suggest slightly rounded faceted shapes, bright grouped colours and expressive eyes without noses or mouths. Match the chosen game style. See references/production.md for alternatives, topology, original generator recipes, optimisation and source selection.
3. Use Blender Python locally by default. Run trusted scripts in a separate background process, work on copies and keep editable sources. For a chosen design, refine one representative against the approved views before polishing it. Review its front, side, rear and actual game-size views before generating a family. Revise the generator so future variants benefit.
4. Before animation agree on units, local pivots, rest axes, socket names, deformation zones, movable parts, ground plane and any immutable IDs. Keep static pickups simple. For a flexible character create connected topology with deformation loops. Rigid pieces suit armour, jointed creatures and the examples below.
5. Export a clean GLB and verify a fresh engine import. Use references/render.md for offline renders and references/viewer.md for interactive previews of the actual export. Include a gameplay-scale comparison where useful. Keep camera and lighting helpers outside the game mesh. Document material differences, count triangles and surfaces, report verified tests and separate any untested appearance or performance.
6. Deliver the requested assets with reproducible scripts, editable Blender source, GLB, settings and preview as appropriate. For an engine integration request include a wrapper scene and collision checks. Keep generated assets outside this skill.

## Reusable generator

From this skill directory, use a fresh destination and replace the sample path.

    blender -b -t 2 --python-exit-code 1 -P scripts/build.py -- /path/fresh-kit mage golem

Omit trailing names to create all ten. Available IDs are mage, golem, slime, ghost, spider, chest, staff, crystal, tree and sword. Each produces .blend, .glb and .json files. The script resets the dedicated background process for each asset. It refuses existing outputs. Blender 4.3.2 is the reference environment. Confirm equivalent API signatures on other versions. Install no dependency or third-party addon automatically.

## Review
For original models and substantial visual revisions use references/artistic-review.md before detailing. Give the assigned critic the artistic role, compare blind renders against approved references and enforce the visual threshold independently of technical checks. Review the strongest candidate before bulk creation.

Use creator-critic-loop for approved implementation. Only the director delegates. Assigned workers never start another loop. Economy self-reviews. Standard defaults to one creator, a fresh critic, at most one consolidated correction round and a targeted recheck. Use shared Thorough or Gauntlet limits when selected. Group model, rig and preview when one deliverable. Exclude advice and planning from implementation loops. Disclose unavailable independent review.

Give the critic the brief, export, unannotated views, counts and intended camera. Ask them to identify role, facing, equipment, pivot and threatened motion range before reading the author's explanation. Check floating details, material contrast, symmetry, intersections at pose extremes, attachment slips, unnecessary density and silhouette loss at distance. Record view, reproduced fault, consequence and retest. A passed export cannot establish visual quality.
