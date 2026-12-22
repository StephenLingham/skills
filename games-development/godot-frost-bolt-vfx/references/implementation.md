# Frost Bolt — implementation recipe

## Timing and scale
Reference loop 3.6 s: charge 0–0.85 s; flight 0.85–2.10 s; impact 2.10–3.05 s. Travel 6.75 world units; surface particle radius ~0.32. Use actual gameplay events and scale, not the demo timer, for hit and damage. Default brightness 125%, energy/rings/beams 85%, mist 65%.

## Core and light
Rotating six-sided elongated bipyramidal ice crystal, aligned with travel; pale icy faces and restrained white centre. Preserve the faceted silhouette even without glow. Build the crystal as an ArrayMesh with six equatorial vertices and two tips at +0.56 and -0.46 along local forward; equator radius 0.27, offset +0.04. Assign alternating icy face colours and rotate around the forward axis (demo ~6 rad/s). Map local forward to actual projectile velocity. Keep a translucent additive halo around the opaque faceted mesh. No physical collision on this visual mesh.
Palette #178eea, #68dfff, #25aaff, #b8f8ff, #f5ffff. For HDR renderers use emissive brightness above 1 with existing glow if enabled. For Compatibility, use multiple additive gradient quads so the core remains readable without bloom. Optional small OmniLight3D with no shadows, budgeted for concurrent spells.

## Trail and mist
Use included ice-shard, snowflake and star-spark SVGs on billboarded QuadMeshes (or equivalent polygon meshes). Use separate emitters per shape, or an atlas with appropriate UV selection. Additive unshaded draw material, normal depth testing and no depth writes. Flight demo: 190 emission events over 1.25 s, particle lifetimes 0.27–0.65 s, initial sizes 0.04–0.17 units, radial offsets 0.10–0.29, backward drift 0.3–1.2 units/s, lateral spread velocity 0.4–1.1 units/s. Shrink toward 20% of original size and fade. Spawn in world space; don't move old particles with the bolt. Surface particles ~30. Tune counts at real arena zoom (e.g. 24/48/80 active trail particles per projectile). Separate mist emitter: 72 emissions in demo, lifetime 0.48–0.8 s, size ~0.13–0.42, gentle back drift and slight upward motion. Alpha blend, use soft radial mask, opacity follows sin(pi*normalized_age), tint #a2c9df. Reduce mist first when overdraw is high.

## Charge beams
Sample ~22 seeded directions d on a sphere. For f = fract(charge_age * 2.1 + random_offset), head = origin + d*(0.16+2*(1-f)); tail = head+d*(0.25+0.48*f). Fade sin(pi*f)*charge_strength; use tapered additive view-facing strips, #178eea tails and #f5ffff heads. Motion is inward. Scale by spell size.

## Orbits
2 ellipses, major R=.82-0.28*k, minor 0.63*R, k=normalized charge. For ring j: yaw=j*TAU/3+age*(1.8+j*0.2), tilt=0.85+j*0.32+sin(age*3+j)*0.2. For orbital angle a, A=R*cos(a), D=0.63*R*sin(a):
```
Vector3(A*cos(yaw)-D*cos(tilt)*sin(yaw), D*sin(tilt), A*sin(yaw)+D*cos(tilt)*cos(yaw))
```
Use 48–64 segment thin tube/strip geometry in actual 3D space. Animate ring transform rather than rebuilding each frame where possible. Bright moving point at age*(5+j*1.3)+j*TAU/3, trailing arc ~1.25 rad; outer colour #178eea, inner #b8f8ff. Fade min(1,k*3)*min(1,(1-k)*8). Stop on release/cancel.

## Impact
Horizontal radial ice shatter: outward shards, snowflakes and sparks; short ground-plane radial ice streaks (12 directions) fade quickly. No upward fountain or lingering ice unless gameplay requests it. At actual contact point, sample horizontal directions theta, range v in [1.1,3.7] units, time q normalized to impact lifetime. Radial distance d=v*(1-pow(1-q,1.55)); position=hit+Vector3(cos(theta)*d,jitter*0.35*d,sin(theta)*d), jitter in [-0.5,0.5]. For other up axes use the arena plane basis. ~100 particles at high quality, fade pow(1-q,0.7), size pow(1-q,0.65). Bright flash fades faster than particles. Scale footprint to actual gameplay and avoid upward velocity. Ground streaks extend from 0.65*r to r with r=2.3*q; fade with 1-q.

## Godot validation
Use Node3D charge socket, moving projectile visual and one-shot impact nodes. Detach or pool trails with global transform preserved; release after longest lifetime. Import SVGs and set shader sampler parameters explicitly. Run `godot --headless --path . --editor --import` and `godot --headless --path . --quit-after 120` (adapt executable/flags to installed version). Render from actual gameplay camera, overhead and side; test without bloom, repeated casts, interruption, overlap, pooling and pause. Capture phases and profile concurrent particles. These are templates; no Godot executable was available in the packaging environment.
