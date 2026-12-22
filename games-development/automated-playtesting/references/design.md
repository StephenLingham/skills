# Automated arena playtesting

## Build the adapter

1. Identify a falsifiable claim and observable failure before choosing bots. Example: the boss exit must open once even if the player kills the boss during a phase transition. Pin normal inputs, starting save, reward pool, fixed physics tick rate and the latest known-good build. Keep test writes isolated. Disable public score uploads, purchases and remote services in the test entry path.
2. Parse OS.get_cmdline_user_args() after --. The master contract is --arena-test SEED PROFILE LOADOUT DIFFICULTY. Reject unknown profiles or missing data. Initialise independent streams for layout, spawns, loot and bot actions. Distinguish loadout ID (build) from software revision. Start each case clean. Use a separate soak test for reset and memory issues.
3. Feed an intent provider into the ordinary player controller. Validate costs, cooldowns, reach and line of sight through game systems. Retain a second end-to-end input test for bindings, focus, device switching and UI navigation that the controller seam bypasses.
4. Record exactly one final ARENA line with JSON including integer seed, string bot, build, difficulty, boolean win and nonnegative elapsed game seconds. Include terminal reason, progression, telemetry and trace file paths. Distinguish wall-clock hangs and malformed output from valid game losses. Mark interrupted runs incomplete and exclude them from outcomes, reporting their count separately. Preserve process errors.

## Policy helper

Instantiate preload("res://path/to/bot.gd").new(profile, bot_seed) once per case. On each decision call decide(observation). Supply relative Vector2 offsets in the controller's plane for threat (nearest visible), elite, reward (best visible unvisited reward by value over travel time), escape (walkable direction with best projected clearance). Missing or zero means unavailable. Use a positive range and booleans danger, can_dodge, can_interact, can_fire. Project 3D XZ offsets consistently and transform results to controller coordinates. Include vertical targeting or airborne actions in the project adapter.

Use move and aim as stick vectors. Hold fire across reaction ticks while legal. Pulse dodge and interact once. At 60 physics ticks/s try 30 ticks between beginner decisions and six for others. Keep the schedule pinned across comparisons. Adapt timing against observed players. The helper supplies no navigation, inventory knowledge or future event access. Provide a visible waypoint when no opportunities remain. Do not route to hidden loot.

Call choose(offers) on each new draft with an array of dictionaries. Include usable and comparable normalised marginal damage, survival, mobility and synergy scores. Return value is the zero-based choice, or -1 when no legal option exists. Handle the actual skip or reroll through normal rules. Avoid repeatedly sampling the same menu.

|Profile|Expected divergence|Diagnostic|
|---|---|---|
|beginner|Delayed nearest-target decisions, missed dodges, first usable offer|Inspect latency, low-health response and deaths.|
|aggressive|Prioritise elites, approach attack range and select damage|Measure range uptime and elite encounters.|
|explorer|Seek visible rewards and mobility|Measure discovery gaps and room coverage.|
|defensive|Withdraw and favour survival|Inspect corner trapping and late recovery.|
|optimiser|Trade off nearby rewards and distance, score synergies|Compare predicted and realised payoff. This is a local heuristic.|
|random|Seeded stick directions and legal draft sampling|Find unusual transitions. Extend with rare valid action sequences.|

## Evidence and replay

- Store case metadata, revision, engine, OS, content manifest, tick rate, initial state and named stream seeds. Record input deltas and draft IDs by simulation tick, including held buttons and menu events. Log actor IDs in stable order, quantised positions, health, inventory, boss phase, pending spawns and RNG states periodically and around failures. Encode large integer RNG states as decimal strings when a JSON reader might lose precision.
- First replay recorded intents against the same build, bypassing bot decisions. Locate the first divergent state sample, narrow to a tick and inspect random draws, physics ordering, asynchronous loading and real-time timers. If unstable, report recurrence over attempts. Across revisions, replay the policy with matched starting conditions as well. Identical inputs may become invalid after timing changes.
- For a visual review on a graphics-capable machine, adapt this command to a real instrumented game and a fresh writable path:

      godot --path /project --write-movie /captures/case.avi --fixed-fps 60 --quit-after 600 -- --arena-test 17 explorer starter normal

  This bounds capture to 600 rendered frames. An early stop is a clip, not a completed trial. Match event ticks to frame markers, verify the file, and supply the critic a few seconds before and after each symptom. Do not claim rendered evidence from headless tests. Profile a separate native build on target hardware.

## Coverage and regression gates

- Smoke on each change: launch, move, deal and take damage, open a draft, apply a choice, reach a terminal state and restart. Fail on nonfinite positions, duplicate payouts, state corruption or absent terminal output. For a suspected stall, log sustained movement intent without displacement and no objective progress. Exclude pauses and expected stationary defence before classifying.
- Rotate short scenarios across map, kit, policy, difficulty and progression. Cover legal pairs plus explicit risky triples such as reload × status proc × boss transition. Track tested edges over eligible edges, uncovered IDs and why each was missed. Use separate scenarios for forced events and natural frequency. Add long runs for late waves, restart leakage and rare sequences.
- Reduce failures by replaying the shortest prefix then removing unrelated actions while preserving the symptom. Save an executable regression case, observed versus expected trace, first failure tick, reproduction rate and rendered evidence when relevant. Check that the case fails before the fix and passes after. Keep a rotating held-out seed pool for generalisation.
- Hand completed matched rows and exclusions to game-balancing. Give game-critic unlabelled clips, timestamps and the player brief. Human trials remain necessary for comprehension, discomfort, fairness and desire to replay.
