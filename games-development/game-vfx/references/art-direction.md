# Art direction and timing

Design in screen space at the actual camera zoom. Start with a strong silhouette and clear threat boundary. Use a small bright core, saturated body, restrained broad halo and sparse accent particles. Reserve white for the peak; avoid washing all layers out. A glow is not the same as a real light: a shader halo affects its own quad; PointLight2D changes nearby lit CanvasItems; HDR bloom needs a supported renderer/configuration.

| Phase | Typical timing | Purpose |
|---|---|---|
| Anticipation | 0.15–0.5 s | Contracting motes, rune reveal, tell |
| Release | 0.05–0.15 s | Sharp core, directional burst, pulse |
| Sustain | effect-dependent | Readable, animated stable shape |
| Decay | 0.25–0.9 s | Faster core fade, slower sparse debris |

For instant player casts, skip anticipation if latency harms control. For enemy attacks, synchronize the telegraph with the real hitbox and do not hide it under glow. Use easing rather than linear scaling everywhere. Use separate curves for emission, expansion and fade. Persistent spells should ramp in/out. Keep motion directional: sparks inherit projectile velocity, vortex particles spiral inward, ice shards travel outward, healing motes rise.

Style variants: **minimal vector** = 2–3 flat tones, crisp shapes, tiny halos; **storybook** = soft broken edges, muted tones, restrained glow; **arcade** = saturated additive cores, strong speed lines; **painterly** = layered low-frequency noise, asymmetric silhouettes. Match existing character outlines and palette; do not make every effect neon.

Accessibility: offer reduced flashes/shake, avoid rapid full-screen contrast, use distinct shapes as well as colors. Keep camera shake optional and bounded. Do not alter gameplay timing with a global time-scale change just for VFX.
