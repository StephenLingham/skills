# Motion and rigging playbook

## Pick the rig
- Rigid objects. Use a hinge for a lid and a single pivot for a rotating crystal. For a swarm, compare instanced vertex motion against per-instance skeletons. The examples use a common skeletal pipeline even for simple props to demonstrate export. Prefer cheaper transforms for large prop populations.
- Segmented figures. Fit pivots at joints and assign each complete segment to one bone. Keep sockets parented to the hand. Test clearance under the strongest pose. Use overlapping joint caps only where the style permits.
- Continuous anatomy. Start from an intentional neutral pose with fingers clear, feet level and elbows and knees slightly bent. Place pelvis, spine, scapula, shoulder, elbow, wrist, hip, knee, ankle and toe landmarks from multiple views. Choose consistent bone roll. Validate normalised weights, isolated limbs, symmetry and twist deformation at extremes. Limit influences according to the runtime target. Inspect shoulders and hips during combined rotation. Use twist helpers or correctives when needed. Never apply the rigid example to a continuous skinned character without adapting it.
- Authoring. Use edit mode for bone construction, exit before accessing pose bones and discard old edit references. Separate deform bones from IK controls and poles. Set explicit chain lengths, plant hands or feet with IK and animate free arcs with FK. Match transforms at switching frames. Bake evaluated constrained poses onto export bones. Inspect exported playback after removing control dependence.

## Plan motion
Create a clip sheet with name, opening state, duration, contact or release frames, interruptible range, closing state, loop, root displacement, equipment socket and optional cue. Work in seconds, fix FPS before keyframing and match engine tick quantisation. Use anticipation to show intent, a quick change of spacing through impact and an offset return for cloth or accessories. Stage the silhouette before adding detail. Keep per-part volume and appeal through squash, turns and exaggerated poses. Separate heavy acceleration from rapid light movement. Compare against an approved reference from the player's camera.

|Family|Candidate clips|Specific checks|
|---|---|---|
|Travel|Idle, start, walk, run, sprint, strafe, reverse, turn, jump, fall, land, dash, roll|Align footfall phases between blends, prevent duplicated movement, keep stance feet fixed in world space|
|Combat|Aim, draw, charge, channel, release, melee combo, block, recoil, stagger, knockback, death|Preserve reaction window and hand grip, test cancellation just before and after contact|
|Character|Wave, celebrate, rest, dance, talk through gesture, open chest|Use asymmetry and secondary motion without impairing restart or control|
|Creatures|Spider gait, hovering ghost, bouncing slime, tail waves, wing beats|Offset leg pairs, preserve support polygon, vary wing and body phases. Solve uneven-ground reaches from raycast contacts with joint limits.|

For travel use in-place cycles with motor-driven displacement by default. Derive nominal speed from distance travelled during stance divided by stance duration. Compare planted heel or toe position in world space across samples, including turns. Set tolerance relative to foot length before review. Slow a cycle or shorten its stride for a slow character. At larger differences switch to another gait. For authored vaults or lunges extract the root delta once, resolve it through the movement controller, and prevent a second visual displacement. For additive recoil establish a reference pose and filter upper-body tracks. For a ragdoll handoff align bodies and velocities on transition, prevent duplicate hits and budget active simulations. For distant characters test animation throttling, baked vertex animation, conservative bounds and event continuity while off screen.

## Example contract
The generator expects Blender 4.3-style glTF options, one neutral scene per model, metres, Z up, facing −Y. Empty Root is at the world origin. Direct child empties define pivots in the resting pose. Each holds only its own mesh pieces, with modifiers applied, identity group rotations and no existing weights, armatures, extra actions or loose objects. Parent the mesh to the proper part before using this pipeline. Use trusted files only. Check the installed exporter's RNA for other versions and test changes on a copy.

|Model|Pivot groups|Generated clips at 30 frames per second|
|---|---|---|
|mage|Body, Head, Arm.L/R, Leg.L/R|Idle 90, Walk 30, Cast 39 intervals with release at frame 21|
|golem|Same groups, wider grips|Idle 108, Walk 48, Slam 54 with emphasis at frame 30|
|slime|Body at floor|Bounce 30, volume-preserving squash|
|ghost|Body, Arm.L/R|Hover 90, delayed arm swing|
|spider|Body, Leg.L0 through Leg.L3 and mirrored R groups|Skitter 21, alternating lift|
|chest|Base, Lid at rear hinge|Open 30, overshoot and settle|
|crystal|Body at centre|Float 120, continuous spin|
|tree|Body at base|Sway 120, wind motion|

Names use Arm.L and Arm.R, likewise for legs. Place Grip.L and Grip.R at the palm for this kit. Refit if proportions change. Check actual bone names after import because engines can rename punctuation. These short stylised rigs require custom profiles and are unsuitable for automatic full humanoid mapping. Each action spans frame zero to the named interval inclusively. Exclude the duplicate endpoint when producing a looping image sequence. Action names have no automatic loop suffix. Use the exported JSON loop flag when setting Godot playback. Nonloops are Cast, Slam and Open. Do not replay a contact event when returning from a blend. The contact entries describe the strongest visual beat, independent of hit detection. Walk and Skitter are in-place visual cycles without an actual character controller or ground IK. In Blender select stored actions in the Action Editor and change the scene end to the selected interval. Each output JSON describes animation only. Keep the modelling manifest separately.

## Verification and sources
Reject missing skins, empty tracks, nonfinite samples, wrong clip durations or an action activating on another asset. Compare the first and last poses of loops, accounting for equivalent opposite quaternion signs. Inspect the boundary velocity in consecutive samples. Check a second rig using the same attachment and compare sockets before and after import. Preserve a regression capture of the worst pose. Check character readability in crowds. Make the smallest targeted correction and replay.

- [Blender bone API](https://docs.blender.org/api/current/info_gotchas_armatures_and_bones.html) explains edit, data and pose bone lifetimes.
- [Blender glTF](https://docs.blender.org/manual/en/latest/addons/import_export/scene_gltf2.html) covers actions, tracks and baking. This example exports single-armature actions without NLA dependency.
- [Blender IK](https://docs.blender.org/manual/en/latest/animation/constraints/tracking/ik_solver.html) and [Blender Studio animation fundamentals](https://studio.blender.org/training/animation-fundamentals/) offer control and motion studies.
- [Godot retargeting](https://docs.godotengine.org/en/stable/tutorials/assets_pipeline/retargeting_3d_skeletons.html) covers BoneMap, rest orientation and custom skeleton profiles. [AnimationTree](https://docs.godotengine.org/en/stable/tutorials/animation/animation_tree.html) covers blends, transitions and root motion.
- Optional alternatives include [Mixamo humanoid rigging](https://helpx.adobe.com/creative-cloud/help/mixamo-rigging-animation.html), [Cartwheel](https://getcartwheel.com/) and [Cascadeur](https://cascadeur.com/). Check supported inputs, export costs, privacy, licensing and redistribution rights before selection. Use only after the user authorises any service, upload and cost. Keep local Blender Python available throughout.
