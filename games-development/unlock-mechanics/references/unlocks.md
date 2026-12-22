# Progression workshop
Choose a fantasy and a player action first. Tie the reward to the behaviour it teaches. Give an unobtrusive progress preview and show the exact missing condition after a failed claim. Avoid accidental spending. Show price and remaining balance before confirmation.
|Reward|Possible path|Alternative and cost|
|---|---|---|
|Echo lantern|Buy for 240 permanent shards|Light three hilltop lamps in a single run for a free claim|
|Frost sling|Defeat 60 chilled enemies with any allowed kit|Finish a training challenge using loaned gear|
|Courier|Complete a delivery without teleporting|Collect five route stamps across runs|
|Moonlit arena variant|Clear two different bosses|Spend a key from a side quest|
|Tiny brass hat|Find the hidden conductor|Cosmetic only, hidden until hinted|
These are examples. Keep optional secrets out of mandatory progress unless explicitly agreed.
## Gates and economy
Distinguish purchase OR quest from quest THEN purchase. Put free paths first in the UI and let the player select a path. Never deduct from a free claim. Keep keys, currency, reputation and lifetime earnings distinct. Cap counters where appropriate. Count unique kills at confirmed death, not damage events. Track distinct bosses by ID, streaks explicitly and timed goals against the approved clock.
For each existing profile mark free starting content reachable. Repeatedly add rewards with any satisfiable path whose required abilities, drop sources and arenas are reachable. Inspect unresolved nodes for cycles such as a frost-only quest gating the sole frost source. A reachable graph still needs a spend simulation for finite tokens, mutually exclusive purchases and optional sinks. Offer a refund or recovery path where spending can strand progress.
At 60 retained shards per clear, 240 costs four clears. With five-minute arenas this is 20 active minutes. With twenty-minute arenas it is 80. Include losses, menus, spending and session breaks. Compare median and slowest cohorts, missed prerequisites and total dead time. Avoid relying on rare drops without a deterministic fallback.
## Durable grant
Store stable profile, rule version, reward ID, chosen path, transaction ID and post-claim balance together. Re-read current state, revalidate the chosen path, debit and grant atomically, save to isolated test storage, then display success. Use a durable outbox for external achievements with retry and acknowledgement. Keep local rewards usable offline. Deduplicate events by ID, not timestamp. Decide host authority and individual credit explicitly. Migrate renamed IDs, retain retired ownership and test old saves. A receipt replay must never charge twice.
Test exact cost, one short, duplicate request, simultaneous requests, both paths eligible, missing content, reconnect, interrupted write, external service failure, profile switch and reset. Keep production saves and platform achievements isolated during testing.
