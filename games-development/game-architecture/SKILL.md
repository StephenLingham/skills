---
name: game-architecture
description: Design, implement and audit modular game architecture, especially Godot 4 arena shooters. Use for scene composition, interface contracts, shared state, resource lifetimes, dependency cycles, autoload decisions, cross-system refactors and coordinating parallel agents editing one game.
---
# Game architecture

Own interface design, state ownership and file boundaries. The director approves integration order, assigns writers and integrates shared files. Leave gameplay formulas to combat-mathematics, tuning to game-balancing, profiling to game-performance and visuals to art-direction. Skip this workflow for isolated content tweaks that reuse a stable interface.

## Choose the smallest change
1. For a new game or major redesign follow grill-me through plan approval. Keep advice and design-only requests in chat. Inspect the current engine version, project.godot, entry scene, autoloads, dependencies, save format, tests and working changes before prescribing structure. Respect the existing language and conventions.
2. Trace one real path, e.g. attack intent → resolved hit → health change → death → reward → display. Record the sole writer of each state, who reads it, when it resets and where duplicates can arise. Establish a baseline test before moving code.
3. For a prototype prefer a scene root wiring local components and simple data. For a shared service, second consumer or actual cycle, use references/patterns.md to select a boundary. Add an abstraction only when a concrete use or test warrants it. Avoid a framework rewrite.
4. For parallel work fill the relevant rows of assets/contract.md in the working brief. Agree APIs, fixtures and disjoint edit scopes first. If a contract changes, notify the director, identify affected consumers and recheck them before joining. Preserve unrelated changes.
5. Implement only the approved slice. During migration adapt one caller at a time behind the existing API, maintain one live writer, verify parity, then remove unused paths. Keep stable IDs and saved progress compatible. Include a rollback step for risky changes.
6. Run the project's equivalent of the isolation and restart tests below. Return changed paths, ownership decisions, evidence, unresolved risks and any deferred migration. For a narrow fix return only the delta.

## Verification
Run `godot --headless --script assets/smoke.gd` from this skill's folder with Godot 4 to demonstrate two actors sharing a definition, repeated input, switching runs and a late signal. It assumes one ordered stream per run. Adapt the checks to the real game and replay the same input before and after a change. Test pause, restart twice, late callbacks, scene unload, missing dependencies and independent instances. Confirm that disabling presentation leaves simulation outcomes unchanged. A passing fixture proves only the example. Report engine version, exact checks, failures and any missing rendered or target-device coverage.

## Review
For authorised implementation use creator-critic-loop. Only the director delegates. Assigned workers never launch another loop. Group related contracts with the feature consuming them. Honour the selected mode. Economy uses self-review. Standard defaults to a creator and fresh independent critic, one correction round and targeted recheck. Thorough and Gauntlet follow the shared limits. Give the critic the brief, contract, changed artefacts and raw results. Ask them to reproduce stale events, double grants, dependency cycles and incompatible consumers. Verify shared changes in the integrated build within the existing budget. Report unavailable independence or unverified checks explicitly.
