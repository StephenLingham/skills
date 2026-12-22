# Install in Codex on Windows

1. Extract the ZIP. It contains a single `godot-spell-vfx` folder.
2. In File Explorer, enter `%USERPROFILE%\.agents\skills` in the address bar. Create the folder if needed.
3. Copy the whole `godot-spell-vfx` folder into it. The final path should be `%USERPROFILE%\.agents\skills\godot-spell-vfx\SKILL.md` (not a double-nested folder).
4. Start a new Codex session (restart the app if the skill does not appear). Invoke it by typing `$godot-spell-vfx` or finding it in the skills list. If your Codex runs inside WSL, install in that Linux user's `~/.agents/skills` instead.

Project-only alternative: put the same folder in `<your-game-repo>/.agents/skills/`.

PowerShell alternative (assuming the ZIP is in Downloads):
```powershell
$dest = Join-Path $HOME '.agents\skills'
New-Item -ItemType Directory -Force $dest | Out-Null
Expand-Archive -LiteralPath "$HOME\Downloads\godot-spell-vfx-v4.zip" -DestinationPath $dest
```
If updating an existing skill, back up its folder and replace it manually; the command above deliberately does not overwrite existing files.

Example prompt: `$godot-spell-vfx Create a legendary frost nova with a 0.4 second charge, sharp icy shards, an expanding shockwave, a short light pulse and a fading snow trail. Use my existing Godot project style, test in Godot and show screenshots.`

## Run the bundled example projects
Open Godot 4.8 Project Manager > Import > select `godot-spell-vfx/examples/demo/project.godot`, then Edit and F5. You can copy this project elsewhere to avoid generating `.godot` cache files inside your skill directory. No add-ons or downloads are required. For 3D, import `godot-spell-vfx/examples/demo3d/project.godot` separately and press F5. Click the floor or press Space to cast; Q/E orbit the camera. Both demos include CPU/GPU particle and quality controls. Open `previews/gallery.html` in a browser for schematic animated previews.

Official skill location guidance: https://learn.chatgpt.com/docs/build-skills

## Validation status
This package was structurally checked in its creation environment. Godot was not installed there, so its shaders and scripts have not been compiled or visually tested in the engine. Treat the project as a starter implementation, run the validation steps, and fix any version-specific issues before production use. The browser gallery is an independent illustration of the intended effect families.

## Version 3 reference update
The skill name and installation location are unchanged. Replace the previous skill folder with this complete version (back up personal edits first). The references index now points to dedicated 2D, 3D and shared source lists and an effect-to-source map. No external addons are installed or required.

## v4 3D-first defaults
Open `examples/demo3d/project.godot` first. The 3D demo targets Forward+ and exposes all 40 presets in its dropdown. For Web/older GPUs run with `--rendering-method gl_compatibility`; verify older engine support locally. Native Trail3D is feature-gated. The separate 2D project is retained unchanged. Optional fog/refraction are code examples, not enabled by default.
