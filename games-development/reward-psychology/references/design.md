# Reward design workshop

## 1. State the experience
Choose one player-facing goal for each beat. A player might notice progress, earn mastery, discover an unexpected interaction, express a playstyle, help a teammate or leave satisfied. Describe what they can do before and after. If the scene is already rewarding through movement or survival, allow quiet time. Avoid adding a popup simply to raise an event count.

Map the chain from an optional goal through an observable clue, the player's action, acknowledgement, reward delivery, a chance to use it and a natural stopping point. Ask what the player gave up. A shrine fork trades route time against information, whereas a quest trades a temporary restriction against later flexibility.

## 2. Separate decisions from decoration
- Treat coins, sparks and XP fragments as small acknowledgements. Aggregate rapid repeats in spatial and audio budgets. Use combat-feedback, game-audio and game-ui to preserve hazard cues, readable totals and a reduced-motion alternative. Feedback should reflect the actual value received.
- Make contrasting offers predictable enough to compare. A narrow piercing shot helps line up a corridor, while a short orbit helps recover when surrounded. Show behaviour, limitations and current build interactions in the chosen naming voice. Three different names for equivalent bonuses may still offer one path. Allow a useful fallback when every choice is capped.
- Reserve longer reveals for a safe interval. If a level, chest and quest complete together, queue them by urgency and combine notices. Never silently lose a grant. If the player wins a major upgrade just before the arena ends, offer a use window, carryover or a meaningful recap consistent with the approved rules.
- Let progression-and-levelling own thresholds, game-economy own prices, luck-and-rarity own sampling and unlock-mechanics own durable entitlements. This skill assesses perceived choice, surprise, clarity and interruption. Keep random rewards optional, disclose relevant odds, bound droughts for build-critical items, and preserve a reliable route to essential content. Avoid false scarcity, deceptive near misses, paid relief from engineered frustration, streak loss or penalties for taking breaks.

## 3. Prototype a timeline
For a five-minute arena, trial an early visible upgrade, a mid-run route fork and a late mastery challenge with time to use the payoff. For twenty minutes, vary objectives and let players redirect a build. Avoid quadrupling the number of modal interruptions. Compare the same total expected power and resource cost while changing one feature, for example spacing between upgrades. Check beginner, explorer and fast-clear routes separately. A long gap during enjoyable boss play can be intentional.

## 4. Collect meaningful evidence
In Godot, subscribe to confirmed grant and draft events and log one row per event from an authoritative unpaused gameplay clock. Deduplicate by event ID upstream. Track time spent in modal screens separately in wall seconds. Do not log player names or private text. Use the sample CSV header exactly.

|Field|Contract|
|---|---|
|run|Unique pseudonymous run ID, including retries|
|phase|Unique segment within run, e.g. wave_02. Each phase must begin with start and finish with end. Do not overlap segments or reuse phase IDs.|
|seconds|Nondecreasing active elapsed seconds since run start. Each phase has exactly one start then one end and cannot overlap other phases.|
|event|start, end, pickup, offer or grant. A grant is a consequential benefit received. An offer counts once when shown, regardless of acceptance. A pickup is a minor acknowledgement.|
|options|Number shown for an offer, zero otherwise|
|distinct|Manually classified distinct legal paths at that state, no larger than options. Include a skip only if it has a genuine consequence. Zero outside offers.|

Run python3 scripts/rewards.py assets/sample.csv --cluster 5 from this skill. The threshold is illustrative. Close pairs count consecutive grants with gaps at or below that threshold. The longest gap includes phase edges. Each phase row also repeats run_longest_gap_including_edges_s, calculated from the first phase start to the last phase end across all grants in a run. Deduplicate by run before summarising this field. Cover all active time, as unlogged intervals count toward the gap. If no grant occurs this is the entire phase and first-grant time is null. The median excludes edge gaps. Missing or malformed cases must be investigated. Keep deaths and clears in separate cohorts when comparing exposure. Use these outputs to select clips for review. The analyser cannot determine whether a player felt agency or enjoyed the encounter.

## 5. Validate with players
Counterbalance variant order and allow stopping without penalty. After an unaided run ask what changed, what alternatives they considered, when they felt interrupted and where they would have stopped. Observe whether new options were tried, how long the first use took, and whether a missed opportunity was understood. Compare responses with event traces. Report opportunities, accepted rewards and meaningful use separately. If more rewards increase interruption without improving comprehension or enjoyment, revert or simplify. Give game-critic blinded clips and game-balancing the matched conditions and side effects. Include held-out layouts, a poor-roll run, full inventory, paused play, simultaneous outcomes and offline resume in regression coverage.
