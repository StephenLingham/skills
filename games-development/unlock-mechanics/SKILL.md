---
name: unlock-mechanics
description: Plan, implement and test game unlocks, quest chains, currency purchases, kill milestones, achievements, secret characters, permanent progression and save-safe reward grants in Godot and other games.
---
## Implementation review
For authorised implementation use creator-critic-loop under the project mode (default Standard). The top-level director assigns creator and independent critic unless Economy, then handles revisions and rechecks within the shared cap. When invoked directly act as director. Assigned workers only perform their role and never delegate. Planning, advice and read-only evaluation do not start a new loop. Report unavailable independent review explicitly.
Review criterion: Check alternative paths, exact cost, duplicate claims, old saves and recovery after interrupted delivery.

# Make progression understandable
For new games use grill-me planning first. During planning give design choices only. Treat money as earned in-game currency unless real payments are explicitly requested. Never initiate purchases. Use references/unlocks.md to evaluate pacing and locks.
1. Resolve scope (run, character, profile, party), reward, visibility, whether it enters a pool or grants ownership immediately, and whether it is automatic or requires claiming. Preserve meaningful starter choices. Ask which content is open by default and which should require mastery, exploration, saving or a combination.
2. Draw prerequisites and alternative paths using stable IDs. Write a player-facing hint, exact predicate and cost per path. Check reachability from a fresh profile and from older saves. Count only events from eligible runs. Explicitly define failure, quitting, co-op and progress reset.
3. Use game-easter-eggs for discovery signals, arena-design for placement and luck-and-rarity for eligibility after ownership. This skill owns entitlement, spend and claim state. If a secret grants an achievement only, leave gear untouched.
4. After implementation approval adapt assets/unlock.gd. Run godot --headless --script scripts/test.gd from this skill folder. The helper handles one in-memory profile and OR paths with AND conditions, one currency and monotone counters. The host owns trusted rule lookup, unique event processing, persistence, concurrent writers and platform services. Do not treat a memory update as durable.
5. Return a progression table, dependency checks, expected sessions and minutes, worst friction, tests and unresolved risks. Run fresh and returning profiles through automated-playtesting. Ask game-balancing to compare time-to-unlock across progression cohorts and game-critic to check clarity and perceived grind.
