# Install in Codex

Extract `godot-samurai-slice-vfx.zip` into `%USERPROFILE%\.agents\skills\` on Windows (or `~/.agents/skills/` on Linux/macOS). The final path must be `.agents/skills/godot-samurai-slice-vfx/SKILL.md`. For project-only use, extract into `<project>/.agents/skills/`. Start a new Codex session and invoke `$godot-samurai-slice-vfx`.

Example: `$godot-samurai-slice-vfx Implement the V3 multi-enemy sword death effect in my Godot 3D arena shooter. Preserve different random cut planes per target, subtle silver-blue slash, fast particles from the cut and actual mesh separation. Match the bundled preview, test in Godot and show the results.`

Open `previews/samurai-random-slices.html` in a browser to inspect the reference offline. This is a standalone skill and can coexist with `godot-spell-vfx` or other effect-specific skills. It does not overwrite existing skills.

The archive, SVG syntax and preview JavaScript syntax are checked. No Godot runtime is available in the packaging environment. The shader is an untested template, not a complete ready-to-run Godot project.
