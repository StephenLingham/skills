# From a run clock to an XP curve

## Define scope
Confirm active seconds per arena, arenas per run, pauses, boss overtime, XP carry across transitions, starting level, cap and end rules. Separate character level, weapon rank, permanent unlock state and account perks. Agree where each resets. A game can have levels without permanent power. Clarify co-op ranges, shared or individual progress, late join and simultaneous choices.

## Work backwards from decisions
Plan a first meaningful upgrade, initial build identity, optional specialisation, late pivot and final payoff with time to use it. Budget active combat time and real menu time separately. Example hypotheses for a short 300-second arena might be 20, 50, 90, 145, 210 and 260 seconds. For a long arena retain a quick opening, then add goals and recovery rather than multiplying every timestamp by four.

Estimate collected XP/s as kills/s × mean XP/kill × collected fraction plus other collected XP/s. Use realised collection timestamps for delayed pickups. To reach the next level between two design anchors, integrate expected collected XP over that interval. At 1.5 XP/s for 20 seconds, incremental cost is 30. A second 30-second interval at the same rate costs 45, giving 75 cumulative. Fit a curve only when the resulting intervals still serve the design.

## Forecast
From this skill directory run:

    python3 scripts/curve.py assets/sample.json --minutes 5 --rate-scale 0.75 --json
    python3 -B scripts/test_curve.py

Use a project copy. Each rates pair sets [start active second, collected XP per second] until the next row. Start at zero. Last rate persists. The override truncates or extends the clock, never stretches the schedule. Rates and the multiplier may be zero. Start at level one, grant at each second's end including the deadline, subtract each incremental cost, retain excess and emit every crossed level. Set costs to a list of positive integer incremental costs instead of curve for exact thresholds. Otherwise use base + step × i + quadratic × i² with i=0 for level 1→2, round half-up and clamp to one. level_cap includes the starting level. unspent_xp at cap is surplus for policy evaluation. Decide explicitly how a real game handles deadline grants and post-cap rewards.

Rates, scale, curve coefficients and minutes must be below 100000 with at most six decimal places. The level field includes endpoint awards. level_before_deadline excludes those with zero seconds_remaining. Even positive remaining time may be too short to apply a choice. At 0.75 scale over five minutes the sample ends at level 8 but only reaches level 7 before the deadline.

At scale 1 the sample reaches levels 9, 14 and 20 by 5, 10 and 20 minutes respectively. Its fifth-minute last choice at second 290 leaves only ten seconds to use it. Test moving a late choice earlier instead of treating the forecast as a target. Sweep 0.75, 1 and 1.5 then replace assumptions with player cohorts. This deterministic model neither feeds upgrades back into kills nor simulates pickup variance, fractional tick timing or human choices.

## Godot integration
- Store immutable thresholds in a Resource. Run state owns level, integer XP units, remainder, pending level IDs and RNG. Deduplicate pickup IDs before crediting. Commit state before emitting UI signals. Use fixed-point units or retain fractions so many small grants equal one large grant.
- On each grant loop while below cap and affordable. Subtract cost, advance level and queue a unique draft ID. Stop at cap and apply a declared surplus policy. Generate each offer against current eligibility after applying the preceding draft. Store a displayed offer before accepting input. Resolve once, revalidate and resume only after all overlays release their pause claims.
- Test exactly one below, equal, above, multi-level bursts, empty pool, duplicate callbacks, loading while choosing, disconnect, arena transition and concurrent death or victory. Verify total credited = spent + remainder + converted or discarded XP. Confirm gameplay RNG is isolated from presentation.

## Review
Log time, arena, source, generated and collected XP, level, backlog, offered and chosen IDs, pause length and death. Report level reach among all starters alongside timing among reachers, longest drought including final tail, useful-choice count, post-choice damage and menu share. Averages among survivors alone can hide a fatal first plateau. Compare matched runs, then new seeds. Send money interactions to game-economy, odds to luck-and-rarity, reward legibility to reward-psychology and final diagnosis to game-balancing.
