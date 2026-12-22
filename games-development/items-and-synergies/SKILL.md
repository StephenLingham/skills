---
name: items-and-synergies
description: Design and audit roguelike items, inventories, build combinations, recipes, stacking, triggered effects, status interactions and synergy balance. Use for Godot arena shooters or other games with interacting upgrades.
---
## Implementation review
For authorised implementation use creator-critic-loop under the project mode (default Standard). The top-level director assigns creator and independent critic unless Economy, then handles revisions and rechecks within the shared cap. When invoked directly act as director. Assigned workers only perform their role and never delegate. Planning, advice and read-only evaluation do not start a new loop. Report unavailable independent review explicitly.
Review criterion: Test trigger cycles, duplicate events, stack limits, recipe atomicity and matched pair effects.

# Design meaningful combinations
Use references/research.md for comparative evidence and references/design.md for implementation. Choose an original interaction tied to a player decision. Preserve existing project rules. Work from the skill directory for commands.
1. Record ID, tags, slot, base utility, input event, conditions, output, stack rule, limits, exclusions and feedback. Give each enabler multiple payoffs and each payoff a useful fallback. Expose recipes progressively through previews and codex hints.
2. Agree on attack IDs and hit semantics with weapon-design. Give luck-and-rarity eligibility and caps. Let it own sampling. Ask character-design which builds become invalid under restrictions. Keep recursive effects bounded by origin, depth and per-event limits.
3. Adapt assets/items.gd. Run godot --headless --script scripts/test.gd. In the game check replacement at inventory capacity, simultaneous triggers, save/load, overkill, secondary hits and effects after selling an item.
4. Run python3 scripts/synergy.py assets/example.csv with synthetic scores, then use project data. Each context and seed needs base, A, B, AB. Hold kit, skill, duration and total opportunity cost fixed with neutral substitutions. Choose a higher-is-better metric. Additive lift = AB − A − B + base. For multiplicative independence also compare AB with A × B / base where positive. Different null models can disagree. Never pool unrelated outcomes.
5. Return item cards, dependency graph, conflict rules, strongest and weakest pairings by context, sample sizes and proposed retest. Check if a strong pair is also easy to obtain or crowds out alternatives. Pass measured interactions to the master.
