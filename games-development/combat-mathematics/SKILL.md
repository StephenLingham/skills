---
name: combat-mathematics
description: Design, implement and verify shared combat formulas for Godot and other games. Use for damage order, additive and multiplicative stacking, critical hits above 100%, armour, resistances, shields, periodic damage, rounding, proc coefficients and extreme scaling.
---
# Resolve a hit consistently

1. Inspect the approved brief, existing calculator, damage logs, displayed values and engine precision. Retain established rules unless authorised to change them. During grill-me planning surface material choices such as capped versus tiered criticals, immunity and minimum damage. Use references/formulas.md for alternatives, the example contract and research.
2. Publish one versioned formula and worked example before spreading changes across systems. Define units, signed ranges, source and target tags, evaluation order, hit or volley roll scope, time of evaluation, limits and rounding. Include a low-power case and a late-run case. Explain stacking with actual marginal gains.
3. Consume base packets, timings and hit IDs from weapon-design, eligible modifiers and recursion guards from items-and-synergies, roll outcomes from luck-and-rarity and defence profiles from enemy-and-boss-design or character-design. Own numeric composition and tier conversion. Never reroll or emit a second hit for a preview. Leave value tuning to game-balancing.
4. For approved builds use one pure resolver for runtime, preview and tests. Let the state owner commit once per hit ID and publish the result to combat-feedback and game-ui. Record rule version, source, target, tick, roll, modifier IDs, intermediate values, absorption, health loss, overkill and lethal transition. Preserve the previous formula as a regression fixture.
5. Run python3 scripts/damage.py --self-test and compare project vectors independently with automated-playtesting. Adapt the example to approved rules first. Compare replay, tooltip and live hits at boundaries. Report changed outcomes, evidence and unverified assumptions.

## Review
Follow creator-critic-loop for authorised work only. The top-level director groups related edits. Standard defaults to a creator and separate fresh critic, one correction round and targeted recheck. Honour Economy self-review and the shared Thorough or Gauntlet limits. Assigned workers never delegate. Keep advice and interviews outside the loop. Disclose any missing independence.
Have the critic recompute from raw inputs, probe caps, immunities, double application, low tick damage, overflow and shield breaks, then reproduce any mismatch by rule version and hit ID. Do not accept a calculator-only pass as game verification.
