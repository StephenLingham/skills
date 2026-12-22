# Install in Codex
Extract `godot-fireball-vfx.zip` into `%USERPROFILE%\.agents\skills\` on Windows (or `~/.agents/skills/` on Linux/macOS). The final path must be `.agents/skills/godot-fireball-vfx/SKILL.md`. For project-only installation, use `<project>/.agents/skills/` instead. Start a new Codex session and select or invoke `$godot-fireball-vfx`.

Example: `$godot-fireball-vfx Implement the approved V3 fireball in my 3D Godot arena shooter. Match the bundled preview, integrate into my existing mage spell system, run Godot validation and show the charge, flight and collision phases.`

Double-click `previews/fireball-v3-orbital.html` to view the original interactive reference without Godot or internet access. This skill is standalone; it also complements `godot-spell-vfx` if installed. No existing skill is overwritten.

Validation: ZIP integrity, SVG XML structure and preview JavaScript syntax checked. Godot engine is unavailable in the packaging environment, so the shader templates and future implementation are not engine-tested.
