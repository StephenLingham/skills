# Playable character workflow

## 1. Map the roster
Construct a matrix of preferred distance, traversal, sustained or burst output, defensive verb, resource, decision frequency, attention required and preferred reward. Include a simple starter. Identify pairs with the same correct choice at a shop, in a crowd and against a boss. Differentiate them through an action or constraint before adjusting stats.

Use this character card for each proposal:
- Stable ID, one-sentence play promise, silhouette, movement cue and player skill being taught.
- Starter, input and targeting mode, baseline movement, acceleration, hit radius, health, defence, level growth and ceiling. State units and stacking order.
- Passive event, eligible sources, exclusions, magnitude, duration, refresh, cooldown, cap, reset and cue. Define the optional active, interruption and refund rules.
- Opportunity cost, escape option, weak encounter and recovery plan. Identify an action the player should choose differently within thirty seconds.
- Two contrasting builds using attainable tags, substitute common items, a tempting but poor choice and an answer to a lone boss. Include a fallback when no synergy appears.
- Selection text in plain language, unlock challenge, starting accessibility, upgrade preview and save flags. Separate permanent unlocks from per-run counters.

## 2. Original example — the Wayfinder
Cross three different marked arches in one window to bank a charge. Spend it to redirect the next straight shot around a corner or break a slowing field. Only one charge can be held. Ordinary shots still function with no arches. A branching-path build prioritises ricochet and pierce. A rescue build prioritises close-range bursts and field removal. Both use the same traversal decision. A plain unmarked boss room would erase the identity, so include reachable route markers during combat or an equivalent encounter trigger. No signature upgrade is mandatory.

Estimate the timer from actual traversable distance between first and last trigger, acceleration, turns and combat delay. For example, a 36 m path at 6 m/s takes at least six seconds. At 60 physics ticks per second a nine-second allowance is 540 ticks. Measure actual traversals by slow characters on generated maps. A narrow start-to-finish timer may disproportionately penalise controller users. Show progress as filled notches with a distinct ready silhouette. Explain the next effect before committing the charge.

## 3. Implement and integrate
Use immutable Godot Resource definitions and fresh runtime state per player. Keep input, action resolution and presentation separate. Give each run its own event sequence. Coordinate with:
- arena-design for passable routes, camera limits, accessible marker density and an alternate trigger in closed rooms.
- weapon-design for starter IDs, cadence boundaries, aim and action confirmation. Confirm the action is legal before spending a charge.
- items-and-synergies and luck-and-rarity for valid tags, capped modifiers and usable common offers. Avoid self-trigger chains and double-applying a multiplier.
- enemy-and-boss-design and enemy-spawn-director for minimum viable dodge, space to route and boss-only viability. Keep the same baseline threat schedule across comparisons.

The example assets/character.gd tracks eligible landmark visits only. Instantiate once per player using new(goal, window_ticks). Call advance(tick) each physics tick, then visit(tick, event_id, landmark) for each authorised entry in deterministic order. Use strictly increasing nonnegative event IDs, stable nonempty zone names and a monotonic simulation tick. A true visit result indicates a new charge. The window starts with the first unique entry and excludes its end tick. Banked charges do not expire. Use state() for UI and spend(tick) on confirmed action. Recreate on new run. For persistence save the complete private state and tick origin or replay authoritative visits and spends. The UI snapshot alone cannot restore landmark identity. The project owns zone validation, input, effects and saving. Run godot --headless --script scripts/test.gd from this skill's directory.

## 4. Test and tune
- Play a neutral baseline, passive-only change, starter-only change and combined kit on paired seeds. Cross early and mature saves, low and high density, open and tight maps, solo boss and mixed groups. Include no-rare runs. Use character-specific bot tactics as well as a shared baseline.
- Log opportunities, activations, useful activations, charge waste, idle time, damage prevented, escapes, first meaningful choice, unique visits, reward spend, offer-to-pick rates and survival. Compare within skill bands and report sample sizes. Test whether a positive effect persists after removing the starter or one favourite item.
- Test death while charged, resurrection, repeated event, scene change, disconnect, save/load and restart. Inspect apparent infinite loops at maximum proc and movement rates. Ensure unlock conditions are achievable from an eligible save.
- At target camera size, test player identification amid friendly summons and overlapping attacks. In 3D check back and top views, jump shadows and marker occlusion. In 2D check facing, pivot and animation extremes. Keep danger cues distinct from passive bursts. Supply non-colour readiness signals, remappable actions and reduced flashes.
- Ask a new player to demonstrate the passive without prompting, explain a choice and identify the likely cause of a death. If the signature rarely activates, inspect opportunity availability before increasing output. If one route always wins, vary terrain or add a competing use for the resource. Retest a single change on unseen seeds.
