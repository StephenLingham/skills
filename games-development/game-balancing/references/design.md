# Arena balance field guide

## 1. Define the desired experience
Use assets/experiment.md. Specify player cohort, mode, start state and decision, one primary outcome, meaningful improvement and acceptable regressions before inspecting the candidate. Respect the project's intended tension and power fantasy. Distinguish first-run survivability, expert build mastery, high-risk challenge modes and accessibility assists.

Draft the intended strengths of each build against crowds, single targets, ranged pressure, blocked terrain and scarce loot. For each cell record its expected niche, minimum viable counter, comparable resource budget and forbidden failure, such as indefinite stun. Flag a build as a dominance candidate if it meets or beats alternatives across every relevant cell at equal opportunity cost and wins meaningfully in at least one. Check acquisition timing and execution before changing it.

## 2. Assemble evidence
Ask automated-playtesting for a complete run manifest, checksums, logs, replay inputs, failure traces and a separate set of unseen seeds. Capture policy version, character, arena, progression, difficulty, seed, loadout, terminal cause and completion time. The master's build field means loadout. Keep revision in a separate field or manifest. Isolate strata beyond the tool's supported matching keys in separate comparisons.

- Run baseline against itself first. Check same-input replay drift, clocks, counters and event order. Freeze non-treatment systems. A path changed by the intervention belongs in the result.
- Pair by initial conditions. Sample representative random seeds separately from curated edge cases. Keep one holdout bank untouched until the candidate is frozen. Repeated runs of an identical deterministic case test reproducibility only.
- Separate gameplay losses, valid time-limit outcomes, interrupted sessions, hangs and crashes. Preserve fatal regressions even if reporting a matched subset. Report planned, completed, excluded and unmatched counts.
- Collect telemetry by phase and exposure. For early deaths use all eligible starts. For wave risk use deaths in the wave divided by entrants and also report reach rate. For bosses record reach, defeat conditional on reach and complete clears per start. Never conclude a boss got easier if only stronger builds reach it.
- Keep clock semantics consistent. Faster successful clears can reduce run duration. Compare success separately from conditional clear times. Time-limited survivors without an observed death are right-censored for survival analysis. Do not assign them a death at the time cap.

## 3. Diagnose before adjusting
|Observation|Discriminating check|First controlled change|
|---|---|---|
|Deaths cluster at the first elite|Replay the slowest starter against the solo tell, then add surrounding enemies. Check camera and escape width.|Adjust warning or delay a conflicting arrival according to the failure.|
|Safe farming dominates exploration|Compare XP, gold, upgrades and damage per active minute at equal power, counting travel and shop pauses consistently.|Move one reward onto a visible loop and test stationary versus explorer.|
|A rare item appears in most victories|Log eligibility, offers, picks, grants and first acquisition minute. Long survivors see more offers.|Force matched kits at the same minute and cost, then restore ordinary draws.|
|Only the paired items break combat|Cross neither, A, B and both with neutral fillers. Compare lift AB − A − B + base on an additive scale. Check per-hit caps, tick rate and trigger loops.|Adjust one shared trigger or guard. Preserve standalone value.|
|Late build becomes mandatory|Compare strength at equal spend and expected acquisition time including rerolls, failed routes and survival to payoff.|Change availability or competing options before altering damage if access drives the gap.|
|Damage reports rise but fewer enemies die|Separate overkill, shield hits, downtime, target selection and real damage per second. Check spawn limits and frame stalls.|Test target selection or projectile collision before changing damage.|
|Breaks disappear|Track high-pressure duration, carryover, pending summons and genuinely safe seconds.|Start the rest clock after threats subside or reduce overlap.|
|Success diverges by player experience|Use real skill cohorts, accessibility settings and pre-run progression. Review representative failures with game-critic.|Test a clearer opening cue before global difficulty cuts.|

## 4. Estimate and decide
For each fixed cohort report both raw baselines, candidate minus baseline, units, number of independent cases, uncertainty and worst repeatable outliers. For paired wins calculate 100 × (gained − lost) / pairs in percentage points. Ten gains and eight losses among 100 pairs give +2 points yet 18 outcomes changed. Inspect both directions. For continuous metrics distinguish the median paired change from a difference between separate medians.

Choose sample size for useful precision. For an exploratory planning estimate with independent pairs, pilot standard deviation s of paired differences and desired 95% half-width h in the same units, try ceil((1.96s/h)^2). Revisit small pilots, rare failures, clustering and all-identical results. This is a large-sample precision approximation, not a power guarantee. For binary outcomes and zero observed discordances, avoid declaring certainty. For many variants distinguish exploratory rankings from a preselected confirmation. Do not repeatedly check until a favourable result appears.

Use explicit direction and threshold. For example, if a reduction of at least 3 percentage points in early deaths is required, an interval of −8 to −4 points supports the change and −5 to +2 is inconclusive. Apply the same discipline to guardrails and inspect catastrophic failures individually. If only descriptive data exist, label provisional choices. Keep competing tradeoffs visible.

## 5. Iterate
Reproduce a failing seed, change one parameter, replay the matched set, compare adverse cases and retain a reversible change record. If a scalar is monotonic, bracket plausible values and narrow them under stable conditions. For threshold effects or interactions use a small explicit grid. Avoid direct scaling to player damage that erases earned power. Stop on meeting criteria, exhausting the budget or repeated inconclusive passes. Confirm the frozen choice on fresh seeds. A failed holdout becomes development data once used for tuning. Request human evidence on readability, fairness and replay motivation before claiming improved enjoyment.
