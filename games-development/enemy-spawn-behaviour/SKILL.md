---
name: enemy-spawn-behaviour
description: Implement or tune enemy reinforcements that rise from underground in compact, staggered clumps, preferably ahead of the player's actual movement. Use for this spawn pattern in arena, horde, or survival games, including Godot and ports to other engines.
---

# Enemy Spawn Behaviour

Preserve the three parts of the pattern together. Enemies arrive in a real batch at one location, rise through the terrain a fraction of a second apart, and usually appear along the player's route.

## Batch the arrivals

- Use the game's existing round, wave, or population director to decide how many enemies can arrive. For a rate-based spawner, accumulate fractional credits and spend whole credits once a clump can form. Reserve slots as soon as enemies start emerging. Bound stored credits and the number of spawns per update so a stall cannot release an oversized burst.
- Start with **3–6 enemies per clump**. When the population target has only one or two slots left, allow a partial clump. Split larger batches evenly, such as seven into four and three, and choose a separate anchor for each clump. Spend credits only for enemies actually created.

## Place each clump

1. Read the player's current world-space velocity projected onto the ground plane. Use all directions below the movement threshold. Otherwise, give **80% of clumps** a first search within **60° either side** of movement. The remaining clumps search all directions. Sample once per clump so it stays together, including when the player strafes, retreats, or dashes.
2. Sample an anchor around the player. For a uniform annulus by area, use `sqrt(random(min_radius², max_radius²))`. Reserve the clump footprint by adding its radius to the minimum distance, subtracting it from the maximum, and insetting rectangular spawn bounds. If the forward search cannot fit a clump, try all directions with a bounded number of attempts. In irregular maps, validate every member against terrain, obstacles, and the game's navigation constraints. Defer the clump if no valid placement fits.
3. Arrange the members evenly around one small ring and randomize the ring's starting angle. Use the anchor itself for a single member. At radius `r` and count `n`, neighbouring ring slots are `2 × r × sin(π/n)` apart. Allow enough space for the largest two footprints to clear each other, and keep the full clump within the distance band and world bounds.

## Rise through the ground

Resolve each member's surface position before spawning. Keep its gameplay body at that position and lower its visual root far enough to hide the whole model. Stagger the rise by `member_index × stagger`; advance on the game's pausable clock with `t = clamp((age - delay) / duration, 0, 1)` and `smoothstep(t) = t² × (3 - 2t)`. Move the visual root from the buried offset to its rest position. Hide overhead UI during the rise. At completion, restore the enemy's configured collision, show its UI, and let it move and deal contact damage. Apply the same emerging state to manual target searches and impulses, which can bypass collision. Preserve the game's existing rules for global effects.

## Starting values and checks

The original flat arena uses an **18–28 unit** player distance band, a **2.6 unit** ring radius, a **0.5 units/second** movement threshold, and a **0.8 second** rise with **0.07 seconds** between members. The cube visuals start **1.5 local units** below their normal position. Tune distance, speed threshold, and depth to the target game's scale, camera, travel speed, and model bounds.

Check a real arrival in the normal game loop. Look for a visible clump at low spawn rates, sample placement for strafing, retreating, standing still, and walking into walls, and check that the last member remains in the arena and outside the minimum distance. Observe the animation before, during, and after the rise, including a pause midway. Check the population cap and collision/targeting transition if the game has those systems.

For Godot 4, use the copyable planner and lifecycle integration in [the Godot reference](references/godot.md). For another engine, use the same batching, placement, and emergence rules with the project's own coordinate system and spawning APIs.
