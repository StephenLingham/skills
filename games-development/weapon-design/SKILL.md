---
name: weapon-design
description: Design, prototype and balance game weapons, spells, auto-attacks, projectiles, melee, targeting, reloads, evolutions, attack timing and damage per second for Godot arena shooters and roguelikes.
---
## Implementation review
For authorised implementation use creator-critic-loop under the project mode (default Standard). The top-level director assigns creator and independent critic unless Economy, then handles revisions and rechecks within the shared cap. When invoked directly act as director. Assigned workers only perform their role and never delegate. Planning, advice and read-only evaluation do not start a new loop. Report unavailable independent review explicitly.
Review criterion: Compare logged hit IDs, cadence, reload boundaries and effective damage in single-target and crowd cases.

# Design a distinct attack
Use references/research.md for reference comparisons and references/design.md for implementation. Keep original silhouettes, patterns and effects. Run commands from this folder.
1. Specify the positional decision and intended weakness. Record attack ID, input, target priority and tie break, windup, lock, active frames, cooldown, resource, range, hit shape, line of sight, pierce, target cap, per-target interval, crit rules, damage tags and proc eligibility.
2. Compare starter, mid-run and evolved behaviour in a duel, dense pack, pursuit and obstructed lane. Give alternative upgrades different geometry or rhythm. Coordinate firing events with items-and-synergies and confirm accessibility for intended characters.
3. Use python3 scripts/cadence.py --help and python3 scripts/cadence.py --window 10 to estimate a magazine weapon. First volley at zero, window excludes its endpoint. Reload replaces the final cooldown and takes at least one shot interval. Rate is volleys per second. Accuracy is expected fraction of pellets landing. This probe excludes windup, downtime while moving, overkill, splash and triggered effects. Match the game's timing model before comparing results.
4. Adapt assets/weapon.gd. Run godot --headless --script scripts/test.gd. Check actual timestamps, projectile lifetime, pooled reset, swept collision, aim loss, low frame rate, pause, upgrades during reload and no available targets. Compare analytical output with hit logs. Count actual damage capped by remaining health separately.
5. Return attack cards, upgrade forks, cue and VFX budget, burst and sustained performance, confidence and tuning proposals. Send event contracts to items and measured kill speeds to the director.
