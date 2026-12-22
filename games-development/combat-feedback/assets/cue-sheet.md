# Combat cue sheet
Weapon, perspective, player action, enemy material, tick rate, target hardware and capture ID

|Event|Information to preserve|World response|Sound / HUD handoff|Overload fallback|
|---|---|---|---|---|
|Fire|Attack committed|Brief pose and muzzle direction|Weapon onset, ammo update|Keep pose|
|Hit|Target damaged|Local contact spark|Short material cue|Combine by target|
|Blocked|No damage|Shield outline|Dull impact, shield glyph|Keep glyph|
|Critical|Extra damage|Distinct impact shape|Accent and marked number|One accent per cluster|
|Kill|Threat removed|Collapse, release collision per simulation|End cue|Simplify debris|
|Hurt|Player took damage|Directional cue|Health delta and player sound|Keep direction and health|
|Warning|Avoid this area|Persistent outlined footprint|Distinct warning and edge indicator|Always preserve geometry|

Record per event: source ID, target ID, tick, onset frame, peak, end, maximum instances, camera/haptic settings, accessible equivalent and cleanup condition. Test the moment when a simultaneous heal and hit would otherwise cancel visually.
