---
name: level-up-screen
description: Build or revise a roguelike shooter's in-run level-up screen with three stacked upgrade choices and a visible sidebar showing the player's current stats. Use for level-up overlays based on this layout, including Godot and other engines.
---

# Level-Up Screen

Keep the decision and the player's current build in view together. Center a group of opaque panels over the paused arena and leave the gameplay visible in the gaps and around the edges.

```text
[ Inventory ]   [ Icon  Upgrade name       NEW ]   [ STATS      LEVEL 8 ]
[ optional  ]   [       What changes          ]   [ Health      72 / 90 ]
[           ]                                     [ Damage           18 ]
[           ]   [ Icon  Upgrade name    2 -> 3 ]   [ Attack Speed   +10% ]
[           ]   [       What changes          ]   [ Crit Chance      8% ]
[           ]                                     [ Move Speed     110% ]
[           ]   [ Icon  Upgrade name    1 -> 2 ]   [ ...                 ]
[           ]   [       What changes          ]   [                     ]
[           ]   [        Reroll (optional)     ]   [                     ]
```

## Lay out the panels

- Give the center panel the most width. Stack three equally prominent, full-width buttons vertically and center the stack inside the panel. Put the icon at left, the name and a concise effect in the body, and `New` or the current and next rank at the top right. If rarity matters, show its name with a color accent. Make the whole card interactive and give hover, focus, and pressed states a clear visual treatment. Keep optional actions such as Reroll below the cards.
- Top-align a narrower, read-only **Stats** panel to the right. Put the current level beside its heading. Use a compact label/value list with right-aligned values and explicit units. Lead with stats that help compare the offers, such as current/max health, damage, attack speed, and crit chance. Let the rows scroll within the panel if needed while the heading stays visible.
- Add an inventory rail on the left when owned weapons or passives help the player choose. Use the target game's existing panel surfaces, typography, and icons. The source uses warm wood surfaces and cool stat labels. At its 1280 × 720 reference size, it uses roughly 240 px side panels, a 600 px center panel, 36 px column gaps, and 560 × 124 px cards. Treat these as starting proportions. On narrower screens, remove or collapse the optional inventory rail first, then reflow stats below the choices when the sidebar can no longer fit. Keep stats reachable in the same overlay and allow effect text to wrap.

## Wire the decision

1. Open from the run's level-up event. Pause combat and block gameplay input while allowing menu input. Refresh the sidebar from the same effective run values the game uses, including current health and active modifiers.
2. Present three distinct eligible offers when the pool supports it. If the project has an undersized pool, follow its fallback rules and ensure it can proceed on an empty pool. Keep each offer's ID and rolled effect together from display through selection so the chosen effect matches the card.
3. Route mouse and supported keyboard or controller inputs through the same commit path. On selection, accept one offer, lock further input, apply its stored effect, then close the overlay and return control through the game's pause flow. If the game can award multiple levels together, advance through pending choices one at a time. If reroll exists, refresh the offers in place without applying an upgrade.

## Godot and verification

In Godot 4, use a full-rect UI overlay under a `CanvasLayer`, a centered `HBoxContainer` for the panels, a `VBoxContainer` for the offer buttons, and a two-column `GridContainer` inside a stats `ScrollContainer`. Keep the overlay processing when the scene tree is paused. Set decorative card children to `MOUSE_FILTER_IGNORE` so clicks on icons and text reach the parent button.

Trigger a level-up in the normal run. Verify that all three offers and current stats are readable together at the target viewport, a click anywhere on a card selects it, and supported focus controls can reach each offer. Confirm that only the displayed effect is applied once and that gameplay resumes afterward. Reopen the overlay to check that stats refresh, and test a narrow viewport with a long upgrade description.
