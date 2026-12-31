---
name: game-compass-minimap
description: Design, build, and test gameplay compasses, minimaps, and hold-to-view maps in Godot. Use for heading, world-to-map projection, objective markers, discovery rules, and map input.
---

# Compass and minimap

Decide which navigation decisions each view supports. Specify whether the compass follows the camera or movement, whether the map is north-up or player-up, what area the map shows, and whether opening it pauses simulation. Use the project's existing input and UI conventions.

## Position and direction

- Derive both displays from authoritative world positions and arena bounds. In a typical Godot 3D world where north is negative Z, map X/Z to screen right/down. Fit the map with one scale for both axes so rectangular arenas keep their proportions. Recompute the projection when the map resizes or the active arena changes.
- Use horizontal vectors for heading. Ignore camera pitch, wrap relative bearings to the shortest signed angle, and define a fallback when the forward vector has no horizontal component. A north-up map rotates the player arrow. A player-up map rotates the terrain and markers together around the player.
- Clamp off-map objectives to the map edge only when the design calls for directional hints. Distinguish an off-map arrow from a marker at that exact location. When an objective is behind a barrier or on another floor, show the accessible entrance or an elevation cue if the navigation model supports it.

## Markers and discovery

- Share a marker model between views. Give each landmark or objective a stable ID, position, type, and visibility state. Define which markers appear by proximity, which remain after discovery, and which are visible immediately. Apply discovery rules before drawing icons, labels, or directional hints.
- Mark a used location as spent or remove it according to the design. Scope discovery to the lifetime of the location. Clear stale markers when a seeded arena regenerates or the player changes regions. Give moving objectives live positions and keep marker updates independent of map visibility.
- Reserve compass space for actionable landmarks and timed objectives. Give clustered icons a consistent priority and use shapes or labels to distinguish categories alongside colour. Prefer a lightweight draw layer over a second rendered world for a symbolic map.

## Hold-to-view input

Bind a project input action and display the map while it is held in eligible gameplay states. Hide it on release, focus loss, entry into a modal, or leaving the map's region. Ensure the overlay permits movement and mouse look when the design keeps play live. On Web builds, verify that the chosen key works while the game owns focus and that the surrounding page still supports keyboard navigation.

## Checks

- Put markers north, east, south, and west of the player. Rotate through the heading seam and tilt the camera. Check bearing direction, map position, player arrow, and aspect ratio across a resize.
- Check discovery, spent markers, moving objectives, and region changes with the map both open and closed. Test the expected visibility rules at arena edges and after a new seed.
- Test press, hold, and release while moving, during a modal transition, and across focus loss. Verify the clock behavior and check that inputs recover on return to play.
