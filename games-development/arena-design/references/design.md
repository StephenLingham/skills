# Build and test an arena

## 1. Block out the decision
Draw a directed graph with stable node IDs, landmarks, spawn, win condition and side objectives. Give each edge travel time, clearance, incline, direction, camera risk, movement requirements and return options. Use the slowest starter with no optional upgrades. Measure actual walking, climbing, airtime and interaction delays. For estimates use length / speed plus fixed delays. Add combat delays from traces separately. Estimate side trip cost by subtracting the direct leg from the trip via the attraction, ending at the same point. Include the return leg for dead ends.

Start with an outer circuit, two cross-links, a defensible but permeable meeting ground and an optional overlook. At each major fork communicate what can be gained, how long it takes and what threatens the route. Example at 6 m/s on level ground:
- A 120 m causeway reaches the objective in 20 s. Ranged attacks pressure the exposed centre.
- A 174 m market route plus a 3 s interaction takes 32 s. The detour costs 12 s and offers healing but narrows escape choices.
- A 90 m cable route with a 5 s activation takes 20 s on paper. Give it a distinct scouting benefit and a visible commitment point. Test whether repeated use trivialises the lower route.

Check that each spawn reaches mandatory goals, can recover from one-way drops and can leave after events. Test the reverse direction, state changes and time windows. A route requiring the key behind its own gate fails even when the unlabelled graph is connected.

## 2. Shape movement and sight
In 3D test slopes, stair collisions, headroom, overhangs, jump landings, fall recovery, camera compression, enemy pursuit and vertical targeting. Measure jump range in the actual controller from standing and running starts. Reserve a margin for input error. Show the landing before takeoff. In 2D protect diagonal escapes and test the narrowest supported viewport. Prefer wide corners near elite attacks. Allow slower players to decline time trials. Provide ground approaches to essential objectives. Test controllers as well as keyboard input.

Pair each region's silhouette with a tactical function. A tilted aqueduct identifies the shortcut and reveals patrols. Broken arches interrupt ranged attacks while leaving side exits. Place reward cues at eye height along common approaches. Check readability at maximum effect density, with audio muted and in greyscale.

## 3. Place interactions reproducibly
Allocate fixed guarantees before random bonuses. Reserve quest dependencies, safe activation areas and boss footprint first. Partition eligible sockets by region and capability. Filter unreachable, submerged, occluded, overlapping, out-of-bounds and enemy-only sockets. Verify a route to the interaction point with the player's collision shape and legal traversal, not just a nearby navigation polygon. Separate layout, encounter, loot and cosmetic random streams.

Use assets/arena.gd choose(sockets, origin, requested, clearance, spacing, run_seed). Pass a dictionary from stable String IDs to finite Vector3 positions in one coordinate system. For 2D map coordinates to Vector3(x,0,y). Distances are Euclidean. The greedy pass sorts IDs before sampling and may underfill a feasible layout. It checks spacing only within a call. Filter against all prior reservations externally. For mandatory quotas use a bounded search and a tested fallback layout. Log the seed and shortfall. Never relax clearance or accessibility. Revalidate routes and marker positions after placement. Store the selected IDs and layout version for saves. Do not assume identical RNG across engine versions.

## 4. Create meaningful encounters
Offer immediate, delayed and uncertain rewards. Put a guaranteed low-value cache at an exposed crossing, a choice shrine off the path, and a risky optional vault beyond. Give every time-limited event an arrival allowance and an explicit failure state. Supply the spawn director with valid approach sectors and no-spawn volumes for menus, landings and escape paths. Ask the enemy specialist to verify that elite attacks fit. Ask the luck specialist for expected value by source and the item specialist for usefulness by build. Compare an explorer, a perimeter runner and a camper on matched seeds.

## 5. Navigation and secrets
Use a single marker registry keyed by stable IDs for HUD, minimap and expanded map. Distinguish hidden, hinted, discovered, active, pinned, exhausted and expired states. Keep objective status separate from discovery. Show above/below, entrances and access requirements. Route toward the reachable stair or portal instead of a point behind a cliff. Verify north, rotation, zoom, edge clamping, aspect ratios, overlapping markers, map pause rules, controller focus and reload. Avoid revealing undiscovered secrets via pins, tooltips or path previews.

Example side quest: restore two wind vanes to reveal the wind direction at a bridge. Following drifting seeds to a side ledge uncovers a bell. Ringing it trades immediate shelter for a brief tailwind. Ringing it in calm weather reveals a sleeping moth as a cosmetic Easter egg. Guarantee the vanes and a return path, allow either order, mark completion once, and test interrupted interaction, event expiry, restart and duplicate rewards. Define which discoveries persist across runs.

## 6. Decide what to change
Log timestamp, seed, build, position, region, movement state, available choices, clue exposure, map opens, interaction result, damage and reason for abandoning an objective. Compare median and p90 time to a meaningful discovery, longest unrewarded travel including censored runs, visit-to-use ratio, route share, forced hits and frame time. Sample rapid, slow and no-mobility kits across seeds. Test the worst cases visually, including vertical overlaps and blocked views. If players miss a branch, vary its cue before buffing rewards. If they see it and refuse, test time cost or hazard. Confirm subjective motivation with human play. Return the graph, placement rules, seed list, failed routes, fixes and remaining uncertainties.
