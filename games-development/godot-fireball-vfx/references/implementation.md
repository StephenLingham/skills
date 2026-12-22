# V3 fireball implementation reference

## Visual timing and scale
The approved browser demo loops every 3.6 s. Charge 0–0.85 s; travel 0.85–2.10 s; impact decay 2.10–3.05 s. Actual gameplay should determine charge length, movement, collision and damage. Demo distance 6.75 world units; core radius about 0.32; charge rings major radius 0.92 shrinking to 0.64, minor radius 63% of major. Scale all lengths with the projectile. Demo brightness 125%, particles 85%, smoke 65%, beams/rings 85%.

## Godot architecture
Suggested components (adapt to existing code):
- ChargeVFX (Node3D): attached to the staff socket; core, inward streaks, orbit meshes and orbiting sparks. Drive charge progress from gameplay; hide/cancel on interruption.
- ProjectileVFX (Node3D): visual child of the moving projectile. Core and local surface sparks; world-space trail emitters. On impact stop emission, detach or hand off surviving trails while preserving global transforms.
- ImpactVFX (Node3D): spawn at the actual contact point, play once, release after longest particle lifetime. Use the game arena's up vector (normally +Y) and spread in its perpendicular plane.

## Core and lighting
Use a small unshaded emissive sphere, or camera-facing soft gradient quads, with a compact white-hot centre and layered orange halo. Recommended reference colours #fffde9, #fff2a3, #ffac16, #ff9f19, #ff4b06. For HDR Forward+/Mobile use emission/brightness above 1 and existing environment glow if available. For Compatibility or when glow is off, layered additive gradient quads provide a visible fallback. Never rely on bloom alone. Optional short-range OmniLight3D; limit simultaneous lights, particularly shadow-casting lights. The preview uses simulated light, not actual engine lighting.

## Additive polygon particles
Use the three included SVGs as camera-facing QuadMesh textures or generate equivalent polygon meshes. Use one emitter per texture or an atlas/mesh variant approach if it reduces overhead. `GPUParticles3D` process material handles velocity, scale/colour curves and angular velocity; draw material handles blending. Use `local_coords = false` for flight trails. Additive (`blend_add`), unshaded, transparent, no depth writes, normal depth testing. Each particle has a bright inner polygon and orange/yellow shell; a small soft halo is optional. Independent emissions, not a continuous stretched trail. Reference colours: petal #ff811c, shard #ffb53c, star #ffe48b, inner #fff2b7.

Reference flight: 190 emission events over 1.25 s (~152/s total in full demo), lifetime 0.27–0.65 s, size 0.04–0.17 world units, initial radial offset 0.10–0.29; drift away from the travel direction by 0.3–1.2 units/s plus a small upward 0.25 units/s, radial velocity 0.4–1.1 units/s. Fade opacity linearly and shrink to ~20% of initial size. Surface sparks: ~32 around core; reduce for high fire rates. Use consistent seeded variation and emission based on elapsed time/distance rather than frames. At production scale consider much smaller counts (e.g. 24/48/80 active trail particles per projectile at low/medium/high), verified through profiling.

## Smoke
Separate emitter using soft radial alpha mask. Charcoal #353d45, subtle opacity with sin(pi * normalized_age) curve, lifetime 0.48–0.8 s, scale grows ~0.13 to 0.42; modest back drift and up velocity ~0.8 units/s. Reference 72 emissions per flight (~58/s). Keep sparse and behind the fire; no additive smoke. Soft particles/depth fading only if supported; otherwise reduce opacity and size. Disable smoke at low quality if necessary.

## Inward charging streaks
Use ~22 deterministic directions sampled on a sphere. For direction d and phase f = fract(charge_age * 2.1 + random_offset):
- head = cast_origin + d * (0.16 + 2.0 * (1 - f))
- tail = head + d * (0.25 + 0.48 * f)
- alpha = sin(pi * f) * charge_strength
Use a narrow camera-facing tapered quad or procedural beam strip, faint orange at tail, pale yellow-white at head. Additive blending. Animate head toward the centre, not outward. Shrink the streak field with spell scale; ensure beams do not imply a damage area.

## Rotating orbital ellipses
For ring j=0,1,2 use a local 3D ellipse with major R=0.92-0.28*k, minor 0.63*R, where k is normalized charge. Plane yaw = j*TAU/3 + age*(1.8+j*0.2). Plane tilt = 0.85+j*0.32+sin(age*3+j)*0.2. Given angle a, A=R*cos(a), D=0.63*R*sin(a):
```
Vector3(A*cos(yaw)-D*cos(tilt)*sin(yaw),
        D*sin(tilt),
        A*sin(yaw)+D*cos(tilt)*cos(yaw))
```
Sample 48–64 segments using a thin tube mesh or view-facing strip (not a flat overlay). A scalable implementation can animate a ring node transform rather than rebuild mesh each frame. Add bright orbiting point at angle age*(5+j*1.3)+j*TAU/3 and a ~1.25 rad luminous trailing arc. Thin orange outer halo and pale gold core. Fade multiplier min(1,k*3)*min(1,(1-k)*8). Stop at release. Use additive, depth-tested rendering; rings must look correctly inclined from any camera angle.

## Horizontal radial collision burst
At actual hit position, emit about 100 mixed polygon sparks at high quality (reduce for frequent hits). A separate emitter should have no strong upward velocity and no upward gravity compensation. For deterministic particle angle theta, normalized time q, per-particle range v in [1.1,3.7]:
```
d = v * (1 - pow(1-q, 1.55))
position = hit + Vector3(cos(theta)*d, jitter*0.35*d, sin(theta)*d)
```
Here jitter in [-0.5,0.5] gives small height variations; for non-Y-up arenas use an orthonormal basis of the ground plane. Clamp to gameplay scale, orient elongated sparks along the outward direction when practical. Fade alpha as pow(1-q,0.7), size as pow(1-q,0.65). Add short orange flash and faster-decaying white core; no upward splash or obligatory shockwave. Use actual collision event; the browser uses a fixed demo target.

## Validation
- Import and run in the project's installed Godot version; verify all shaders, SVG imports, scene scripts and lifecycle.
- Example commands from project root: `godot --headless --path . --editor --import` (check executable and supported CLI flags first); `godot --headless --path . --quit-after 120`; launch normally for visual checks.
- Verify actual camera, overhead and side views; charge rings and streaks; world-space particle trail; horizontal impact; cancelled casts; repeated impacts; pooling; pause; no orphan nodes; no unexpected damage/physics changes.
- Capture at least one charge, flight and impact frame; compare visually with browser reference. Test without bloom and profile concurrent casts at representative hardware/renderer.

This skill bundles a visual reference, assets and shader starting points, not an engine-tested complete Godot scene. The shaders must be compiled and adapted in the target project.
