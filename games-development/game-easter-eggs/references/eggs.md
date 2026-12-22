# Designing a satisfying surprise
Use the smallest interaction that can deliver the joke. Connect clues to a behaviour the player already enjoys. Try an oddity visible in normal play, then an optional stronger clue after repeat visits. Reward partial progress without exposing the solution. Each example is an original starting point.
|Idea|Clue and action|Payoff|Reward scope|
|---|---|---|---|
|The understudy|A training dummy bows after combat. Bow back or press interact.|It takes a curtain call while the other dummies throw flowers.|Gag only|
|Bell inspector|One bell is wearing ear defenders. Match the three sizes painted on its frame.|A tiny inspector appears to issue a noise complaint.|Achievement only|
|Wrong way round|A weather vane points into the wind. Run against three gusts in the marked orchard.|A leaf follows the player uphill and becomes a cape.|Cosmetic unlock|
|Puddle orchestra|Three puddles reflect different instruments. Splash in the order shown on a nearby mural.|A frog conducts the final splash with a twig.|Achievement and instrument-themed spell sidegrade|
|Out of office|A sleeping shopkeeper leaves a sign at a second counter. Ring the second bell.|The first bell walks over to serve you.|Gag only, requires shops|
|Lost and found|A ghost checks empty pockets. Find its shadow resting at a lit fountain and guide it home.|The reunited pair disagree over who follows whom.|Optional companion|
|The shortest queue|An unused velvet rope stands beside a crowd. Walk the marked queue instead of cutting across.|The posts applaud and roll out a carpet shortcut.|Run shortcut|
|Invisible audience|One empty bench creaks when the player lands nearby. Land beside the whole row.|Spectral judges briefly score the landing with pictograms.|Achievement only|
## Pacing and clues
For a five-minute arena try a one-room gag that resolves in seconds. For longer visits test a multi-landmark trail with visible partial progress and a return shortcut. For multi-run secrets record discovered clues independently from inventory. Scale to actual travel time, combat and interruptions. Let the player return after a missed beat without losing the run.
- Provide an equivalent visual and non-colour cue for sound puzzles. Offer alternate interactions for unavailable emotes, mobility or precise input. Respect reduced motion. Do not require a particular device, date or external account for a core unlock.
- Example hint ladder for the puddles: “Some reflections sound different.” Then “The mural remembers the order.” Give the sequence only on explicit request. Delay achievement popups until the punchline is visible.
- Treat co-op individual progress and shared sequences separately. Choose who gets credit and whether one player may trigger a reveal for others. Keep expensive or distracting effects away from combat tells. Never simulate real save loss, payment, account warnings or system failures as a joke.
## Reliable delivery
Use immutable secret IDs. Filter unrelated events upstream. Feed semantic actions once with a monotonic per-stream event index. For a timer use simulation ticks excluding pauses and define the deadline. Persist discovery and pending grants together before acknowledging. Retry failed grants using the same ID. A repeated animation may be harmless but must never duplicate a reward. On load restore the latch from the canonical record or rebuild the sequence from recorded actions. Keep public hints separate from QA solutions.
Track exposed players, clue inspection, attempts, completion, repeat discoveries and reward delivery. A low completion rate among all players can reflect a rare site. Compare completion among those who saw the clue. Ask a blind tester what first looked odd and what they expected next. Preserve the surprise if the clue already works.
