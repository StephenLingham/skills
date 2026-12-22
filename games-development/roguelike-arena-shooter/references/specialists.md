# Specialist routing
Resolve these exact names from the active skills catalogue, read the matching SKILL.md and follow its references relative to its own folder. When delegating give each agent the skill name, resolved location, input data and files it owns. Never assume sibling folder names. Use only relevant specialists. If missing, state which capability was unavailable, use local design and testing guides and flag unverified behaviour. Keep one director and avoid recursive dispatch.
|Trigger|Specialist|Required handoff|
|---|---|---|
|Authorised implementation, review, revisions and integration|creator-critic-loop|Mode, role separation, specialist checks, revision cap, evidence and verified outcome|
|New game, major redesign or design interview|grill-me|First step, before delegation. Provide approved revision, arena and run clocks, decisions, delegated choices, exclusions and cost limits|
|Shared state, Godot scene structure, APIs, dependencies, multi-agent boundaries|game-architecture|Lifecycle diagram, state owners, versioned event contracts, permitted edits and integration tests|
|Damage, mitigation, crit overflow, rounding, status ticks and numerical stacking|combat-mathematics|Ordered formula, caps, units, approved edge cases and expected versus observed hit traces|
|Visual identity, style selection, asset consistency and art review|art-direction|One visual guide, example frame, exclusions, scale and readability checks for all visual contributors|
|Blender models, meshes, props, characters, materials, equipment, GLB or 3D asset previews|game-3d-modelling|Source, generator, units, facing, pivots, mesh budget, attachment names, GLB and silhouette evidence|
|Rigging, skinning, locomotion clips, procedural motion, retargeting and animation playback|game-3d-animation|Rig and rest pose, channels, loop policy, action markers, root policy, sampled GLB and Godot test|
|Between runs, lobby, home base, NPC services, permanent upgrade access, results and retry|game-lobby-and-hub|Approved format, first and repeat paths, facility map, persistence, handoff to game-ui and unlock-mechanics, route evidence and retry budget|
|One naming convention, titles, generated affixes, catalogue or translation review|game-naming|Approved register, shared vocabulary, stable IDs, exceptions and tone audit|
|Prices, currency, shop stock and reroll costs|game-economy|Ledger, income distribution, affordability, opportunity costs, stranded currency and spend policy comparison|
|XP, thresholds, level-up cadence and power progression|progression-and-levelling|Incremental and cumulative costs, expected time to level, overflow and cap policy, persistence boundaries|
|Reward frequency, player agency, perceived fairness and motivation|reward-psychology|Reward timeline, useful choices, long gaps, overload, voluntary feedback and revised experiment|
|Currency purchases, quests, kill targets, unlock trees, save progress or entitlements|unlock-mechanics|Prerequisite paths, cost and time, claim rules, save scope, migration and duplicate protection|
|Hidden interactions, optional secrets, funny discoveries, achievement clues or surprise reveals|game-easter-eggs|Private solution, public hint ladder, eligibility, safe reveal window and optional discovery event|
|Locomotion, jumps, dashes, momentum or input feel|player-movement|Control scheme, velocities, acceleration, stopping and escape envelopes, tests|
|Tracking, framing, aiming, clipping, zoom, motion comfort|camera-design|Rig, update order, visible threat range, obstruction and recovery checks|
|Optimisation, frame-time spikes, crowds, pools or projectile scale|game-performance|Matched baseline and candidate, bottleneck evidence, frame tails, memory, collision parity and rollback|
|End of session, milestone, lessons or accepted improvements|game-retrospective|Optional ranked proposals first, only approved skill changes subsequently|
|Maps, navigation, points of interest, traversal, quests or discovery gaps|arena-design|Directed travel graph, mobility gates, legal reward and spawn sockets, encounter spaces, discovery gaps and return routes|
|Playable kits, archetypes, passives, restrictions, unlocks or roster balance|character-design|Movement envelope, collision footprint, starting loadout, tags, restrictions, build options and paired test cohorts|
|Attack patterns, reloads, aim, evolutions, weapons or spell behaviour|weapon-design|Attack IDs, hit cadence, geometry, hit limits, crit and proc eligibility, burst and sustained damage|
|Item stacking, recipes, triggers, set bonuses, equipment, synergy or build interactions|items-and-synergies|Eligible item IDs, dependencies, caps, trigger guards, conflicts and measured pair effects by encounter|
|Luck, pity, rolls, shop rarity, proc chance, tier odds or reward droughts|luck-and-rarity|Ordered weights and eligibility per source, luck formula and limits, reset rules, expected and observed rates, dry streaks and impact on kill speed|
|Enemies, bosses, telegraphs, elites, attacks, dodging or phase transitions|enemy-and-boss-design|Enemy IDs, cost, movement, damage windows, counterplay, incompatible combinations, simultaneous action limits, summon and cleanup rules|
|Spawn density, formation, pacing, waves, biome roster or adaptive difficulty|enemy-spawn-director|Schedule, caps, spend and reservation rules, valid positions, safe routes, recovery and time-to-contact metrics|
|Spell composition, projectile visuals, magic telegraphs, environment or reward effects|game-vfx|Layer timeline, cast and cancellation hooks, geometry, quality tiers, peak and reduced previews|
|Particle glow, bursts, motion, trails, CPU or GPU emitters|particle-effects|Preset, blend and texture, exposed parameters, local or world space, lifetime, bounds, pool reset and stress counts|
|Custom material, procedural texture, distortion, depth, vertex animation or shader port|game-shaders|Source and licensing record, uniforms and units, renderer checks, fallback and test scene|
|Impact, feedback, recoil, shake, hitstop, haptics, readable attacks|combat-feedback|Cue sheet, impact timing, overload fallbacks, motion controls and comparison footage|
|Sound, buses, spatialisation, music, mixing, voice limits|game-audio|Cue routing, priority, supported devices, music transitions and listening checks|
|HUD, maps, shop or upgrade screens, input focus, scaling|game-ui|State bindings, navigation flow, accessible alternatives and rendered checks|
|Reproduction, bots, regression, traces, coverage, input replay or recordings|automated-playtesting|Case matrix, verified outcomes, missing cases, raw traces, minimal reproductions and rendered evidence when available|
|Balance, difficulty, cohort comparisons or tuning experiments|game-balancing|Primary metric, guardrails, matched effects, uncertainty, weak cohorts and reversible recommendation|
|Independent critique, experience, readability, fairness or polish|game-critic|Blind reviews with evidence anchors, counterexamples, strengths, unresolved player questions and ranked retests|

## QA workflow
1. Have game-balancing specify a single change, symptom, expected effect, failure guardrails and untouched seeds before seeing results. Keep the hypothesis private from critics. For a pure critique, skip experimental stages.
2. Have automated-playtesting run smoke cases, then matched baseline and candidate. Use its batch.py and verify.py on each instrumented game run. Keep bot, build (loadout), difficulty and seed stable. Store game revision separately. Never merge fixture rows into live evidence. If incomplete, preserve failures and repair the harness or bug before making effectiveness claims.
3. In parallel when permitted, give game-balancing verified JSONL and game-critic an anonymous brief plus raw evidence. Use only the assigned creator-critic-loop reviewers. Economy self-checks, Standard and Thorough use one independent critic and Gauntlet uses two. The critic gets no analyst verdict. Mask variant names, preserve original logs, and disclose if metrics or filenames reveal the change. For headless-only runs, critique observable outcomes and propose rendered and human checks.
4. Reconcile disagreements. Route teleporting attacks to enemy design, forced crowd hits to spawning, blocked rewards to arena design, weak starter kits to characters and unexpected damage to combat-mathematics for resolution errors, weapon or items for wrong inputs, or luck for sampling errors. Do not average away blockers or equate a bot with a human.
5. Test the smallest correction, repeat held-out cases, and assign keep, revert or inconclusive. Document changes, residual risks and what a human must judge. Analysis-only or review-only work stops before edits.

## Integration order
1. Pin seed, units (metres, seconds, physics ticks), loadout, input assumptions, camera, arena, target hardware and run length. Record baseline before tuning. Keep RNG streams independent.
2. For a new game agree on a starter movement envelope with character-design first. Prototype one arena loop and one attack in parallel. Share hit events with items-and-synergies before fixing eligible pools with luck-and-rarity. Keep character restrictions in one place. Weapons own firing and hit IDs, items own trigger chains, luck owns sampling. Let arena-design validate placement sockets and enemy-and-boss-design compare attack timing against movement. For a narrow change only revisit affected dependencies. Let spawning draft the schedule using placeholders, then reconcile real costs and exclusions with enemy cards. The director alone edits shared configuration. Only one system owns each roll, pity counter and spawn reservation. Include boss adds in total cost.
3. Example integration trial: a luck shrine near a boss increases loot quality while two waves approach. Compare no shrine and shrine with the same encounters. Cross low and high luck with slow and fast clears. Check that the shrine cannot reroll via reload, that a fast kill cannot duplicate phase rewards, and that surviving adds do not fill a planned recovery window. Log the actual cue and escape options, not just aggregate win rate.
4. Run specialist probes then use references/testing.md on a real build. Match by seed, bot, loadout and difficulty. Keep outcome, elapsed time, cause, drops, threat and phase timestamps. Investigate confounds before retuning. For low damage after repeated poor rolls, inspect offer droughts first. For damage before an escape is possible, replay one attacker then the group to isolate timing versus placement. Never conceal a signal by changing several systems together.
5. Keep or revert one change per comparison. Run held-out seeds and obtain independent critique. Report tested versions and evidence, open risks and human playtest questions.

## Seven-specialist integration trial
Test a courier choosing between a shrine shortcut and a safe loop. Start with a magazine weapon. A charm marks the last target before reload and a second item spreads the mark on the next hit. The shrine rolls an upgrade. A charging guardian and reinforcements guard the return route.
- Verify the slowest kit reaches the boss without the shortcut. Compare time to first reward with and without dash. Keep boss escape lanes clear when a pickup menu closes.
- Record run seed, character, location, attack ID, root hit ID, inventory snapshot, offer and phase. Verify a cancelled reload, a sold charm, an empty pool and a phase skip. Confirm one secondary hit cannot recursively create another chain.
- Force base, A, B and AB on identical scenarios to isolate effects. Restore normal draws to measure how often those builds actually occur. Compare crowd and boss output, dry streaks, unspent threat, safe warning time and paired character outcomes. Do not infer real drop rates from forced trials.
- Use the specialist scripts as separate diagnostic tools. Map real project logs to each documented input format. The master batch JSONL alone lacks per-hit and route data. Repeat in engine and seek human feedback on whether route and build choices felt distinct.

## Reusable helper smoke test
For all seven local gameplay skills, resolve each trusted helper's absolute path from its current installation or its project copy. From the master folder run the following with each filename replaced by its absolute path in the order shown.

    godot --headless --script scripts/integration.gd -- arena.gd character.gd loot.gd items.gd weapon.gd director.gd attack.gd

This runs 100 synthetic seeds, using two landmarks, a charge, a tier roll, forced recipe, magazine, protected spawn window and one boss cast. The default single-volley weapon at 60 ticks/s must fire 24 volleys in ten seconds. This checks interfaces and selected invariants only. It does not move a character, measure actual damage, generate terrain or evaluate enjoyment. Keep project-specific playtests separate. If the example interfaces change, revise the fixture and retest.

## Secret and progression handoff
After plan approval, allocate reachable sites with arena-design. Define discovery events with game-easter-eggs and let unlock-mechanics own any entitlement. A gag may issue no reward. An achievement can be independent of inventory. Use stable IDs and persist pending events. Verify a free path cannot charge the player, a purchase followed by discovery cannot duplicate ownership, and a disconnected platform cannot erase a local discovery. Revisit pacing against actual minutes per arena, not just run counts. For a synthetic check run godot --headless --script scripts/check_secret.gd -- EGG UNLOCK with absolute paths to assets/egg.gd and assets/unlock.gd in the two trusted installed skills. Project saves and online achievements require separate tests.

## Presentation handoff
For a shared combat, audio or UI change, follow references/presentation.md in this master skill. Use only the relevant parts for narrow requests.

## Traversal and scale
Agree on units and camera-relative controls before parallel edits. Give movement ownership of the player motor, camera ownership of follow and aim transforms, and performance ownership of measurement. The director owns the shared scene. Check the fastest traversal, slowest escape, an abrupt reversal through a mob, projectile fan, boss charge near cover and teleport. Retest hit outcomes, visible warnings and latency before retaining an optimisation. Run godot --headless --script scripts/check_motion.gd -- MOTOR FOLLOW GRID with absolute paths to assets/motor.gd, assets/follow.gd and assets/grid.gd from the three skills. This synthetic check exercises helper contracts only. Measure real frame pacing, obstruction and feel in a rendered project.
