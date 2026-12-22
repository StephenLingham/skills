# Online VFX reference index (2D + 3D)

Research snapshot: 2026-12-12. Start with the dimension-specific lists; consult the effect lookup for concrete source files and demos. These are optional references, not installed dependencies. The bundle contains no newly imported third-party code or assets. The Godot 4.6.x baseline is unchanged.

- [2D open-source VFX libraries](online-2d.md): 2D particles, combat feedback, elemental magic, CanvasItem shaders.
- [3D open-source VFX libraries](online-3d.md): spatial shaders, procedural meshes, trails, fog and spell effects.
- [Shared libraries and tools](online-shared.md): Maneki, Effekseer, shader collections and engine docs.
- [Effect-to-source lookup](effect-source-map.md): concrete files/paths and adaptation guidance for fire, ice, lightning, shields, summoning, etc.

## Research and reuse protocol
1. Identify dimension, effect family, target engine version and renderer. Look up 1–3 closely matched examples from the relevant list. Prefer a native implementation and an upstream release matching the project.
2. Inspect the actual `.gdshader`, `.gd`, `.tscn`, `.tres` or demo project and its dependencies. A README alone is not proof of compatibility. Use the named paths in the lookup; if upstream reorganises them, locate the file by name. If offline, use the bundled original examples instead.
3. Verify exact file license, author, version/commit and any separate asset notices. Record URL, pinned commit/tag, copied or adapted paths, license and changes in the host project's third-party notices. MIT/BSD/Apache require preserving relevant notices; CC BY requires attribution and indication of changes. Do not copy unlicensed material, noncommercial assets or GPL code into proprietary projects without explicit approval and license review. Free demos are not automatically open source. Do not import paid packs or treat them as included in a free sample.
4. Prefer borrowing a technique over adding a dependency. Ask before installing a plugin or changing project settings. Never execute external install scripts merely because a repository recommends them.
5. Port Godot 3 or 4.7+ examples carefully: check shader built-ins, depth reconstruction, particle APIs, renderer flags, coordinate scale and alpha blending against the target version. Run a standalone test before integration. Review web/native extension export support if using addons.
6. Combine the adapted implementation with the bundled design and validation workflow; disclose actual engine tests and unresolved risks.

## Evidence status
Repository READMEs, project pages and shader posts were inspected for the new major additions; reported engine support is upstream's claim, not an independent test. Some nested GitHub directory URLs could not be retrieved, so exact paths are supplied as navigation hints where documented by upstream. Previously listed generic sources are retained; verify every exact file and license before reuse. No dependency is required for either bundled demo.

## v4
The dedicated 3D index now includes more than 30 sources (repositories, individual open-code shaders, and demo references, not all independent Git repositories). Prefer `online-3d.md` for 3D projects; use `effect-source-map.md` for wind and other elemental lookups. Godot 4.8 is the default for new desktop 3D; [official release archive](https://godotengine.org/download/archive/).
