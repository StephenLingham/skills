---
name: enemy-spawn-director
description: Design, implement, simulate and balance enemy spawn rates, waves, formations, threat budgets, pacing, population limits and adaptive encounter directors for arena shooters, survivors-likes and Godot games.
---
## Implementation review
For authorised implementation use creator-critic-loop under the project mode (default Standard). The top-level director assigns creator and independent critic unless Economy, then handles revisions and rechecks within the shared cap. When invoked directly act as director. Assigned workers only perform their role and never delegate. Planning, advice and read-only evaluation do not start a new loop. Report unavailable independent review explicitly.
Review criterion: Check spawn legality, caps including pending summons, recovery windows and credit starvation at both clear speeds.

# Schedule pressure
Read references/research.md for evidence and references/design.md for scheduling and placement. Start with a fixed schedule. Add bounded adaptation only for an observed issue.
1. Take role IDs, costs, incompatibilities, movement and attack envelopes from enemy-and-boss-design or project data. Record arena scale, camera, spawn safety, target density, desired recovery and hardware cap. Distinguish active population, arrival rate and outstanding threat.
2. Model a schedule with assets/waves.json. Waves are [start second, credits per second, active threat ceiling]. Roles are [cost, relative draw weight, concurrent cap]. Run python3 scripts/pressure.py assets/waves.json --life 6 then --life 12. Vary --seed, --cap and --seconds. This one-second probe resets credit at transitions, keeps living enemies, caps savings at current ceiling and draws only affordable roles. Fixed lifetimes approximate kill speed. It ignores spatial feasibility. Look for expensive roles starved by cheap purchases, excess carryover and absent recovery. Test reserved budgets or preannounced squads.
3. Adapt assets/director.gd. Run godot --headless --script scripts/test.gd. Validate placement and reserve projected threat before committing a spawn. Include summons and delayed arrivals in caps. Bound retries, roll back failed reservations and avoid catch-up floods.
4. Compare matched seeds at slow, median and high clear speed in engine. Log arrivals, active costs, rejected locations, time to contact, frame times and gaps. Protect earned power and avoid directly mirroring player DPS. Send the master a wave table, threat composition, observed issues and tuned variant.
