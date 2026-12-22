# 3D implementation guide

Select this guide when the host project uses Node3D, Camera3D or world-space effects. Do not translate 2D coordinates directly into 3D. Use metres/world units, Y-up and an explicit ground surface/normal; the demo assumes a flat XZ ground. Preserve the existing renderer and lighting setup.

## Starting point
- `examples/demo3d/project.godot` is independent of the 2D project and has no authored assets or addons. Start in Compatibility with CPU particles; optionally test GPU particles and Forward+.
- `vfx/spell_library_3d.gd` exposes `cast(parent, kind, world_origin, world_target, options)` returning a Node3D; use a world-aligned VFX parent with unit scale. The effect owns its meshes, materials, particle emitters and lights and cleans up on completion.
- Options: radius (world units), duration (seconds), color, quality (0–2), seed, lights, gpu, particles. `cancel()` removes the effect. Geometry is deterministic from seed; particle simulation is not guaranteed deterministic across renderers. These are VFX only; no damage, movement or collisions.
- The fifteen profile names match the 2D library; implementation and scale differ.

```gdscript
const VFX3D = preload("res://vfx/spell_library_3d.gd")
func cast_frost(origin: Vector3, target: Vector3) -> void:
    VFX3D.cast($WorldEffects, "frost_nova", origin, target,
        {"radius": 3.0, "duration": 1.8, "quality": 1, "lights": true})
```

## Techniques
| Layer | 3D implementation |
|---|---|
| Ground telegraph | Horizontal QuadMesh spatial shader; offset slightly above floor. For slopes align to normal; for uneven ground use projected geometry or Decal when renderer supports it. |
| Bright core | Unshaded emissive SphereMesh/CylinderMesh; additive shell around a smaller opaque bright core if necessary. |
| Particles | GPUParticles3D and ParticleProcessMaterial, or CPUParticles3D fallback; use low-poly meshes or generated radial textures on billboard quads. Use visibility AABB, local/global coordinates deliberately, and lifetime-aware cleanup. |
| Lightning | Seeded jagged mesh segments or ImmediateMesh ribbons, short branching arcs and bright impact. Avoid recreating large meshes every frame. |
| Beams | CylinderMesh along origin/target direction, layered core and shell, endpoint burst. |
| Trails | Procedural mesh/ribbon history for Compatibility; test RibbonTrailMesh/TubeTrailMesh with GPU trails on supported renderers. |
| Environmental response | OmniLight3D short pulses, no shadows by default; cap concurrent lights. Use project-owned WorldEnvironment glow only if permitted. |
| Distortion | Optional spatial shader with hint_screen_texture; screen reads may omit transparent objects. For depth-aware intersections reconstruct using renderer-correct NDC and inverse projection. Never disable depth test globally. |
| Volumetrics | Forward+ volumetric fog/FogVolume optional; fallback to layered quads, transparent mesh and particle effects. |

## Renderer, camera and performance
- Spatial shaders in the sample are unshaded, additive and depth-tested (depth_draw_never prevents writes, not tests). Transparent sorting, intersecting geometry, near clipping and overdraw need visual testing. Consider an opaque core and conventional alpha smoke for the production version.
- HDR emission and bloom are enhancements, not a requirement for recognition. Check both dark and bright scenes, first/third-person and top-down perspectives where relevant. Avoid large transparent quads covering the full viewport.
- For persistent shields or auras implement start/sustain/stop with explicit local age. Use a ring/mesh history rather than a single shared material for per-cast parameters. For many casts pool effect objects and generated meshes; the demo uses straightforward allocation instead.
- Test both particles paths, shadows disabled, 20+ simultaneous effects, target camera distance, and off-screen culling. Keep quality budgets in the host project. Use fixed gameplay telegraph timing independent of visual quality.
- Use `references/validation.md` in both project roots. The 3D examples are starter implementations, not engine-verified renders.

## Official documentation
- https://docs.godotengine.org/en/4.6/tutorials/shaders/shader_reference/spatial_shader.html
- https://docs.godotengine.org/en/4.6/classes/class_gpuparticles3d.html
- https://docs.godotengine.org/en/4.6/classes/class_cpuparticles3d.html
- https://docs.godotengine.org/en/4.6/tutorials/3d/particles/creating_a_3d_particle_system.html
- https://docs.godotengine.org/en/4.6/tutorials/3d/particles/trails.html
- https://docs.godotengine.org/en/4.6/tutorials/3d/standard_material_3d.html
- https://docs.godotengine.org/en/4.6/classes/class_omnilight3d.html
