---
name: game-ui
description: Design, implement or review game HUDs, menus, inventory, upgrade drafts, maps, minimaps, controller navigation, focus, scaling, localisation and accessibility in 2D and 3D Godot games.
---
## Implementation review
For authorised implementation use creator-critic-loop under the project mode (default Standard). The top-level director assigns creator and independent critic unless Economy, then handles revisions and rechecks within the shared cap. When invoked directly act as director. Assigned workers only perform their role and never delegate. Planning, advice and read-only evaluation do not start a new loop. Report unavailable independent review explicitly.
Review criterion: Check focus restoration, duplicate input, large text, menu transitions and controller-only escape paths.

# Show what the player needs to decide
For a new game follow grill-me and defer production until approval. For a focused request inspect current layouts, screenshots, interaction code and design constraints. Read references/design.md for production and references/research.md for evidence. Preserve the game's visual identity.
1. List frequent decisions, their urgency and where the player looks. Map each fact to world space, persistent HUD, temporary cue, contextual panel or optional detail. Keep immediate threats readable over bright and dark terrain. Separate critical state from transient notices.
2. Fill assets/flow.md. Specify minimal state, controls, entry and exit focus, pause and clock rules, text expansion, edge cases and failure recovery. Coordinate eligibility and before/after values with item, luck and unlock rules. Use stable IDs. Render from authoritative state and prevent double purchases or stale selections.
3. Adapt assets/ui.gd for transient priority and focus selection. Run godot --headless --script scripts/test.gd from here. Bind results to actual controls after layout settles. Keep persistent health, active danger shapes and captions independent of the transient queue. Never rely on one toast to show multiple hazards. Map game-audio cues to visual alternatives and keep combat-feedback effects clear of the aiming area.
4. Test keyboard, controller and pointer independently, mixed input, disconnect, remaps, pause, return and restart. Check smallest viewport, largest text, long translations, aspect changes and real gameplay behind the UI. Include touch if targeted. Verify non-colour recognition and low-motion modes. Confirm each flow is reachable without a mouse where controller support is promised.
5. Return screen hierarchy, navigation paths, state bindings, annotated defects and fixes. Compare rendered captures with identical gameplay states. Separate verified logic, visible evidence and untested usability. Ask game-critic for an unaided read at actual display size.
