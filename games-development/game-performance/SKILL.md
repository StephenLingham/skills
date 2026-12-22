---
name: game-performance
description: Profile, optimise and regression-test Godot games, especially 3D arena shooters with large enemy crowds, high projectile counts, physics, targeting, navigation, pooling, CPU or GPU spikes, frame pacing and memory pressure.
---
## Implementation review
For authorised implementation use creator-critic-loop under the project mode (default Standard). The top-level director assigns creator and independent critic unless Economy, then handles revisions and rechecks within the shared cap. When invoked directly act as director. Assigned workers only perform their role and never delegate. Planning, advice and read-only evaluation do not start a new loop. Report unavailable independent review explicitly.
Review criterion: Compare matched frame-time tails, workload and collision outcomes. Reject unsupported FPS claims.

# Protect frame time and gameplay
Follow grill-me before building a new game. For optimisation of an existing project inspect the engine version, project and evidence first. Read references/hordes.md for diagnosis and implementation. Run commands from this skill directory.
1. Define hardware, renderer, resolution, target FPS and peak simultaneous enemies, shots, pickups and effects. If absent label exploratory settings. A 60 Hz display budget is 16.67 ms per frame. Keep a separate physics tick and hitch budget. Never guarantee actor counts from a helper test.
2. Capture a baseline release-like run on target hardware, then profile to isolate causes. Fix seed, path, duration, warm-up, spawn mix and camera. Capture cold start separately. Test empty baseline, normal play, clustered wave, boss overlap, projectile fan, chain kills and repeated restarts. Include a soak and worst reproducible seed.
3. Export one row per rendered frame with frame_ms and optional enemies,projectiles columns. Run python3 scripts/frames.py baseline.csv trial.csv --fps 60. Compare per-run p50/p95/p99, maximum and budget misses with repeated matched runs. Record driver, frame cap, VSync and profiler overhead. Frame deltas alone cannot identify a bottleneck.
4. Make one measured change. For planar broad-phase queries adapt assets/grid.gd, then run godot --headless --script scripts/test.gd. This is a candidate filter only. Apply exact collision, height, obstacle, faction, invulnerability and piercing rules in the project. Check the grid against brute force on real distributions before replacing working physics.
5. Repeat baseline and held-out cases. Check hits, kills, drops, spawn timing, dodge windows and control latency as well as frame time. Keep or revert with evidence. Disclose visual compromises. Seek approval for altered gameplay or target hardware. Send repeatable cases to automated-playtesting and propose reusable regressions via game-retrospective.
