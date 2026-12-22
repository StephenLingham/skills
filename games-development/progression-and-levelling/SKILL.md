---
name: progression-and-levelling
description: Design and test XP curves, level thresholds, level-up cadence, perk drafts, power spikes, catch-up, overflow and run versus profile progression in Godot roguelikes.
---
# Plan upgrades against the clock
For new games use grill-me before development. Respect plan approval. For design or critique only stay within scope. Consult references/research.md for sources and limits and references/design.md for application. Run commands from this folder. Use game-naming for any player-facing names under the approved single tone.
1. Start with the approved arena and total run length. Mark a first useful choice, build identity, evolution and final opportunity to use the upgrade. Distinguish level count from choices and raw power. Separate XP deposited, earned, collected and spent.
2. Run python3 -B scripts/test_curve.py and python3 -B scripts/curve.py assets/sample.json. Compare --minutes 5 and --minutes 20 and vary --rate-scale 0.75. For each project use a copy with plausible income phases. State which inputs are hypothetical and report unachieved milestones.
3. Define costs for the next level and cumulative thresholds explicitly. Specify multi-level awards, menu queue, death, overflow, cap, reset, co-op and persistent unlock boundaries. Keep simulations independent of UI speed. Send level timing to game-economy and reward-psychology, and observed power to enemy-spawn-director. Avoid cancelling successful builds through automatic scaling.
4. Deliver milestone timings, costs, choices and exception handling. Validate against matched Godot traces, including low collection, missed events and early deaths.

## Implementation review
Use creator-critic-loop with the project's selected mode, default Standard. The top-level director assigns a creator and separate independent critic for Standard or higher, consolidates findings and verifies corrections within the mode budget. Economy uses labelled self-review. Assigned workers never delegate or start another loop. If independence is unavailable disclose the limitation.
Verify off-by-one thresholds, overflow, zero income, progression during pauses, repeat grants after load and timing in short and long arenas.
