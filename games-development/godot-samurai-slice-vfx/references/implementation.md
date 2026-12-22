# Implementation reference — Samurai Multi-Slice V3

## Event and timing
Use `play_death_batch(target_snapshots, attack_seed, options)` as a visual-only interface. Each snapshot contains frozen mesh pose or mesh instance, global transform, local torso pivot, bounds, materials, and optional actual attack direction. Capture before gameplay removes the enemy. Do not trigger kills from the visual timer. Suggested defaults for a stylised enemy about 2 world units tall:

| Parameter | Starting value |
|---|---|
| Targets in preview | 3 (1–5 selectable) |
| Per-target stagger | 0–0.025 s |
| Slash sweep | 0.075 s |
| Slash afterimage | fade by 0.14 s after cut |
| Slash intensity | 0.4 (alpha multiplier, no emission boost) |
| Droplets | 55–75 per target (quality dependent) |
| Emission duration | 0.018 s |
| Normal launch speed | 2.8–6.3 units/s |
| Tangential velocity | ±1.7 units/s per tangent |
| Gravity | 20–22 units/s² downward (visual only) |
| Droplet half-width | 0.028–0.088 units |
| Separation offset | ~0.65 units max per half |
| Half visual lifetime | 1.8 s, last 0.35 s fading |
| Ground stain lifetime | ~2–3 s in preview, configurable in game |

Scale distances, velocity and gravity linearly with enemy size to retain timing. Use actual hit time as t=0; demo wind-up is not a required attack delay. Allow time scale and pause to follow project policy.

## Distinct random planes
Use a seeded `RandomNumberGenerator` per attack. For N targets, shuffle target order, choose a shared random phase φ in [0,π), then sample each angle θ = φ + π(i + random(0,0.85))/N. Add random azimuth jitter ψ in approximately [-0.625,0.625] radians. In a chosen local frame form n = normalize((sin θ cos ψ, cos θ, sin θ sin ψ)). n and -n describe the same geometric plane, so when validating uniqueness compare abs(dot(n_i,n_j)), not just dot. For larger batches distribute angles as feasible; don't retry unboundedly. Derive u = normalize(n cross reference_axis), switching the axis if nearly parallel; v = n cross u. Place plane through torso pivot. Check that each side contains a meaningful portion of the body; retry boundedly or use a validated preset if needed. Cache per death.

## Mesh cutting
- For each triangulated mesh surface, work in its local coordinate system. Convert the world plane correctly under nonuniform scaling (normal transforms with transpose of the local-to-world basis); preferably bake scale into the visual mesh before cutting. Freeze the current pose for skinned assets, or use authored/pre-sliced variants if CPU pose extraction is unavailable. Do not slice bind-pose geometry and claim it matches the posed enemy.
- For each triangle and side s in {-1,+1}, evaluate signed distances d=s*n.dot(vertex-pivot). Clip the polygon against d>=-epsilon. On a crossing edge A→B interpolate with t=dA/(dA-dB), carrying position, normal, UV, vertex colour and tangent as appropriate. Renormalise directional attributes. Triangulate clipped polygon with consistent winding and rebuild per-material `ArrayMesh` surfaces. Handle near-zero edges and degenerate triangles.
- Collect intersection segments once (not a single unsorted point cloud). Weld endpoints within a scale-relative tolerance; build closed contour loops per connected component. For a convex loop, a centroid fan may work; for concave loops and holes use proper polygon triangulation in the plane basis. Preserve holes. Cap both halves with opposite outward normals (-s*n), flat muted material and planar UVs. Test cap winding against Godot's clockwise front-face convention. Non-manifold/open geometry may need pre-authored variants; avoid silently filling invalid loops.
- Use two visual Node3D or RigidBody3D halves. Centre their pivots appropriately while preserving their initial world pose. Give each opposite normal impulse plus small angular variation; use cheap collision proxies if physics-enabled. Otherwise use analytic trajectories with floor clamp and a settling rotation. The demo uses simplified separation rather than full rigid-body contacts. Disable damage and AI on death; do not let cosmetic chunks interfere with gameplay collision.
- Cache pre-sliced variants for common enemies, cap per-frame runtime cuts and use profiling to decide whether to move pure geometry preparation off the main thread. Create/update scene and rendering resources on the main thread unless the relevant API explicitly supports otherwise. If necessary queue visual creation without delaying authoritative death logic.

## Subtle slash
Construct a short tapered ribbon in each individual plane using u/v coordinates through the cut origin. Sweep its leading point in ~75 ms, leave a thin trailing accent, fade promptly. Use an unshaded alpha-blended material with normal depth test and no depth write, desaturated silver-blue (#d5e4eb) and a muted outer accent (#99c4d7). Use low opacity (default 0.4); no additive overbright core or bloom dependence. Ensure slash is visible even at top-down angle; consider a tiny local hit tick if edge-on, not a screen-wide effect.

## Blood particles and splats
Sample cut-cap triangles weighted by area (uniform barycentric sampling), not arbitrary points outside the actual cap. For each droplet choose side s, normal velocity s*n*random(2.8,6.3) and tangential jitter u*random(-1.7,1.7)+v*random(-1.7,1.7). Start close to cap and transform velocity to world space. Use gravity Vector3(0,-20,0) adjusted for scene scale. Align a small tapered droplet billboard or mesh to projected velocity; rotate and shrink subtly. Standard alpha or opaque lit materials work for droplets; avoid additive red glows. Colours: deep #751b2d, red #c23243 and restrained highlight #ef666a. Use `GPUParticles3D` one-shot in world space (`local_coords=false`) for scalable airborne visuals. For exact cap sampling or landing callbacks use CPU scripted droplets with pooled meshes/MultiMesh, or a separate deterministic landing sampler; GPU particle collisions do not provide arbitrary per-particle gameplay callbacks. Do not duplicate visible drops when combining approaches.

For flat ground, solve y0 + vy*t - 0.5*g*t² = floor_y; positive t = (vy + sqrt(vy² + 2*g*(y0-floor_y)))/g when origin is above floor. For variable terrain use ray/shape casts or a collision-aware simulation. Spawn a small irregular stain at the actual landing point aligned to surface normal. Godot Decal nodes require a compatible renderer; use a thin offset textured mesh for Compatibility. Avoid z-fighting and placement on unsupported surfaces. Limit stain count and fade/pool them. No detailed anatomy required.

## Validation checklist
- [ ] Godot headless import and project startup; no script/shader errors.
- [ ] 1, 3, 5 and stress-batch deaths; actual confirmed gameplay deaths only.
- [ ] Unique planes per group and new angles next attack; deterministic seed reproduces them.
- [ ] Cut caps closed, correct winding/material/UV; both halves match original pose.
- [ ] Cut-surface emission correct after transform, including rotated/scaled enemies.
- [ ] Subtle slash with bloom disabled; check top-down, side view and normal speed.
- [ ] Fast droplet landing, stain alignment on terrain, no leaked nodes/materials or unbounded decals.
- [ ] Pause, time scale, cancellation, pooling reset and blood-off mode.
- [ ] Profile overlapping deaths and report renderer, engine version, frame cost and tested limits.

Suggested validation commands (adapt binary path): `godot --headless --path <project> --editor --import --quit` then `godot --headless --path <project> --quit-after 120`. Launch normally for visual testing. Packaging environment has no Godot executable; templates are not engine-tested.
