# Validation checklist

1. Find the user's Godot executable and version (`godot --version` or `& 'C:\path\Godot_v4.8-stable_win64_console.exe' --version`). Do not install or change version without approval.
2. From each bundled demo root (`examples/demo` and `examples/demo3d`), run:
```powershell
godot --headless --path . --editor --import
godot --headless --path . --script res://tests/smoke.gd
godot --path . --rendering-method gl_compatibility
# For the 3D demo on desktop, additionally:
godot --headless --path . --script res://tests/contact.gd
godot --headless --path . --script res://tests/layers.gd
godot --path . --rendering-method forward_plus
```
Replace `godot` with actual executable as needed. Headless mode can catch GDScript/resource issues but may not compile GPU shaders on a dummy rendering backend; the smoke script is not a visual test.
3. In a real rendered window, cast all 40 3D and 15 2D presets. Inspect screenshots/video at anticipation, peak and decay. Test light on/off and CPU/GPU particles. For optional shaders not referenced by the demo, create a minimal test scene or material and render it explicitly. Check shader/compiler logs. If a screenshot or Godot MCP is available, inspect actual outputs, revise and compare. Do not confuse browser previews with Godot captures.
4. Cast at edge of viewport, after moving camera, with multiple simultaneous casts, under pause/time scale, from several 3D camera angles and near depth-occluding geometry, with quality 0, 1, 2, and with project-specific background. Test cancellation and scene changes; nodes and particles should not leak. Verify that spell footprint matches damage/telegraph separately.
5. Stress test: 1, 10, 50, 100 and the approved peak of representative overlapping effects at target resolution. Record hardware, renderer, frame time (ms), FPS, active particles/lights, draw calls if available. Compare baseline vs VFX; do not claim a universal particle budget. Start low quality with no dynamic lights, ~20 particles per burst, no distortion; increase only with measured headroom. Overdraw on large transparent quads is often the bottleneck.
6. Check Web export with target browser/GPU if relevant. Keep Compatibility and CPU fallbacks. Report commands, results, render screenshots and untested features explicitly.

Acceptance: no parse/shader errors; no missing resources; visible spell and correct endpoint; clean fade/cleanup; no unintended scene changes; readable during combat; acceptable measured cost on target device. The packaged smoke test checks factory creation, profile count, resource loading and cleanup only.

For v4: test native Trail3D projectiles with `native_trails` true/false, and all advanced paths including a chain with user-provided endpoints. Inspect optional FogVolume and refraction separately in a real rendered Forward+ scene; headless script does not exercise these. Run the smoke test with the host executable, not a guessed version.

Run godot --headless --script tests/contact.gd in the 3D demo to verify the dome rim and seven projectile release transitions. Review appearance and timing separately on the actual renderer.
