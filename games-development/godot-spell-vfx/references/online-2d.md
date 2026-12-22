# 2D VFX sources

| Source | Effects / implementation | License and compatibility |
|---|---|---|
| [GODOT-VFX-LIBRARY](https://github.com/haowg/GODOT-VFX-LIBRARY) | 35+ particle effects, 17+ shaders; portal, chain lightning, frost, fireball trails, status and impact effects. [Demo instructions](https://github.com/haowg/GODOT-VFX-LIBRARY/blob/main/addons/vfx_library/demo/README.md). | MIT; upstream says 4.5+. Strong first choice for 4.6 action games. |
| [REEBOO Stylized 2D VFX Lite](https://github.com/REEBO0/godot-stylized-2d-vfx-lite) | Four scene examples, procedural CanvasItem shapes and GPUParticles2D: slash, explosion, sparks, pickup. | MIT; 4.4+, all three renderers according to README. Paid pack excluded. |
| [KapowFX Starter](https://github.com/tavryxlabs-lab/kapowfx-starter) | Six effects and game-feel helpers; useful for impact, shake, hit-stop, flashes, damage numbers. | MIT starter; Godot 4; check exact renderer and minor version. Paid edition separate. |
| [VFX 2D Free](https://github.com/Spyridon-Pikoulas/godot-vfx-2d-free) | Four texture-free animated effects: fire, smoke, explosion, hit spark. | CC BY 4.0; upstream tested 4.3 and 4.7 across renderers; preserve credit. |
| [GDQuest Godot Visual Effects](https://github.com/gdquest-demos/godot-visual-effects) | Classic 2D explosions, beams and trails. | Open-source project; inspect exact code/art licenses; older Godot examples need porting. |
| [Procedural Magic Circle](https://godotshaders.com/shader/procedural-magic-circle/) | Animated rings and rune-like shapes without textures. | MIT code; preview assets excluded; Godot 4, check exact renderer. |
| [Godot Shaders CanvasItem category](https://godotshaders.com/shader-type/canvas_item/) | Find fire, dissolve, slash, shield, portal and shockwave. | Per-shader license, not site-wide. Verify individual source. |

Start with the GODOT-VFX-LIBRARY and REEBOO examples for 4.6. Use KapowFX for feedback patterns, not to override existing camera or time-scale systems. Prefer local time uniforms and one-shot cleanup; use Line2D and generated textures when GPU-only methods are unavailable.
