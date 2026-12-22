# Original reward design and integration

## Define the event first
Write a contract per source. Include event ID, eligible player, source, unlock snapshot, cost, sampling time, tier table, slot count, pity pool, reroll rules, budget and fallback. Specify if +10 means points, percent or retries. Use separate random streams for loot, combat and spawns. Store a committed offer before showing it. Reloading reopens that offer without charging again.

1. Resolve drop opportunity and quantity. Exclude banned, capped, incompatible and locked items. Mask empty tier weights to zero without reindexing.
2. Roll quality, then choose within tier by positive item weights and affinities. For multiple options remove selected IDs, re-evaluate eligibility and stop when exhausted. Replace a depleted slot with a declared alternative, never loop indefinitely.
3. Update pity once per qualifying event. For a multi-slot chest define success as any qualifying tier. Force the first slot when due, then compute the event result and update once. Never charge a paid reroll that cannot change any outcome.
4. Record seen versus chosen vs granted items. Track effects through damage, healing or route changes. Useful common anchors should remain obtainable through crafting or targeted offers even when high luck crowds them out.

## Choose the curve
- One binary check: clamp(p + aL, 0, 1) grants percentage points. clamp(p × (1 + L/100), 0, 1) grants relative improvement. Doubling a small chance may still feel imperceptible.
- Saturate benefits with p + (cap−p)L/(L+H), L≥0. H is the half-benefit luck. Keep cap between p and 1. Negative luck can instead scale p by H/(H+abs(L)).
- Best of k independent tier rolls has CDF F(i)^k. Worst of k reaches at least i with probability P(tier≥i)^k. Explicitly separate adverse outcomes from beneficial ones.
- For a hard guarantee at trial N with independent success p before pity, expected wait is (1−(1−p)^N)/p, or N for p=0. The long-run rate is its reciprocal. Pity changes the economy even at base luck.
- For proc chance per hit p, attacks/s r and independently eligible hits h per attack, expected uncapped triggers/s = r h p. Apply eligibility masks, internal cooldowns and recursive-trigger restrictions before estimating realised output. For a time-based hazard λ use 1−exp(−λΔt) for the chance of at least one event.

## Godot helper
Copy assets/loot.gd into the project. Test from the skill directory with godot --headless --script scripts/test.gd. Example for a single-item chest:

    const Loot = preload("res://loot.gd")
    var chest = Loot.new(90210)
    var tier = chest.draw([50,28,15,5,1.9,0.1], 20.0, 2, 10)

The helper uses the master skill's original six-tier model: multiply weight at index i by (1+clamp(L,−50,100)/100)^i and normalise. Its default guarantees Rare or above by the tenth counted chest. Set guarantee to 0 for independent rolls. Set counted to false for previews on a separate RNG instance or excluded rerolls. For custom pools pass a valid zero-based minimum even without pity. On −1 inspect malformed data or an impossible floor and preserve pity. Explicitly branch before indexing because −1 selects the last item in GDScript. Save rng.state and misses between sessions with integer precision. The helper handles a single tier draw only. For multi-slot events use odds with a floor and manage event-level pity externally.

## Balance experiments
Use paired seeds, a held-out batch and independent cohorts per patch. Compare no investment, early stacking, late investment and negative luck at equal opportunity cost. Measure useful upgrades per minute, dry streak p95, chance of completing a build before a boss, currency remaining and survival. For independent samples compare expected count np against observed, with standard deviation sqrt(np(1−p)). Pool sparse categories or increase trials. For dependent pity draws use independent run-level summaries. Test with empty tiers, one available item, extreme values, a saved pending offer and a failed transaction. Change one parameter and repeat. If one early luck pick dominates every build, first isolate quantity and quality bonuses, then tune slope or cap.
