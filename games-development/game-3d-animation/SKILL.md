---
name: game-3d-animation
description: Rig, skin, animate, retarget and review three-dimensional game characters, creatures, props or weapons in Blender Python and Godot. Use for walk cycles, casting and attacks, procedural motion, animation blending, skeletons, attachment sockets, GLB exports, foot sliding or animation import faults.
---
# Animate a game asset

1. For a new game or costly redesign use grill-me before production. Reuse the approved visual guide and decisions. Check the source model, editable rig, permitted use, camera, scale, contact times, motion style, unit and forward axis, target engine and expected crowd. For advice provide only design guidance. Work from copies and avoid external uploads, paid tools and third-party dependencies without approval.
2. Choose the smallest appropriate setup using references/motion.md. Use Blender Python for repeatable rigging and keyframes. Keep an existing compatible rig. Request joint clearance, pivots or topology repairs from game-3d-modelling. Own deformation, bones, clips and animation transitions. player-movement owns physical motion. Weapon and enemy systems define attack states, gameplay timing and hit windows. Communicate socket names and phase times to game-vfx and combat-feedback. Leave damage authoritative even if animation playback is skipped.
3. Build one representative loop and one action before expanding the library. Save an editable source, a game export and a manifest of names, durations, loop policy, contact events, root policy and assumptions. Supply the generating script. Keep static equipment separate when several characters share it.
4. Inspect the actual export in motion. Use the modelling viewer when available and references/godot.md for Godot import, playback, automated checks and crowd tests. Review a full loop at speed, quarter speed through contact and a transition at gameplay distance. Test interruption and recovery. Report exactly what was seen, simulated, measured or untested.

## Reproducible example
Use the trusted example generators in separate Blender processes. Resolve game-3d-modelling from the installed catalogue. Choose fresh absolute paths for MODELS and ANIMATED. Run the first command from its folder and the second from this folder. Keep temporary imports outside the skill.

    blender -b --factory-startup -t 2 --python-exit-code 1 -P scripts/build.py -- MODELS
    blender -b --factory-startup -t 2 --python-exit-code 1 -P scripts/animate.py -- MODELS ANIMATED

Append space-separated asset IDs after ANIMATED for a subset. Use a fresh output directory. Existing outputs are protected. Use the original static staff and sword with the eight animated exports. Read references/motion.md for group and rest-pose assumptions before adapting this template. The example only handles this specific segmented kit. For arbitrary meshes inspect and fit the rig first.

## Creator and critic
Read references/artistic-motion.md before developing an original movement or revising animation appeal. Assess artistry separately from rig integrity and request specific visual changes even when export tests pass.
For approved production follow creator-critic-loop. Only the director delegates. Assigned workers never recursively delegate. Default Standard uses a creator and fresh independent critic, one consolidated revision and targeted recheck. Honour Economy self-review and the shared limits for Thorough or Gauntlet. Group an integrated model and motion pass where appropriate. Keep advice outside implementation loops. Provide the critic with the brief, unlabelled comparison clips, frame ranges, gameplay events and raw test data. Require timestamped evidence on foot contact, weight, arcs, mesh distortion, grip, readability and loop or transition pops. Recheck the same camera and frames after a fix. Preserve the original and disclose missing independence or missing rendered evidence.
