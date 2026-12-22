---
name: game-art-style-2-cocowyo
description: Create or edit cute, cozy 2D game art in the established Coco Wyo-inspired mage style, with rounded chibi forms, bold smooth outlines, soft pastel colours and simple friendly faces. Use when the user invokes game-art-style-2-cocowyo or requests this style for characters, mages, enemies, pickups, props or backgrounds. Default to separate transparent PNGs for standalone assets.
---

# Game Art Style 2

## Visual reference

Inspect the bundled reference PNGs before generation:
- `assets/moon-wizard.png`: lavender robes, crescent staff, friendly white-bearded wizard.
- `assets/forest-mage.png`: sage-green hood, brown bob, leaf staff.
- `assets/sun-mage.png`: cream and peach robes, golden hair, sun staff.

Use the images as style references, not as edit targets unless requested. Include their local paths in the image-generation tool's reference-image argument after viewing them. Match their outline weight, proportions, face simplicity, soft colours and level of detail. Preserve the user's requested subject instead of copying a reference character's identity or theme.

## Style rules

- Use cute, cozy, whimsical colouring-book-inspired illustration suitable for a 2D game.
- Draw thick, smooth black outlines with rounded joins and clean interior contours.
- Give characters rounded chibi proportions, oversized heads or hats, compact bodies, simple hands and a strong readable silhouette.
- Use simple dark dot or oval eyes, a small smile and optional subtle cheek blush. Adapt expressions for enemies while preserving the style.
- Use a limited, cohesive pastel palette: lavender, sage, mint, peach, cream and butter yellow are useful starting points, not mandatory colours.
- Use mostly flat colour blocks with restrained soft gradients and minimal shading, as in the references. Avoid dense texture, gritty brushwork, photorealism, dramatic lighting and complex anatomy.
- Keep motifs large and simple, with a few clear decorations such as moons, stars, leaves or suns. Avoid clutter and tiny ornamentation.
- Keep characters front-facing, full-body and centered by default. Include all hats, hands, feet, staffs and accessories inside the frame, with a small safe margin.
- Use genuine alpha transparency for standalone characters, enemies, pickups and props. Omit ground planes and cast shadows unless requested.

## Generation workflow

1. Read the user's requested subject, count, pose and output requirements. Choose reasonable themes when unspecified; do not require clarification for routine choices.
2. Apply the imagegen skill and use the built-in image-generation tool. Do not substitute vector or code drawings for requested raster art.
3. View the bundled references and supply them as style guidance. Preserve the current style when editing existing assets.
4. Generate each requested standalone asset in its own tool call and image. Do not create a contact sheet and cut it apart. Create a sheet only when explicitly requested.
5. Set transparent background to true for standalone sprites. Use an opaque background when a scene or seamless texture requires it.
6. Inspect each output for style consistency, silhouette readability, complete framing, correct asset count and background requirements. Correct material defects with a targeted edit.
7. Return the generated images using the tool's normal display and saving workflow.

## Reusable prompt

Adapt the bracketed fields and remove inapplicable details:

> Create ONE standalone [subject] for a 2D game. Follow the attached images as visual style references: cute cozy colouring-book-inspired illustration, thick smooth rounded black outlines, rounded chibi proportions, simple friendly dot or oval eyes and a small expressive mouth, clear uncluttered shapes, a strong readable silhouette, soft pastel colours, mostly flat fills with restrained soft gradients and minimal shading. [Subject details, pose, clothing, accessories and colour theme.] Center the complete [character or asset], front-facing, filling the canvas with a small safe margin and no cropped parts. Genuine transparent background, no ground plane, no cast shadow, no text, no watermark. Only one standalone asset, no panels or contact sheet.

## Asset-specific adaptations

- Characters and enemies: keep consistent head-to-body proportions, outline thickness and readable silhouettes across a set; vary themes and palettes without changing rendering style.
- Pickups and props: use one clear silhouette and a large simple thematic symbol. Omit faces unless requested.
- Backgrounds: retain rounded forms and simple colours; reduce detail so gameplay sprites remain distinct. Use a scene background rather than transparency when appropriate.
- Seamless textures: prioritize matching opposite edges and uniform detail density; omit the centered isolated-object framing and safe margin.
- Animation sheets: follow the requested frame grid, direction and animation states; keep character scale, palette, outline weight and identity consistent. Do not claim generated frames are aligned or seamless without checking.
