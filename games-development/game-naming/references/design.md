# One naming voice per project
## Establish the contract
Inspect existing approved names, glossary and brief. Ask through grill-me once per new game if tone is unresolved. Offer solemn arcane fantasy, playful absurdity or a custom direction defined by the player. If the brief mixes incompatible tones, resolve which dominates before generating production names. Follow an approved choice without asking again. Never let different agents select styles independently.
- Record one style ID, locale, audience, three voice adjectives, preferred imagery, banned devices, spelling and case rules, category patterns, UI length targets and approved examples. Keep the master catalogue and glossary in the project, not in a shared skill. Give all creators the same current version. Reopen on a project-wide style change and audit every affected string.
- Apply the chosen voice to items, weapons, evolving forms, heroes, enemies, bosses, status effects, currencies, shops, landmarks, biomes, quests, lore, achievements, hidden content and Easter eggs. Factions vary motifs within the same voice. Controls, numbers, warnings and effect descriptions stay plain and accurate. No out-of-tone exception for high rarity, secrets or temporary events.
- Each entry has a stable ID, type, approved style and display name. Track intent, family, effect tags, localisation key and revision separately when useful. Keep save references, trigger order, multiplayer IDs and RNG independent of translated display text.

## Distinct directions for the same mechanic
Choose one column for an entire game. The columns are alternatives for planning, never a shared drop pool.

|Role|Solemn arcane|Playful absurdity|
|---|---|---|
|Piercing ice weapon|Rimeglass Lance|Icicle Dispenser|
|Evolved weapon|Rimeglass Lance of Vespers|Icicle Dispenser Deluxe|
|Cold aura charm|Reliquary of Still Breath|Pocket Draught Excluder|
|Hero|Orren the Veilkeeper|Nell No-Mittens|
|Boss|The Thawless Prior|Deputy Slushbucket|
|Currency|Vigil Shards|Fridge Magnets|
|Landmark|Chancel of White Ash|The Freezer Aisle|
|Secret achievement|Silence Beneath the Bell|Defrost at Your Own Risk|

Arcane: build a small lexicon tied to the world's ritual, material and geography. Use restrained noun pairs, a named custodian or a short epithet. Reserve titles for standout pieces. Avoid modern brands, slang, jokey kitchen appliances and meaningless chains of apostrophes. Give a secret a lore revelation or subtle visual surprise rather than changing voice.
Playful: use concrete objects, rhythmic sounds, mock job titles or harmless exaggeration. Prefer one joke a player can repeat aloud. Avoid solemn occult epithets, gratuitous shock humour and jokes dependent on a third party's character. Keep the same comedy premise at legendary tier. Check puns in every release language.
Custom: select a coherent metaphor and define what is outside it. For a calm maritime world, use practical seafaring language, short nouns and weather signs. An example sequence is Tide Gauge → Deepwater Gauge, found at Westmark Pier. Do not blend the other two registers.

## Generate and inspect
1. Start from function. List type, recognisable family anchor, effect, lore owner and rarity. Generate several different candidates under the one approved style, compare them against nearby entries, then nominate one. Keep sounds and first few letters distinct for quick spoken callouts and narrow HUDs.
2. For procedural entries partition vocabulary by approved style, locale, category and eligible effects before combining. Choose one grammar, e.g. material + implement + optional provenance. Enforce compatible morphology, suppress repeated roots, contradictory elements and incorrect effect implications. Preserve family anchors through evolutions. Use a naming-only RNG or a stable lookup. Persist the chosen tokens or localisation key. Bound retries and use a preapproved fallback when the space is exhausted.
3. Run python3 scripts/names.py assets/sample.json on the provided example or a project copy. Supply a separate catalogue per locale. Set style.id to one slug and each entry's style to that slug. forbidden lists exact tokens or phrases, not substrings. max_chars is a preliminary character budget. This tool flags duplicate IDs, normalised duplicate names, blank fields, wrong styles, listed phrases and length overruns. It cannot infer tone, humour, pronunciation, trademark status or rendered fit.
4. Test excluded styles with a deliberate mismatch. Review all generated combinations for small pools and stratified samples for large pools. Read names aloud and check generated forms, narrow cards, screen readers and localisation in context. Use a native reader for culturally dependent jokes. A corrected catalogue should have zero accidental cross-style names. Keep printed player-facing lists spoiler-free.
5. Hand game-ui approved strings, game-easter-eggs the same voice and spoiler rules, and the director an ID-to-name table with short reasons for revisions. Include a human judgement of the hardest borderline names alongside linter results. A mechanically valid outlier still fails tone review.
