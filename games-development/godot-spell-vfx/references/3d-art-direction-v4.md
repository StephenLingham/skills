# 3D-first spell art direction and advanced renderer recipes

## Wind and air
Wind is normally invisible. Communicate flow through pale tapered ribbons, dust, leaves, curved paths and moving ground streaks. Do not just recolour fire. Use a directional sweep for gusts, a narrow-to-wide helical funnel for tornadoes, a thin moving crescent for air blades, and expanding pressure rings for bursts. Set air light energy to zero unless magical emissive energy is intended. Use shadowless billboards for debris and alpha blending for non-emissive dust. Tie the animation to a spell-local clock; maintain constant velocity at the leading edge. Optional scene interaction: expose a wind vector to existing grass/cloth material parameters, with decay and no global shader changes without approval.

## 3D techniques and when to use them
- Fire: layered noise-driven flame cards, emissive core, orange secondary shapes, cool smoke and rising sparks; for real volume use the optional FogVolume shader under Forward+ only.
- Water: curved stream paths, blue/turquoise core, white foam at the edge, droplets and impact rings; optional screen refraction, not physically simulated fluid.
- Earth and ice: faceted mesh silhouettes first, then fragments and dust; grow shards sequentially along gameplay paths.
- Electricity: discontinuous, seeded branch paths, bright narrow core and short flash; do not regenerate at render rate when reduced-flash mode is required. Chain points must be supplied by gameplay, not chosen by VFX.
- Nature: curved branching geometry, foliage swirls, delayed growth and leaf particles; avoid excessive emissive green.
- Shields: hemisphere or shell, grazing-angle rim and sparse cells, impact-local ripple as a separate uniform. Use depth intersection only after renderer-specific depth reconstruction has been verified.
- Portals: opening rim and layered swirl; avoid claiming a view into another world unless a separate viewport/camera actually renders it.
- Summons: sequence ground mark, emerging silhouette, orbiting material and dissipating particles. The bundled serpent is an abstract moving mesh/ribbon, not a rigged creature or AI.
- Gravity: inward particles, contracting ring and dark center. Optional refraction demonstrates screen warping, not a physical lens.
- Large ultimates: telegraph radius, staged secondary impacts, budget capped lights and screen coverage. Use a stable seed for network reproducibility.

## Godot 4.8 trails and optional effects
Prefer native Trail3D for moving projectiles/swords when the class exists (see `native_trail_3d.gd`). It works on all renderers; GPU particle trails require Forward+/Mobile. `advanced_effect_3d.gd` implements crossed ribbons independent of that feature. Choose lifetime, width curve, colour/alpha gradient, and min-section distance; stop emission on impact, preserve old trail until decay, reset on pool reuse. Do not re-enable emission every frame. Test world-space history and teleports.

For true volumetric mist, inspect `optional/fog_demo.gd` and `optional/magic_fog.gdshader`; call only with Forward+ and volumetric fog already enabled on the scene environment. This is an optional code example, not part of default 40 presets. `optional/heat_refraction.gdshader` is a screen-reading example: animate progress and age, use a small quad and check opaque capture, transparent overlap, and render ordering. Avoid mandatory distortion, volumetrics, bloom or native 4.8-only classes in older host projects.

## Production validation
The demo is a starting point. CPU ImmediateMesh regeneration is intentionally readable; for many persistent effects cache geometry, update vertex buffers in batches, or use shader vertex displacement/GPU particles. Profile CPU and GPU separately. Compare Forward+, Mobile and Compatibility where relevant; don't change a project's renderer automatically. Make a screenshot/contact sheet of wind, water, ice, lightning, portal and shield from close, mid and far camera distances. Check silhouette against light and dark backgrounds.
