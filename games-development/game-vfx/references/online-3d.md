# 3D VFX sources

| Source | Effects / implementation | License and compatibility |
|---|---|---|
| [REEBOO Stylized VFX Free Sample](https://github.com/reeboolabs/reeboo-stylized-vfx-free) | 3D hit spark, slash, pickup; layered shader particles and reusable scene lifecycle. [Asset Library](https://godotengine.org/asset-library/asset/5561). | MIT; 4.4+; only the three free effects. Paid spells not included. |
| [Godot Ice Spike VFX](https://github.com/358100557/godot-ice-spike-vfx) | Full procedural frost-lance experiment; crystalline meshes, frost ground path, glints, mist and shockwave. | MIT with third-party notices; tested upstream on 4.7.1 Compatibility, so port/test on 4.6; retest on 4.8. |
| [3D Procedural Magic Circle](https://godotshaders.com/shader/procedural-magic-circle-2/) | Spatial shader on a plane or quad; rotating runes, geometry, staged reveal. | MIT code; author reports 4.4/4.7 and all renderers. Preview assets excluded. |
| [GPUTrail](https://github.com/celyk/GPUTrail) | GPU ribbon trails with width and colour curves, camera-facing options. | MIT; Godot 4; prefer Forward+/Mobile, check renderer, platform and version. |
| [Godot Trail3D](https://github.com/SomeRanDev/Godot-Trail3D) | CPU-driven ribbon trails for Compatibility. | MIT with inherited notices; Rust native addon requires a build and export-platform verification; do not assume Web support. |
| [GDScript custom trail renderer](https://gist.github.com/JohanAR/d4ad3ee23a14296b73ccfc97b6cfc0dd) | Standalone 3D ribbon implementation for projectile or sword trails. | MIT per gist; Godot 4.3, check 4.6. |
| [Kiln Shader Kit](https://github.com/jamespadgett/kiln-godot-shaders) | Spatial force-field shader with Fresnel rim, intersection highlight, pulse; also toon and water shaders. | MIT code, CC BY 4.0 demo images; tested on 4.7, port/test before use in 4.6. |
| [Spellbook GD](https://github.com/Alkaliii/spellbook-gd) | 3D and 2D stylised slash shader demos. | MIT repository, possible per-file exceptions; check Godot version and asset notices. |
| [Official 3D particles demo](https://github.com/godotengine/godot-demo-projects/blob/master/3d/particles/project.godot) | CPU/GPU particle features, billboards and process materials. | Official demo; select matching host engine release, check individual asset notices. |
| [Official volumetric fog demo](https://github.com/godotengine/godot-demo-projects/blob/master/3d/volumetric_fog/README.md) | FogVolume shaders with 3D noise for magical mist, smoke and atmospheric energy. | Official demo; choose matching release; volumetric fog requires Forward+. |
| [Spatial shaders category](https://godotshaders.com/shader-type/spatial/) | Search spatial shields, plasma, portals and effects. | Per-shader license and version. |

## Additional free spell sampler (asset source, not a GitHub repo)
[SquigglyFish Elemental Spells sampler](https://squigglyfish.itch.io/godot-elemental-spells-vfx-sfx-sampler): six 3D fire/ice/lightning spells with audio, advertised CC0. Includes fireball, fire aura, ice impact, ice spikes, lightning cast and strike. Confirm the downloaded files, exact license and Godot version before copying; the other 18 spells belong to a paid pack. Do not label this a verified source-code repository.

## Renderer choices
Use a horizontal mesh for ground runes, emissive procedural meshes for energy, and world-space particle bursts for impacts. Keep a CPU/mesh-trail alternative for Compatibility; native extensions may not export to every platform. For volumetric effects use Forward+ FogVolume only when available; fall back to layered billboards or mesh shells. Verify depth-based fades and intersections on the actual target renderer. Keep glow optional and distinguish emitted appearance from real OmniLight3D illumination.

## Additional individual open-code shader references (v4)

These are links to shader code, not full standalone projects. The linked posts identify their shader code as CC0; confirm current notices before copying. Preview art and any input textures are not automatically CC0. Older examples may require porting; none have been engine-tested as part of this skill.

| Shader | Use |
|---|---|
| [3D Winds](https://godotshaders.com/shader/3d-winds/) | Wind streaks and directional air movement |
| [Wind Area Effect](https://godotshaders.com/shader/wind-area-effect/) | World-space air-zone effect |
| [Wind shader](https://godotshaders.com/shader/wind-shader/) | Wind activation and material animation |
| [3D Lightning shader](https://godotshaders.com/shader/3d-lightning-shader/) | Procedural electric bolt appearance |
| [Lightning arc](https://godotshaders.com/shader/lightnight-arc/) | Electrical arcs |
| [Lightning Ball](https://godotshaders.com/shader/lightning-ball/) | Electric spheres; uses noise textures |
| [Fire and Electric Shader](https://godotshaders.com/shader/fire-and-electric-shader/) | Elemental surface animation |
| [Pixelated Fire](https://godotshaders.com/shader/pixelated-fire/) | Billboard flames, retro style |
| [Fresnel Bubble smoke](https://godotshaders.com/shader/bubble-smoke-explosion/) | Smoke shell and explosion |
| [Spatial Ice Shader](https://godotshaders.com/shader/spatial-ice-shader/) | Ice material; older Godot version, port |
| [Parallax Ice](https://godotshaders.com/shader/parallax-ice-for-fake-depth-to-plane-meshes/) | Fake ice depth; older shader and external texture |
| [Water Ripples](https://godotshaders.com/shader/water-ripples/) | Procedural ripples and foam |
| [Animated Wave Distortion](https://godotshaders.com/shader/animated-wave-distortion-shader/) | Vertex displacement, wave effects |
| [Absorption Based Stylized Water](https://godotshaders.com/shader/absorption-based-stylized-water/) | Depth absorption and refraction |
| [Bubble/Forcefield](https://godotshaders.com/shader/bubble-forcefield/) | Noise-distorted protective field |
| [Portals](https://godotshaders.com/shader/portals/) | Portal material |
| [Vertical Dissolve](https://godotshaders.com/shader/godot-4-vertical-dissolve-shader/) | Summoning/despawn reveal |
| [Simple Dissolve](https://godotshaders.com/shader/simple-dissolve-ragdoll-tutorial/) | Dissolve and enemy death |
| [Intersection dissolve](https://godotshaders.com/shader/intersection-dissolve/) | Depth interaction; generated noise textures |
| [Improved frosted glass](https://godotshaders.com/shader/improved-frosted-glass/) | Refraction and blur |
| [Wet Character Overlay](https://godotshaders.com/shader/wet-character-overlay-rain-on-skin-hair-and-cloth/) | Water droplets and rain on surfaces |

## Engine-native alternatives (Godot 4.8)
- [Using Trail3D](https://docs.godotengine.org/en/4.8/tutorials/3d/using_trail_3d.html): standalone trails on all renderers; linked official demo in documentation.
- [GPU particle trails](https://docs.godotengine.org/en/4.8/tutorials/3d/particles/trails.html): Forward+/Mobile; distinguish from native Trail3D.
- [Godot 4.8 release](https://godotengine.org/releases/4.8/): feature/version reference.
