---
name: character-design
description: Design playable character kits and roster balance for roguelikes, arena shooters and Godot games. Use for starting weapons, passives, tradeoffs, movement, archetypes, unlocks, combat silhouettes and build diversity.
---
## Implementation review
For authorised implementation use creator-critic-loop under the project mode (default Standard). The top-level director assigns creator and independent critic unless Economy, then handles revisions and rechecks within the shared cap. When invoked directly act as director. Assigned workers only perform their role and never delegate. Planning, advice and read-only evaluation do not start a new loop. Report unavailable independent review explicitly.
Review criterion: Check starter viability, passive reset, legal loadouts and mobility tradeoffs on matched scenarios.

# Design a playable identity
Use references/research.md for comparative evidence and references/design.md for practical design. Use available art skills for requested artwork. Work from this directory for commands.
1. Define a player verb, visual silhouette, starting attack, passive, tradeoff, skill ceiling and a decision that changes within the first minute. Test the fantasy with placeholder art. Compare characters on movement, range, resource, defence and risk. Avoid forcing one mandatory item.
2. Document speed, acceleration, collision radius, jump/dash, health, recovery, tags, restrictions, starting inventory and unlock. Provide two viable builds plus a bad-roll route. Share the movement envelope with arena and enemy designers and kit tags with weapon and item designers.
3. Adapt assets/character.gd. Run godot --headless --script scripts/test.gd. Check resets, save migration, stacking order, input accessibility, visibility at crowd density, starter survival and no-dash routes.
4. Run python3 scripts/roster.py assets/example.csv on synthetic outcomes then project results. Include one row per character and unique seed, arena, loadout, difficulty and policy tuple. Include player ID or progression state in policy when relevant. It compares paired win rates by arena and reports missing matches. Compare legal shared kits first, then separately test best native builds. Where kits cannot be shared, label the comparison as whole-package performance. Never infer a tier list from unmatched or tiny samples.
5. Return character cards, visual and animation cues, build paths, unlocks, scenario-specific weaknesses, measured gaps and next experiment. Distinguish mastery effects from raw power before changing stats.
