---
name: create-game-art-style2
description: "Create characters, enemies, props, items, terrain, and other 2D game art matching the bundled painterly fantasy concept sheet. Use when create-game-art-style2 or this specific bright, chunky, brush-painted fantasy style is requested. Default to separate transparent PNGs for standalone assets; adapt viewpoint and layout to the game's needs."
---

# Create Game Art Style 2

Create cohesive raster assets in the visual language of the user's Painterly Fantasy Game Concept Sheet. The reference establishes a rendering style, not a mandatory hero design, forest biome, or sheet layout. Explicit user choices override the defaults below.

## Use the visual reference

Resolve `assets/painterly-fantasy-concept-sheet.png` relative to this installed skill directory. Inspect it before generation and include it as a visual reference in the image-generation call, identifying its role as style guidance. Do not rely on a previous conversation's attachment or the original `C:/R/game-1` location.

Use the available image-generation tool and follow its current instructions. For built-in image generation, pass the resolved file through `referenced_image_paths`; inspect any additional local references first. Label existing character images as identity references and this sheet as the style reference. Do not invent unsupported size, seed, output-path, or animation parameters. If the bundled image cannot be loaded, report that limitation; do not claim visual-reference matching from text alone.

## Style grammar

- **Shape and rendering:** whimsical hand-painted fantasy with chunky, deliberately simplified forms, angular brush-shaped colour planes, rough gouache-like edges, and selective small details. Paint light and shadow in distinct masses with some softer transitions. Keep tactile brush variation without photographic texture or excessive noise.
- **Contours:** silhouettes and adjacent colour masses define the forms. Dark accents belong in crevices, folds, straps, and joints. Avoid heavy continuous black outlines and uniform ink contours.
- **Characters:** compact, roughly three-to-four-head-tall humanoids; oversized expressive heads and eyes; small bodies; substantial gloves, boots, and equipment. Hair forms in broad pointed clumps. Keep features clear at gameplay scale. Adapt anatomy to creatures, giants, and user-specified proportions rather than giving every enemy the hero's body.
- **Materials:** cream and warm grey fractured stone, deep brown wood, ochre leather, matte cloth, restrained blue-green armour, and grouped leaves with pointed or blocky strokes. Show wear through broad chips and irregular edges, not dense surface scratches.
- **Colour:** warm earth and cream bases, deep slate-blue and brown shadows, vivid yellow-green and moss foliage, turquoise water or crystal, and concentrated gold/amber magic. Burgundy, scarlet, and orange provide strong character accents. Keep the reference's lively saturation and warm/cool balance; do not mute everything to brown. Select colours suited to each subject instead of forcing every swatch into each asset.
- **Light and mood:** inviting adventurous fantasy, warm highlights and cool shadows, clear volume, and concentrated luminous effects where relevant. Default to soft upper-left illumination for a new set, but match the project's established lighting. Preserve depth while avoiding glossy plastic, photorealism, smooth vector gradients, or polished 3D-render surfaces.

Do not automatically copy the white-haired hero, red scarf, sword, moss golem, glowing core, or forest vegetation. Reuse the shape, colour, material, and brushwork language for new subjects and biomes.

## Shape the deliverable

Use existing project assets or user specifications to establish camera, facing, target size, scale, and intended use. If they are absent, make reasonable choices and briefly state consequential assumptions. Ask only when a missing requirement would materially affect usability, such as an unspecified animation frame layout.

- **Characters and enemies:** one complete full-body subject per image, centred with padding around equipment and effects. Default to a readable standing three-quarter pose. Follow requested front, back, profile, top-down, or side-scroller views; the sheet's character turnaround does not prescribe the game camera.
- **Props, pickups, and icons:** one isolated item with a strong silhouette and a clear focal point. Simplify secondary detail for small display sizes. Keep bare props separate from decorative terrain bases unless a base is requested.
- **Terrain and buildings:** for isolated terrain chunks, default to the sheet's elevated three-quarter view with readable top and side planes. Match project orthographic/isometric conventions when supplied. For tiles, specify dimensions and edge-continuation rules; inspect tiling before calling it seamless. A decorative floating diorama is not automatically a usable tileset.
- **Backgrounds and scenes:** use the requested aspect ratio and composition with an opaque background unless transparency is requested. Separate foreground, play area, and distant layers when the user asks for parallax; keep the play area visually legible.
- **Variants, turnarounds, and animation:** use an approved design as an identity reference and preserve costume, proportions, equipment, palette, lighting, and scale. For frame sets, keep canvas, baseline/pivot, camera, and equipment placement consistent. Verify frame alignment and requested layout before claiming engine readiness.

Default standalone assets to true transparent PNGs and set the tool's transparency option. Exclude the concept sheet's beige background, palette swatches, labels, composite layout, and ground shadows. Keep self-shadowing and integral magical effects. A ground plane or cast shadow belongs only where the requested asset needs it. Never simulate transparency with a painted checkerboard.

For multiple distinct assets, generate separate images by default. Produce combined sheets only when requested. A concept sheet or turnaround may combine views, but should not be presented as an animation atlas without frame verification.

## Reusable prompt

Adapt this template; replace the bracketed fields and omit irrelevant lines:

```text
Create [SUBJECT AND IMPORTANT FEATURES] for a 2D fantasy game.
Use the bundled concept sheet as the visual style reference only. [Identify any additional image as an identity or edit reference.]
Match its chunky whimsical proportions, angular hand-painted gouache colour planes, irregular brush edges, broad material shapes, minimal outlining, warm highlights, cool slate shadows, and vivid but controlled colour accents. Keep the design readable at small gameplay sizes.
View and pose: [CAMERA, FACING, POSE].
Palette and materials: [SUBJECT-SPECIFIC CHOICES].
Preserve: [IDENTITY OR SET CONSISTENCY REQUIREMENTS, IF ANY].
Output: [ONE ISOLATED ASSET / REQUESTED SCENE OR SHEET], [TRANSPARENT OR OPAQUE BACKGROUND], [FRAMING AND LAYOUT REQUIREMENTS].
Keep all required parts inside the frame. No unwanted labels, palette swatches, watermark, reference-sheet layout, photorealism, glossy 3D rendering, pixel art, heavy black outlines, or smooth vector finish.
```

## Inspect and deliver

Inspect the generated image for the requested subject, camera, readable silhouette, brushwork, palette, complete framing, and set consistency. For cutouts, check actual alpha and edge halos when local file inspection is available; do not infer transparency solely from the preview. For tiles or frame sets, also check seams or alignment. Correct material mismatches with targeted edits that preserve approved features.

Save final project assets to the user's specified destination or the current workspace's deliverable location, following the tool's saving rules. Use descriptive filenames and retain existing assets unless replacement was requested. Show the result and report saved paths plus any unverified integration requirements. Do not claim a generated illustration is rigged, animated, seamless, or engine-ready without the corresponding checks.
