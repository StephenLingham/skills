# Godot integration

## Copying examples
Copy `examples/demo/vfx/` to `res://vfx/` or adapt its `preload` paths. The bundled code uses absolute `res://vfx/...` references. `spell_library.gd` is a static factory; no autoload is required.
```gdscript
const SpellVFX = preload("res://vfx/scripts/spell_library.gd")
func show_impact(pos: Vector2) -> void:
    SpellVFX.cast(self, "frost_nova", pos, pos, {"radius": 115.0, "quality": 1, "seed": 42})
```
`origin` and `target` are global coordinates. Attach effects under a dedicated unscaled world VFX Node2D. Options: `radius` pixels (rough visual radius), `duration` seconds, `color`, `intensity`, `seed`, `quality` (0–2), `particles`, `lights`, `gpu_particles`. Returns a Node2D; queue_free it for cancellation. Examples are cosmetic only. For authoritative gameplay, spawn VFX on the correct gameplay events, use actual positions, and adapt projectile timing. For per-hit effects use a separate damage event instead of relying on cosmetic travel.

## Renderer strategy
- Compatibility: analytic halos, additive blend, modest particles and 2D lights; test on Web separately. Use CPU particle fallback if GPU particle support/performance is inadequate. Do not assume glow/HDR works the same across renderers.
- Forward+/Mobile: optional HDR 2D and WorldEnvironment glow when the target supports it; keep base effects attractive without glow. Test color and exposure on the actual target. Do not set project-wide renderer or HDR options without approval.
- Screen distortion uses `hint_screen_texture` and `SCREEN_UV`. It depends on back-buffer capture and draw order. Use BackBufferCopy if needed and verify multiple overlapping effects; disable on low quality. The supplied screen shader is standalone and not enabled by default.
- 2D real light: PointLight2D needs a texture (the factory generates a radial texture) and lit receiving CanvasItems. A CanvasModulate can darken ambient lighting; apply only in a demo or with approval. Keep `unshaded` spell layers distinct from lit world sprites. Do not enable shadows by default.

## Particle architecture
Use `ParticleProcessMaterial` for GPU emission and CPU node properties for CPU emission. Use `one_shot`, `explosiveness`, lifetime, visibility rect and cleanup. Use color ramps to fade, scale curves to shrink, and keep particle textures shared. Configure one-shot emitters before starting them. For sustained effects, stop emitting and allow remaining particles to drain before freeing. The bundled custom GPU `orbit_particles.gdshader` is an optional process material illustration, not used by the demo; validate it with the target renderer. It is designed for local coordinates with a stationary emitter.

## Material and shader notes
CanvasItem shader on a generated white Sprite2D; square UVs for radial geometry, separate stretched beam quad. ShaderMaterial instances are unique per effect, shaders and textures are reused. Use explicit `progress`/`age` rather than TIME for individual casts. Additive layers use `blend_add`, fog/dark cores use `blend_mix`. Keep quad size close to effect bounds to reduce fill cost. `source_color` annotates color inputs. For noise avoid large nested loops. Use `smoothstep` with increasing edges. For production, consider batching MultiMeshInstance2D for repeated geometry and pooling only after profiling. Avoid shared animated material mutations.

## 3D adaptation
Use spatial shaders with emission and appropriate transparency/depth modes, GPUParticles3D, OmniLight3D, billboard or mesh draw passes, and actual world-space volumes where necessary. The bundled shaders are CanvasItem-only; port and test rather than copying unchanged.
