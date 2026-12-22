# Automated playtesting and iteration
Prefer the three QA skills via references/specialists.md. The following local tools are a fallback. Keep each tool paired with its own inputs. Only the automated-playtesting batch runner writes a verification manifest.

## QA contract check
From the master folder run python3 scripts/check_qa.py PLAY BALANCE CRITIC using absolute folders resolved for automated-playtesting, game-balancing and game-critic. This runs the synthetic Godot example twice plus an altered case, a paired comparison, and a separate critic triage fixture. It tests data compatibility. Never claim a critic saw gameplay from this script.
## Instrument the actual project
Implement an opt-in adapter in the game's startup scene. Read OS.get_cmdline_user_args(). When arguments are ["--arena-test", seed, bot, build, difficulty], parse seed as int, isolate saves, initialise real run systems and drive normal inputs at fixed physics ticks. Disable menu waits and resolve drafts through normal validation. Stop at terminal state or a defined tick limit. Treat unexpected stalls as errors. Print exactly one line with prefix ARENA followed by JSON, then quit with code 0. Example:
ARENA {"seed":1,"bot":"explorer","build":"starter","difficulty":"normal","win":false,"seconds":87.4,"cause":"elite","regions":2}
Use elapsed game seconds. Log build version separately from loadout ID. Include damage by source, deaths, choices offered/picked, gold, distance, discovery gaps, boss times, health and XP by minute. Preserve traces for outliers. Treat errors or missing rows as failed tests. For other engines implement the same JSONL contract.
## Bot policies
Implement a common intent provider for move, aim, fire, dodge, interaction and draft. Restrict perception to observable information. Update decisions on a fixed interval and use seeded tie breaks.
- Beginner reacts every 0.5s, aims nearest, occasionally misses a dodge and picks a usable upgrade.
- Aggressive closes to effective range, prioritises elites and damage.
- Explorer scores visible unvisited rewards by value divided by travel time, detours around hazards.
- Defensive maximises projected threat clearance and prioritises recovery.
- Optimiser evaluates marginal damage, survival and tag synergy for each visible choice.
- Random samples valid inputs and builds to expose edge cases.
Log stuck states, unreachable goals and repeated actions. Check traces to confirm policies really differ. Never interpret bot wins as human win rates.
## Run paired trials
From skill directory using absolute project and output paths:
    python3 scripts/batch.py /project /tmp/base.jsonl --count 5 --builds starter,frost
    python3 scripts/batch.py /project /tmp/trial.jsonl --count 5 --builds starter,frost
    python3 scripts/compare.py /tmp/base.jsonl /tmp/trial.jsonl
Change one factor between batches. Use fresh output names. Check expected row count = seeds × bots × builds. Start with one smoke case. Increase --timeout for real-time runs. Use --start for unseen seeds. Set PYTHONDONTWRITEBYTECODE=1 for read-only installs. Inspect per-case logs beyond summary. If no adapter exists implement it when in scope, otherwise label missing coverage. Never substitute synthetic traces for live evidence.
## Balance loop
1. Set a hypothesis and guardrails. Example: reduce early unavoidable deaths without removing late pressure. Try first upgrade within 30s and major rewards every 1–2 minutes for a 20-minute run. Adapt to the brief.
2. Capture baseline. Compare survival curves, damage share, longest empty stretches, picks per offer, death clusters, frame times and cleared runs by cohort. Check selection bias and late unlocks. Report sample sizes and uncertainty. Small batches only detect gross faults.
3. Reproduce the worst outlier. Distinguish a trapped bot, illegible threat, poor route or economic shortage from excessive stats. Change one variable such as windup length. Keep a reversible diff.
4. Repeat matched cases. Inspect regressions by build and difficulty, then validate with held-out seeds. Keep improvements meeting guardrails, revert regressions and investigate inconclusive results. Stop at agreed goals, budget or two stalled rounds. Stay within creator-critic-loop limits for the entire package. Never multiply the correction budget by launching additional tuning loops.
5. Run rendered sessions. Ask the assigned critic (self-check in Economy) to identify when a choice mattered, what caused death and where attention drifted. Seek human playtests for perceived fairness, excitement and desire to replay. Record timestamps and proposed fixes. Recheck after changes.
