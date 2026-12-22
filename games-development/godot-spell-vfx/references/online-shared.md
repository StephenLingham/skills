# Shared 2D and 3D tools and documentation

| Source | Best use | License / constraints |
|---|---|---|
| [Maneki VFX](https://github.com/francosae/maneki-vfx) | Procedural JSON-to-shader effects, layered authoring and agent workflows, 2D/3D. | MIT code; check third-party assets. Current upstream requires Godot 4.7+, display/GPU and POSIX shell; optional reference on 4.8; not compatible with 4.6 without porting. |
| [Effekseer for Godot 4](https://github.com/effekseer/EffekseerForGodot4) | Optional external particle authoring/playback integration for 2D/3D. [Usage docs](https://effekseer.github.io/Help_Godot/v4/en/how-to-use.html). | MIT integration; check exact release, asset licenses, native binaries and export platforms. |
| [Effekseer VFX agent skill](https://github.com/kanaworksai-hue/effekseer-vfx-skill) | Optional agent-driven authoring and render verification workflows; procedural effects or flipbooks. | Check per-skill LICENSE and third-party notices; upstream verification on macOS ARM64 / Godot 4.7; not verified on Windows 4.6. |
| [GDQuest Godot Shaders](https://github.com/gdquest-demos/godot-shaders) | 2D/3D shader maths and demonstrations. | MIT code; some art noncommercial; check [LICENSE](https://github.com/gdquest-demos/godot-shaders/blob/main/LICENSE). Older examples may need porting. |
| [Godot 4 GDQuest shader port](https://github.com/frepiso/Godot-v4.x-gdquest-shaders) | Playable 2D/3D shader examples, including force field. | MIT code; check original art license and incomplete ports. |
| [Godot Shader Library](https://github.com/atticusofsparta/godot-shader-library) | Community shader mirror organised by license. | Verify original author, license and version; not all code is permissive. |
| [GodotShaders.com](https://godotshaders.com/) | Individual shader implementations and previews. | License varies by post; code license excludes preview art unless specified. |
| [Official demo projects](https://github.com/godotengine/godot-demo-projects) / [releases](https://github.com/godotengine/godot-demo-projects/releases) | Engine-maintained 2D/3D runnable examples. | Choose matching engine release, not master by default; check project and asset notices. |

## Official Godot 4.8 references (use corresponding docs for older projects)
- [CanvasItem shaders](https://docs.godotengine.org/en/4.8/tutorials/shaders/shader_reference/canvas_item_shader.html)
- [Spatial shaders](https://docs.godotengine.org/en/4.8/tutorials/shaders/shader_reference/spatial_shader.html)
- [Particle shaders](https://docs.godotengine.org/en/4.8/tutorials/shaders/shader_reference/particle_shader.html)
- [2D particle systems](https://docs.godotengine.org/en/4.8/tutorials/2d/particle_systems_2d.html) and [particle process material](https://docs.godotengine.org/en/4.8/tutorials/2d/particle_process_material_2d.html)
- [2D lighting](https://docs.godotengine.org/en/4.8/tutorials/2d/2d_lights_and_shadows.html)
- [GPUParticles3D](https://docs.godotengine.org/en/4.8/classes/class_gpuparticles3d.html) and [CPUParticles3D](https://docs.godotengine.org/en/4.8/classes/class_cpuparticles3d.html)
- [3D particle trails](https://docs.godotengine.org/en/4.8/tutorials/3d/particles/trails.html)
- [OmniLight3D](https://docs.godotengine.org/en/4.8/classes/class_omnilight3d.html)
- [Fog shaders](https://docs.godotengine.org/en/4.8/tutorials/shaders/shader_reference/fog_shader.html)
- [Screen-reading shaders](https://docs.godotengine.org/en/4.8/tutorials/shaders/screen-reading_shaders.html)
- [ArrayMesh](https://docs.godotengine.org/en/4.8/classes/class_arraymesh.html) and [SurfaceTool](https://docs.godotengine.org/en/4.8/classes/class_surfacetool.html)
- [Environment](https://docs.godotengine.org/en/4.8/classes/class_environment.html) (glow/fog) and [renderer overview](https://docs.godotengine.org/en/4.8/tutorials/rendering/renderers.html)
