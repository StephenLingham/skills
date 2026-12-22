# Example and source catalogue

All bundled gallery code is original. External entries are pointers, with no external code or media bundled. Record exact source URL, title, author, version/date checked, code and asset licences separately, required credits, edits, target renderer tested and fallback in the project ledger. For any uncertain rights use only the general technique or seek permission. For MIT code preserve its copyright and permission notice. CC0 code markings do not cover screenshots, models or supporting textures. Recheck current source terms at use time.

## Examples to study
|Source and author|Technique and possible target|Reuse decision|
|---|---|---|
|[3D bubble shield](https://godotshaders.com/shader/3d-bubble-spatial-shield-shader/) by Miisannn|Spatial edge highlights, test oblique angles on a sphere|Code labelled CC0|
|[Random 2D lightning](https://godotshaders.com/shader/random-2d-lightning-strikes/) by danielathome19|Godot 4 Sprite2D, vary branching while limiting flashes|Code labelled CC0|
|[Stylized grass](https://godotshaders.com/shader/stylized-grass-with-wind-and-deformation/) by GDQuest|Wind deformation, pin roots with a height mask. Check legacy syntax before Godot 4 use.|MIT code, check texture terms|
|[Vertical dissolve](https://godotshaders.com/shader/godot-4-vertical-dissolve-shader/) by JamScars|3D noise threshold, moving emissive edge, test extent on scaled meshes|Study only until licence verified|
|[Raymarching primitives](https://www.shadertoy.com/view/Xds3zN) by iq|Use distance functions to sketch a portal. Prefer a bounded mesh or baked mask in crowded play.|Study only, verify individual source and channel rights|
|[3D distance functions](https://iquilezles.org/articles/distfunctions/) by Inigo Quilez|Compare primitive shapes for magical geometry|Study only, check per-example rights and availability|
|[Fractal noise](https://thebookofshaders.com/13/) by Patricio Gonzalez Vivo and Jen Lowe|Combine decreasing amplitudes for fire and clouds. Reduce octaves first on mobile.|Study only, check each snippet|
|[Volumetric fog demo](https://github.com/godotengine/godot-demo-projects/blob/master/3d/volumetric_fog/README.md) by Godot contributors|Forward+ environment comparison, replace volume with cards on weaker targets|Check the matching release, folder and asset-specific licences|
|[Distortion shield](https://realtimevfx.com/t/distortion-shield/30428) by EliasAyberk|Observe refraction, compare to cheap rim-only version|Visual reference only|
|[ShaderFrog](https://shaderfrog.com/)|Optional discovery for material composition. Check author, graph inputs, dependencies and export terms manually.|Index only, no verified example or reuse rights|

## Recipe selection
- Magic and energy. Start from ward.gdshader for a moving shield. Use an unwrapped radial mask for portals, animated bands for beams or a compact glow texture for a swarm of bolts.
- Elemental and environmental. Layer two scrolling noise channels for fire, use fractured cell borders for ice, deform water or grass vertices with world phase. Bake expensive procedural noise for repeated objects.
- Combat. Drive a short impact flash with an event age. For dissolve compare a bounded noise value to progress and highlight a narrow surviving strip. Test both endpoints for stray pixels. A disappearing model must not make an active enemy invisible.
- Material and stylisation. Try a stepped light ramp, a low-cost view-dependent crystal or a restrained silhouette outline. Use heart.gdshader for unlit values. Test depth and readability in both shadow and sun.
- UI. Use sigil.gdshader as a ring drawing example. For rarity shimmer, slide a narrow diagonal band through the icon alpha and preserve focus contrast. Distinguish rarity by shape too.
- Distortion and post-processing. Constrain heat haze or shockwave offsets to a mask, suppress at screen edges, keep UI independent and support a non-warping ring. Start with built-in bloom or colour correction where available.
