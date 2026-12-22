# Godot particle workbench

## Run and reuse
Copy assets/demo into an isolated writable folder. From the copy run Godot 4.8 with these commands.

    godot --headless --script check.gd
    godot

The check covers CPU and GPU emitter setup and blend selection. Use a graphical session for visual checks. Left/right cycle presets. Keys 1/2/3/4 load 1/10/50/100 effects. C switches backend, B changes background, G toggles optional environment glow, S slows time, R orbits the camera, +/- changes brightness, Space restarts. These controls reset the preview. Glow depends on renderer support. The workbench changes time scale only in its own standalone project.

Copy effect.tscn and effect.gd together into the game. For one reusable scene per variant, save an inherited scene and adjust its exported fields. Otherwise configure before adding to the tree. For example, when attached to a projectile:

    var trail = preload("res://fx/effect.tscn").instantiate()
    trail.preset = "Trail"
    trail.tint = Color(0.8, 1.0, 1.0, 0.8)
    trail.intensity = 1.3
    trail.density = 0.65
    add_child(trail)

Presets are Embers, Sparkles, Energy, Trail, Burst, Healing, Electrical, Souls, Orbit, Legendary, Smoke, Dust and Disintegrate. These are particle layers. Electrical supplies sparks, game-shaders supplies optional bolts. Disintegrate releases fragments from a volume, pair it with a dissolving mesh. For Souls pass a target Node3D or world destination before emitting. It moves the source through a decorative arc and never grants a reward. Orbit moves the source around the parent. Trail needs a moving parent. Only Smoke and Dust use standard alpha here.

Use speed for initial velocity, size_factor for diameter, life_factor for duration and density for count. Tint multiplies the preset colour. Call rebuild() after changing parameters outside a hot loop. A zero density or intensity disables the emitter, so guard emitter access. One-shots leave the wrapper alive. Connect finished before completion for cleanup or pool return. For continuous trails, reparent with world transform preserved to a persistent root before destroying the projectile, stop emission and retire after the longest remaining lifetime in simulation time. On reuse clear old particles and reset transform, age, target and material state. The demo rebuilds resources for flexibility. Cache immutable gradients and mesh variants at scale.

## Path lifecycle
Only Orbit and travelling Souls need wrapper processing. Call stop() before retiring either. Souls stops on arrival and holds the last known destination when the target disappears. Set target or destination, place the wrapper at its new origin and call replay() for a fresh flight. Keep the wrapper under a stationary, unit-scale parent. GPU bounds expand with observed displacement from origin and reset on replay. A rapidly moving or teleporting target can produce sudden bends and very broad bounds. Cap accepted travel distance in the calling game, or stop and replay after a teleport. Keep actual homing and pickups independent of this cosmetic path.

For looping emitters including Souls, call stop() and wait out the particle lifetime before returning the wrapper to the pool. Never wait for a one-shot finished callback on a looping emitter. Clear target references and invalidate deferred cleanup callbacks by generation on reuse. Use replay() only for unchanged visual parameters. Use rebuild() for changed settings and reattach any emitter callbacks.

## Choose the technique
- 3D sprites use an unshaded billboard quad, soft radial alpha and vertex colour for the lifetime fade. Avoid multiplying alpha twice. Additive overlap increases brightness but casts no light. For dark smoke compare sorting from opposite camera angles. Keep quad borders transparent. Test without bloom, then tune emission or glow within the approved exposure budget.
- For 2D use GPUParticles2D, a GradientTexture2D or soft texture, CanvasItemMaterial with BLEND_MODE_ADD and LIGHT_MODE_UNSHADED, plus ParticleProcessMaterial with particle_flag_disable_z enabled. Map up to negative Y, convert metres to pixels and set visibility_rect around the full path. For CPUParticles2D put velocity, spread, gravity and ramps on the node. Test at actual canvas zoom. For standard smoke use BLEND_MODE_MIX.
- Use world coordinates for residue and local coordinates for a rigid aura. For a continuous ribbon use a trail mesh with tested subdivisions or sample a line by distance, clearing it on teleport. For spirals animate radius and phase. Use low turbulence for drifting embers, collision with damping for falling shards, or a bounded sub-emitter for secondary impacts. Provide simpler manual bursts on unsupported backends. Never derive damage from particle contact.
- Start GPU for dense effects. Compare CPU for small systems or compatibility constraints. Test each backend independently. Use camera-visible bounds covering travel, gravity, source displacement and sprite extent. Author bounds for the fastest projectile in the real game, especially after culling. The sample margin assumes short travel.

## Budget and evidence
Estimate steady live particles from emissions per second times lifetime. Add simultaneous burst peaks. Count emitter nodes and check projected sprite area because large transparent quads can dominate cost. Measure warmed frame-time tails and GPU time across the four loads and the project's actual maximum with identical gameplay. Separate allocation spikes. For reduced quality lower allocated amount, remove secondary layers, shorten residue or shrink quads. Keep key warnings and gameplay timing. Verify bloom-disabled, reduced-motion and low-end variants by capture.

## Primary references
- [GPUParticles3D](https://docs.godotengine.org/en/stable/classes/class_gpuparticles3d.html) distinguishes emission ratio from allocated amount. A smaller amount_ratio alone does not reduce the simulation allocation.
- [CPUParticles3D](https://docs.godotengine.org/en/stable/classes/class_cpuparticles3d.html) documents per-node properties and conversion.
- [ParticleProcessMaterial](https://docs.godotengine.org/en/stable/classes/class_particleprocessmaterial.html) covers velocity, emission shapes, curves and turbulence.
- [BaseMaterial3D](https://docs.godotengine.org/en/stable/classes/class_basematerial3d.html) covers blend, billboarding and vertex colour.
- [2D particles](https://docs.godotengine.org/en/stable/tutorials/2d/particle_systems_2d.html) covers canvas textures and GPU-only conversion limits.
