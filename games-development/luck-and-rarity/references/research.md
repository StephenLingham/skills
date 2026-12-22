# Luck systems across nine games

Evidence snapshot, 19 December 2026. Links below identify the evidence for each row. Unless stated otherwise these are community accounts with unspecified patch, useful for design hypotheses. Check live build, difficulty, DLC and mode before quoting rates. The experiments are original proposals. Never treat a game's display percentage as a portable stat unit.

## Megabonk — quality, timing and deferred spending
[Chest wiki](https://megabonk.wiki/wiki/Chest) supports higher-tier bias from luck and escalating chest prices. [Adorise's community research](https://www.megabonkinfo.org/player-stats/luck) reports rolling chests and shrines on interaction, with Shady Guy inventory fixed on stage entry. Moderate confidence for the general effect. Timing and exact formula are single-source, version unconfirmed.

The reported chest model uses displayed nonnegative luck L, four weights b = [70,15,6,1.5] from Common to Legendary and S = 1.5 ln(1+L/100). Weight i is b[i] × 1.5^((i−3)S). Divide by the sum. Equivalently multiply every adjacent weight ratio by (1+L/100)^(1.5 ln 1.5). This identity explains why a fixed top weight can still gain probability.

|L|Common|Rare|Epic|Legendary|
|---:|---:|---:|---:|---:|
|0|75.68%|16.22%|6.49%|1.62%|
|100|62.43%|20.39%|12.43%|4.74%|
|500|33.80%|21.54%|25.62%|19.04%|

Derived checks against the reported table, rounded. Do not extrapolate to negative luck or assume identical tables for every source. An intermediate tier can lose share even as the chance of at least that tier rises. A logarithmic input does not ensure diminishing marginal probability at every point. For ten independent identical openings the chance of one or more Legendaries is roughly 15% at zero versus 38% at 100. Compare a policy of opening immediately with banking three chests for a luck shrine. Include runs that die while waiting, wasted route time and foregone combat strength. Compare locked and live shops with the same random numbers.

## Other reward systems
- **Brotato** — [community mechanics wiki](https://brotato.wiki.spellsandguns.com/index.php?title=Luck), moderate. A consumable drop precedes a crate conversion. +100 luck can double both uncapped checks, quadrupling the initial crate probability, while a tree with a guaranteed first roll benefits once. The reported conversion factor includes division by 1 + crates already spawned this wave. Wave-dependent shop caps reduce the value of luck later. Measure crates per wave conditional on kills and existing crates. Never infer conversion chance from all kills.
- **Vampire Survivors** — [2022 player summary](https://gaming.stackexchange.com/questions/396342/what-does-luck-do-in-vampire-survivors/396356), historical. Luck can add a fourth level-up choice and increase multiple chest rewards. Compare an extra candidate with an extra granted item. Measure desired build completion, decision time and total rewards separately.
- **Diablo II** — [Blizzard's legacy Arreat Summit](https://classic.battle.net/diablo2exp/items/magic/magicfind.shtml), high for the documented legacy system. Magic Find has diminishing benefits for Rare, Set and Unique quality while ordinary magic quality behaves differently. Compare eligible high-tier finds per minute before and after trading attack speed for luck.
- **Path of Exile** — [PoEDB drop rate overview](https://poedb.tw/us/Drop_rate), historical model, patch-sensitive. Quantity controls volume while rarity adjusts quality among eligible drops. Avoid importing legacy equipment availability into later leagues or the sequel. Track total drops, items passing a useful-loot filter and pickup time independently.

## Chance during combat
- **Risk of Rain 2** — [57 Leaf Clover wiki](https://riskofrain2.wiki.gg/wiki/Clover), moderate. Eligible random effects get favourable retries. With n additional independent trials of a 10% event the chance is 1−0.9^(n+1), hence 19% with one and 27.1% with two. Apply only to explicitly eligible checks. Test a rapid weapon and slow heavy strike at equal baseline DPS, recording procs per second.
- **Death Must Die** — [Prima Games, November 2023](https://primagames.com/tips/death-must-die-luck-stat-explained), early build only. Reports blessing and item activation benefits separately from blessing quality, evasion and loot. Verify actual scaling before adopting any additive interpretation. Compare a proc-focused character with an economy-focused one.
- **The Binding of Isaac: Rebirth** — [Tough Love wiki](https://bindingofisaacrebirth.wiki.gg/wiki/Tough_Love), moderate, item-specific. Reported tooth chance 1/(10−floor(L)) below 9 luck reaches certainty at 9. Guard the threshold before division. Test just below, at and above each breakpoint and check interactions with competing projectile replacements.
- **Balatro** — [Oops! All 6s mechanics](https://teemo.dev/game-design/balatro/wiki/jokers/oops-all-6s/), secondary account. Listed chances double, including risky Glass Card checks. One 25% chance becomes 50%, whereas one favourable retry yields 43.75%. Prototype a visible deal that increases both rewards and fragile equipment breakage. Show both odds before acceptance.
