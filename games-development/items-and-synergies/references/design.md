# Author and test an item pool

## Start from player decisions
Pick two rival uses of the same resource, such as spending a freeze stack for immediate range versus preserving it to slow pursuers. Specify one reliable starter, one common enabler, two competing payoffs, a bridge to another strategy and a defensive fallback per theme. Give even the first component independent utility. Let an optional high-tier piece change tactics without making victory depend on a narrow roll.

Create an item record with stable ID, display name, acquisition tags, effect tags, unique group, maximum count, slot cost, prerequisites, exclusions, trigger, valid source, owner, target, value per stack, damage basis, duration, cooldown scope, roll unit, child-event permissions, feedback and sell/removal behaviour. Keep unlock state, stacks and timers out of immutable shared definitions. Use a simple description with a before/after preview and one line explaining conflicts.

## Select the relationship
- **Emergent** — shared status or resource links independent effects. Show the connection via matching icons and combat feedback.
- **Recipe** — require all specified counts. Preview outcome, consumed items and slot change. Check capacity and exclusions against the proposed final inventory. Revalidate before committing and emit one change event.
- **Set** — require k distinct members from a larger family. Define whether a temporary loss removes the bonus. Show progress and distinguish copies.
- **Conditional offer** — add to an eligible pool when prerequisites hold. Signal eligibility separately from acquisition. Pass eligibility and stable tier masks to luck-and-rarity, keeping chance logic in one place.
- **Conflicting options** — if two payoffs consume the same charge, explicitly choose one, assign priority or split the charge. Avoid accidental ordering via scene tree or inventory iteration.

## Worked original example
Rain Pin splashes nearby enemies with a brief slow on every fourth primary hit. Reed Knot grants armour when a slowed enemy gets close. Glass Root spends a slow to bind a target briefly and cause the next primary strike to burst. Reed Knot and Glass Root compete for slow uptime. Let the player decide whether to approach before striking. An optional fused Floodgate consumes Pin and Knot, occupies one slot, and lets a successful near miss release a slowing wave. Preserve a route for stun-resistant bosses using a short, capped vulnerability marker. Test the near-miss threshold and cooldown under high density. These are design examples, not prebuilt effects.

## Resolve effects deterministically
1. Validate ownership, target and immunity. Define base hit, post-mitigation hit, damage actually dealt or flat event value. Avoid applying critical and stat multipliers twice. A suggested stat order is (base + flat) × (1 + sum of additive fractions) × product of independent factors, then caps. Rebuild from base on removal.
2. Snapshot status before the hit. Resolve primary damage, then update status and check event listeners in stable priority and ID order. Decide whether a freshly applied status qualifies on the same hit. Award a kill once on transition to dead.
3. Set one roll unit per effect, such as shot, unique target, projectile or tick. For single-proc chance use clamp(base × coefficient, 0, 1). For deliberate overflow use floor(value) guaranteed activations plus one fractional trial, bounded by an explicit cap. Independent retries use 1−(1−p)^n. For diminishing gain try M × stacks/(stacks + half_saturation), with positive half_saturation. Display the marginal change.
4. Process descendants via a bounded queue. Assign a root ID, owner, source tag, seed and depth. Suppress secondary triggers by default. For allowed chains forbid repeated effects and cap total branches per root. Carry guards through delayed callbacks. Scope cooldowns per owner or target intentionally. Suppress stale timers after sale, death or reset.

## Godot contract
Use assets/items.gd once per inventory. grant returns accepted units, remove rejects partial removal, qualifies checks exact minimum counts, distinct_members ignores repeated IDs and fuse consumes the entire specified recipe after validating inputs and output cap. The caller owns eligibility, slot accounting, serialization and listeners. Use Chain.claim after an effect qualifies and succeeds, before enqueuing descendants. Sharing a guard across an entire attack permits each effect once across all targets. Create separate guards per primary impact only when that is intended. Run godot --headless --script scripts/test.gd from the skill directory.

## Audit
Inspect tags for missing producers, unreachable prerequisites, mandatory circular dependencies and cycles through summons, reflection or periodic damage. Test zero, first, cap and rejected extra copies. Test both orders, simultaneous events, full slots, death during fusion, migration and reload. Compare baseline, A, B and A+B at matched seeds. For a higher-is-better score the interaction term is AB−A−B+baseline. For intrinsically multiplicative stats also compare against A×B/baseline when baseline is positive. Recheck against equal-cost alternatives. Measure useful damage, survival, mobility, wasted drops, opportunity-adjusted pick rate, visual clarity and worst frame time against crowds, sparse targets and bosses. Include failed runs when assessing build completion.
