# Build the between-run experience

## Choose the smallest fitting design
- Menus suit short attempts. Put Play, Loadout and Upgrades in a predictable focus order. Restore the last valid selection and show the next affordable purchase on return.
- Walkable spaces suit games where returning home matters. Frame the exit from spawn, keep common stops on the direct path, place optional discoveries on side paths. Give each service a distinct silhouette and verb. Avoid overlapping interaction areas.
- Hybrid hubs add direct access to frequent tasks. Both entrances invoke one service. Closing a shortcut returns to its caller without moving the avatar.
- Illustrated scenes trade traversal for art and hotspot work. Provide labelled focus targets, controller order and a list alternative. Keep hotspots aligned across aspect ratios.
- Living settlements add persistent change to any suitable layout. Budget art, progression states and reload tests. Prototype one visible transformation before expanding.
- Direct replay suits a tiny prototype. Preserve the results and restart contract without introducing a hub.

## Write one row per approved service
Record action, entrance and shortcut, eligibility, preview, commit, exit and saved effect. Example for an original hybrid:

|Action|Entry|Preview and effect|Exit|
|---|---|---|---|
|Choose a hero|Roster board or Loadout|Compare starting traits, disable locked choices with a reason, save valid preference|Restore caller|
|Upgrade armour|Smith or Upgrades|Show armour 3 → 4, cost 20, wallet 25 → 5 and permanence. Confirm once|Return to same row|
|Start|Gate or Play|Show hero, equipment, destination and modifiers. Validate together|Spawn once or return with reason|

Consider a practice space with isolated inventory and no permanent grants, archive, bounty board, trophies, pets, merchant, map or challenge station only when useful. Combine redundant stops. Keep the function visible beside any fantasy name. Allow optional conversations to wait until after a transaction. Mark new content separately from affordable content. Clear notices on inspection.

## State and implementation
- On victory or loss settle rewards once per run ID, then show earnings, balance and discoveries. Retry can bypass the hub when approved. Reuse valid selections, reset temporary powers and generate a fresh run ID. If a choice became invalid, focus the specific replacement. Never discard a suspended run silently.
- If returning between stages preserve the active build and clock rules. Separate temporary spending from permanent purchases. Avoid replaying final settlement on resume.
- In Godot, bind a Control button, focusable hotspot or Area3D/Area2D interaction to the same service ID and command handler. Consume the opening input, suspend movement while modal, restore focus and previous pause state on cancel. Use a shared preview calculation. Recheck price, funds, prerequisites and cap at confirmation. Deduplicate by transaction ID across entry paths, persist debit and grant together, then refresh all views. On failure roll back or recover before retry. Test interrupted saves and stale prices.
- Derive changes from durable flags. A rescued artisan may repair a bridge and open a forge. Keep essential actions available while visitors rotate. Check collision, camera and focus after decoration, language changes and loading an older profile. Consider evolving music, boss trophies and hidden rooms without gating essential tasks behind chance.

## Verify
Use isolated profiles for first visit, loss, clear, stage return, repeat visit, maxed account and restored save. Repeat ten returns. Test cancel, held confirm, rapid double input, full wallet spend, insufficient funds, lock changes, disconnect and reload. Pair equivalent NPC and menu purchases on cloned profiles. Compare ledger, unlocks and UI. Check large text, reduced motion and all supported inputs. Observe new players without hints and ask what changed and how to play again.

Run python3 scripts/audit.py --self-test then python3 scripts/audit.py capture.json for each profile and input. Use this sample shape, replacing all values with independent expectations and observed data. List each required route once in required and capture one completed attempt per route. Missing or failed routes fail. Include all available facilities and their separate shortcuts. A controller pass requires actual controller-only use including Back. Repeat captures for other devices. Set required metrics per route in the brief. Use an empty metric list for reachability alone.

    {"required":{"retry":["retry_s"],"launch":[],"continue":[],"home":[],"resume":[],"victory":[],"purchase_recovery":[],"smith":["walk_s"],"upgrades":["inputs"]},
     "limits":{"retry_s":5,"walk_s":10,"inputs":3},
     "observed":{"retry":{"completed":true,"retry_s":3.8},
                 "launch":{"completed":true},"continue":{"completed":true},
                 "home":{"completed":true},"resume":{"completed":true},
                 "victory":{"completed":true},"purchase_recovery":{"completed":true},
                 "smith":{"completed":true,"walk_s":6},
                 "upgrades":{"completed":true,"inputs":2}},
     "duplicate_grants":0,"forced_repeat_dialogues":0}

Measure retry from actionable summary to playable control including loading, walking from spawn to usable interaction, inputs from initial focus to upgrade list. For instant replay also verify exactly one deliberate press in the input log, separately from loading latency. Count grants above expected per transaction, including after reload. Time limits are exclusive, input limit inclusive. Adapt targets to the approved design. Omit inapplicable routes. Audit each attempt separately. The checker cannot discover omitted requirements, prove controller coverage or judge enjoyment.

## Regression scenario for a hybrid hub
Clone a save with 25 coins and armour 3. On copy A visit the smith. On B use the shortcut. Buy the same 20-coin improvement, then replay the confirmation event before leaving. Both copies must reload with 5 coins, armour 4 and one receipt. On C open both views in sequence, spend 10 elsewhere and submit the stale preview. Expect 15 coins, armour 3 and a refreshed affordability message. On D cancel, then walk through the launch gate. Expect the original values and no confirmation input leaking into combat. Verify each outcome from the game state and saved data independently of the route checker.
