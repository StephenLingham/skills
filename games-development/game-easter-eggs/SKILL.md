---
name: game-easter-eggs
description: Design, implement and test original game Easter eggs, playful secrets, hidden interactions, secret rooms, optional achievements, joke rewards, secret characters and discovery-based unlocks.
---
## Implementation review
For authorised implementation use creator-critic-loop under the project mode (default Standard). The top-level director assigns creator and independent critic unless Economy, then handles revisions and rechecks within the shared cap. When invoked directly act as director. Assigned workers only perform their role and never delegate. Planning, advice and read-only evaluation do not start a new loop. Report unavailable independent review explicitly.
Review criterion: Check clue visibility, accidental triggers, spoilers, repeated discovery and one-time rewards.

# Reward curiosity
For new games use grill-me planning first. Respect the approved tone, session length, spoiler policy, accessibility, content budget and reward scope. Use references/eggs.md to generate a small varied selection.
1. Decide why a player would experiment. Build each secret around a recognisable anomaly, a plausible action, immediate feedback, a surprising response and a fast return to play. Use the game's verbs and lore. Include at least one purely playful payoff when a collection is requested.
2. Fill assets/card.md. Distinguish gag only, achievement only, unlock only or both. Preserve mystery in player-facing text. Keep solutions and IDs out of spoiler-free hints, map legends, menus and achievement descriptions. Never reveal unrelated secrets during a hint request.
3. Ask arena-design for reachable sites and enemy-spawn-director for interruption safety. Coordinate signals with unlock-mechanics. The secret owns discovery, the unlock ledger owns grants and the platform adapter owns achievements. No hidden requirement for ordinary completion unless explicitly requested.
4. After approval adapt assets/egg.gd for ordered interaction puzzles. Run godot --headless --script scripts/test.gd here. The helper accepts distinct ordered event IDs from one stream, tracks an exact sequence and latches discovery. Use a separate instance per secret and intended scope. It does not save, choose sockets, deliver rewards or contact a platform.
5. Test voluntary discovery and deliberate reproduction separately. Check accidental triggers, obscure clues, duplicate callbacks, disabled audio, colour independence, restart and reveal timing. Report observations and next hint adjustment. Avoid interpreting a solved sequence test as evidence that players will find it funny.
