# Design stages
For each stage supply a player decision, data to tune, interaction with another system, failure case and reproducible check. Scale counts to scope.
## 1 Arena
Measure distances in seconds at base movement speed. Start with a loop, a risky shortcut and three distinguishable landmarks. Place fixed navigation anchors and seeded sockets for shops, shrines, mimics, caches, challenges and portals. Offer visible competing goals from spawn. Give high ground more information and multiple exits. Test camera obstruction, enemy paths, edge camping, unreachable loot and spawn safety across seeds. In 2D use sightlines and lane widths. Mark discovered rewards, altitude, spent locations and pinned goals on map and minimap. Leave secret clues in the world.
Measure longest empty stretch, unique regions visited, backtracking and time between meaningful choices. Try 20–40 seconds between discoveries as a hypothesis. Compare explorer and stationary strategies for reward per minute and survival.
## 2 Items
Draft a small matrix of attack, defence, movement and economy items. For each record ID, tags, trigger, magnitude, cooldown, cap, exclusions, rarity and feedback. Include a common enabler and two distinct payoffs per build. Test zero stacks, cap and chained effects. See loot.md.
## 3 Characters
Define starting kit, passive, drawback, movement and two viable builds. Compare a mobile collector, a stationary caster and a fragile summoner using the same seeds. Verify each changes routing or upgrade priorities.
## 4 Weapons
Specify targeting, range, windup, damage, cadence, reload, piercing, area, element and evolution. Compare single-target and crowd output including downtime, misses and overkill. Try frost creating brittle targets and wind shattering them. Guarantee each component works alone. Test against a dummy and a moving pack.
## 5 Enemies and bosses
Give each role a readable cue and counter. Mix swarms, blockers, flankers, artillery, buffers and elites using a threat budget. Reserve escape lanes, cap simultaneous area denial and telegraph offscreen threats. Teach boss moves separately before combining them. Test slowest character without rare gear.
## 6 Progression and economy
Plot XP per minute, level costs, shop income and sinks together. Offer an early choice, escalating pressure, recovery windows and a final test. Compare fresh and established saves. Prefer unlocks that expand strategies. Keep a viable starter pool after unlock dilution.
## 7 Quests and secrets
Use clue → optional risk → payoff → visible completion. Example: follow reversed shadows to ring two bells, opening a vault while attracting a guardian. Hide a tiny conducting moth under the third bell as an Easter egg. Track run and permanent flags separately. Test missed events, duplicate triggers and impossible combinations. Avoid mandatory backtracking.
## 8 Presentation
Test movement, impacts, pickup sounds, rarity silhouettes and enemy tells with peak effects. Reserve high contrast for threats. Offer reduced shake, flashes and damage text, remapping and redundant non-colour cues. Compare muted and full-audio runs. Verify HUD, restart and controller focus.
