# Review at play scale

## Example direction
For a windswept paper harbour, use broad folded planes, matte surfaces and slate ground. Give the hero a light split sail visible above crowds, hostile strikes a dark sawtooth rim with a bright centre, friendly wind trails thin broken curves and treasure a bobbing diamond. Repeat the fold motif on menu corners. A snow biome may change the ground value but must preserve the hero's outline. If a treasure burst hides an incoming strike, simplify the burst before increasing every other effect.

## Checks
Use the same build, seed, camera path and viewport for before and after captures. Change one variable at a time.

|Condition|Question and evidence|
|---|---|
|Spawn, far zoom and smallest display|Can an observer locate the player and separate enemy classes from their silhouettes? Record confusions at native display size.|
|Peak enemy density, attack plus loot burst|Can an observer locate the hazard and an escape route before impact? Mark the frame. Compare against collision overlays afterwards.|
|Darkest and brightest terrain, colour removed, reduced effects|Do lethal and beneficial objects retain distinct shapes? Check each state with muted audio. Greyscale is a diagnostic only.|
|Low quality and alternate renderer|Do important markers survive disabled glow, shadows and particles? Check on target hardware or mark it unverified.|
|HUD, loadout and hub|Can the player recognise the same item across icon, world and menu? Is focus visible without hue?|
|Second skin or biome|Does novelty preserve role identity? Compare silhouettes and key motifs side by side.|

For overlapping translucent spells, replay the same hazard with friendly particles hidden, then restore layers individually. Check depth sorting at near and far camera positions. Reduce coverage or use a distinct outline before changing gameplay timing. Agree the minimum visible warning interval and acceptable identification errors with enemy design before testing. Measure from the first legible frame to impact and record missed cues as well as successes.

For Godot 3D record the active camera's environment and exposure overrides. Compare in-game output with editor previews. Check fog, glow and tonemapping on the busiest scene. For 2D inspect imported textures at actual zoom for halos, compression, scaling and shimmer. Inspect the motion clip as well as stills. Request automated-playtesting captures through the director. A static mockup cannot establish reaction time, accessibility or frame rate. Confirm comprehension with representative players when possible.

Prioritise missed lethal cues and misidentified actions over decorative inconsistency. Retest the failing view and a contrasting scene. Keep unverified items open. Example finding — at 00:12 the pale warning vanished on snow. Retain a dark outer rim and replay on snow and slate with glow disabled.

## Primary references
- [Riot Games, Clarity in League](https://www.leagueoflegends.com/en-us/news/dev/clarity-in-league/) discusses silhouette, visual importance and hitbox alignment. Apply these questions to competing arena effects.
- [Microsoft, Xbox Accessibility Guideline 103](https://learn.microsoft.com/en-us/gaming/accessibility/xbox-accessibility-guidelines/103) explains complementary sensory channels. Pair important information with alternatives to colour or sound alone.
- [Godot, Environment and post-processing](https://docs.godotengine.org/en/stable/tutorials/3d/environment_and_post_processing.html) documents environment and camera settings. Check the project's actual engine version.
- [Godot, Importing images](https://docs.godotengine.org/en/stable/tutorials/assets_pipeline/importing_images.html) covers import choices and texture handling. Test under the intended usage and scale.

The example, review sequence and pass criteria are design recommendations. Adjust them to the approved project.
