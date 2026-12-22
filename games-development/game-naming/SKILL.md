---
name: game-naming
description: Choose and enforce a single consistent naming style for original game items, weapons, spells, characters, bosses, maps, currencies, quests, achievements, Easter eggs, procedural affixes and translations.
---
# Give the whole game one voice
For new games use grill-me before development. Respect plan approval. For design or critique only stay within scope. Consult references/research.md for sources and limits and references/design.md for application. Run commands from this folder. Keep this guide authoritative across all content.
1. Resolve one approved project style. If unknown, ask for serious magical, playful absurd or one custom voice. Diablo II and Megabonk are contrasting tonal references. Derive original names, never transplant their catalogues. Separate alternative samples during selection. Never combine serious and silly production sets. If the project mixes styles, agree on one direction and flag outliers before renaming.
2. Create one versioned style guide and registry. Share the same vocabulary, exclusions, rhythm, spelling, rarity conventions and approved examples with every specialist. Use stable IDs for saves, code and analytics. Keep neutral functional labels clear. A humorous interaction in a serious game still gets an in-world name.
3. Run python3 scripts/names.py --self-test and python3 scripts/names.py assets/sample.json. Validate a project copy after additions, procedural generation and localisation. Inspect combinations aloud, test clipped UI, ambiguity, near duplicates and unintended jokes. Never treat a matching style tag as proof of tone.
4. Return the naming rules, catalogue by ID, proposed replacements, unresolved exceptions and verification evidence. Reject off-tone additions or ask to change the entire project style. Preserve existing saves, platform IDs and translations when changing display names.

## Implementation review
Use creator-critic-loop with the project's selected mode, default Standard. The top-level director assigns a creator and separate independent critic for Standard or higher, consolidates findings and verifies corrections within the mode budget. Economy uses labelled self-review. Assigned workers never delegate or start another loop. If independence is unavailable disclose the limitation.
Blind-review unlabelled names across categories and generated combinations. Check for drift, duplicates, misleading mechanics, spoilers, confusing pronunciation and accidental mixing.
