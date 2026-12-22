---
name: game-lobby-and-hub
description: Design, implement or critique roguelike lobbies, walkable home bases, NPC upgrade services, permanent upgrade menus, interactive scenes, evolving settlements, run summaries and quick restart flows. Use for Godot and other games when deciding how players prepare, spend and return between runs.
---
# Design the return to play
Own the journey from launch or result to the next playable moment. Keep matchmaking separate. For isolated HUD or mid-run perk work use game-ui.

1. Read the brief. For a new game or major redesign use grill-me before implementation. Resolve menu, walkable hub, hybrid, interactive illustration, living settlement or direct replay and return timing. Honour explicit choices. For design-only comparisons give a recommendation and cost without starting a build. Read references/research.md for precedents. Adapt principles into original characters, spaces and interactions.
2. Draw two short paths in the plan, first visit and tenth visit. Include victory, defeat, intermediate stage, resume and cancelled purchases where applicable. Mark each state change and source of truth. Keep results informative and make another attempt easy. Treat direct replay as a valid stopping point for scope.
3. Use references/flow.md to produce a facility table, layout or focus order, upgrade interaction, persistence rules and measurable checks. Keep only approved services. For implementation build one complete route first, from result through one service to launch. Add decoration after validating navigation.
4. Coordinate game-ui for panels and focus, game-economy for prices, unlock-mechanics for grants, character-design for eligible loadouts, reward-psychology for reveal timing and game-naming for one voice. Use player-movement and camera-design for walkable routes, game-easter-eggs for optional discoveries. Keep service IDs independent of display names.
5. With automated-playtesting capture real paths and run scripts/audit.py as described in references/flow.md. Include observed results, limits and untested cases. Ask game-critic to evaluate discovery, immersion and repetition within the existing review budget.

## Creator and critic
Follow creator-critic-loop for approved work. Only the director delegates. Workers perform their assigned role once and never start another loop. In Standard (default for authorised work without a specified mode), assign one creator and a fresh independent critic, allow one consolidated correction and targeted recheck. Honour Economy self-review, Thorough or Gauntlet under their shared limits. Keep interviews, advice and standalone critique outside the loop. Disclose missing independence.
Give the creator the approved journeys, constraints, test profiles and owned files. Give the critic the brief, build and raw traces. Verify a newcomer can find an affordable improvement, a veteran can retry without repeat dialogue when approved, and every entrance shows the same balance and eligibility. Check the last evolved layout, disabled shortcuts and failed saves. Return reproducible findings, severity, evidence, fixes and unresolved risks. Distinguish simulated checks from observed play.
