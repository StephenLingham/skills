---
name: luck-and-rarity
description: Design, simulate and tune luck, rarity, loot tables, drops, chest rewards, rerolls, pity, proc probability and item offers in roguelikes and Godot games. Use for luck builds, probability audits or bad-luck protection.
---
## Implementation review
For authorised implementation use creator-critic-loop under the project mode (default Standard). The top-level director assigns creator and independent critic unless Economy, then handles revisions and rechecks within the shared cap. When invoked directly act as director. Assigned workers only perform their role and never delegate. Planning, advice and read-only evaluation do not start a new loop. Report unavailable independent review explicitly.
Review criterion: Compare expected and observed odds, empty tiers, luck limits and pity resets on replay.

# Balance the reward economy
Read references/research.md for comparative evidence and references/design.md for implementation choices. Separate verified observations, community models and proposed designs. Preserve existing project rules unless asked to redesign.
1. Define what counts as a trial. Trace source → drop → tier → eligible item → offered → picked → triggered. Separate luck, quantity, combat procs and selection bias. Choose one primary intervention. State its player-facing effect and opportunity cost.
2. For compatibility with roguelike-arena-shooter use assets/rarity.json ordered low to high. Adjust weight i by multiplying by (1 + clamp(luck,-50,100)/100)^i then normalise. Mask empty tiers at original indices. Treat alternatives as separate experiments. Document the chosen formula, endpoint caps and order of operations.
3. From this skill directory run python3 scripts/loot.py assets/rarity.json --luck 20 --draws 100000 for raw tier odds. Repeat at -50, 0, 100. Run python3 -B scripts/streaks.py assets/rarity.json --tier Rare --luck 20 --rolls 1 --pity 10 for the long-run rate when opening ten forces Rare+ after nine misses. Vary rolls and disable pity with 0. This second probe models one threshold, independent draws and fixed eligibility only. Do not equate a multi-choice draft with best-of-K.
4. Adapt assets/loot.gd to the project. Run godot --headless --script scripts/test.gd from the skill folder or use an absolute script path. Verify actual drops, duplicate exclusion, save/reload and counter resets in game. Keep reward RNG isolated from spawns.
5. Return odds and dry streaks per source, early versus late luck payback, exceptions, seed and test evidence. Hand the master expected offers and realised picks per minute. Do not tune enemy stats to erase lucky wins.
