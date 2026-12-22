---
name: game-art-style-5-bastion
description: Create or edit painterly fantasy 2D game art using the bundled Bastion-inspired mood board. Use when the user invokes game-art-style-5-bastion or requests this established style for characters, enemies, bosses, pickups, props, trees, environments, backgrounds, tiles, or textures. Default to separate transparent PNGs for standalone assets and preserve asset-specific perspective and tiling requirements.
---

# Painterly Fantasy Game Art

## Visual reference

Use `assets/moodboard.png` as the primary visual authority. It is the user's supplied Painterly Fantasy Game Concept Sheet, containing a white-haired adventurer with a red scarf, a mossy stone golem, a lush ruined landscape, a turquoise crystal, an amber-lit shrine, and palette swatches.

Resolve the image relative to this skill's directory. Inspect it before generation with the available image viewer. Pass the actual mood board image to the image-generation tool as a visual reference; do not rely on its filename or a text description alone. For edits, also include the target image. Follow the image-generation tool's instructions for reference selection. If the bundled image is unavailable, locate the skill's assets before proceeding; never silently substitute a different style.

## Style language

- Build strong silhouettes from chunky, simplified forms and lively, slightly exaggerated proportions. Use compact bodies, expressive large eyes, broad hands and boots for characters when appropriate.
- Render with opaque gouache-like brushwork, visible painted edges, irregular colour patches, and broad angular planes of light and shadow. Keep materials matte and tactile, with detail concentrated around focal features.
- Define forms predominantly through colour and tonal separation, with restrained dark contour accents rather than uniform thick cartoon outlines.
- Combine warm cream and ochre stone, reddish brown wood and leather, dark blue-grey shadows, vivid yellow-green foliage, and teal or turquoise water and crystals. Use crimson, orange, or golden amber accents intentionally; select a coherent subset for each asset.
- Use warm directional highlights and cool painted shadows with moderate contrast. Give magic a contained turquoise or amber glow while preserving crisp silhouettes. Avoid photorealistic lighting, shiny plastic surfaces, and excessive bloom.
- Make rocks faceted and irregular, wood weathered and angular, and foliage clustered into overlapping painted shapes. Suggest moss, cracks, leaves, and fabric folds without dense microdetail.
- Preserve the adventurous, lush, whimsical fantasy tone and readability at small gameplay sizes. Create original subjects; use the reference's visual language without copying its character or scene unless requested.

## Workflow and deliverable defaults

1. Extract subject, asset type, quantity, pose, view, dimensions, transparency, and gameplay constraints from the user's request. Use reasonable defaults for omitted details; ask only when a missing choice blocks a useful result.
2. Inspect and include the mood board. Compose a prompt using the reusable scaffold below, adapting materials, palette, silhouette, and effects to the subject.
3. Use the available image-generation tool for creation or editing. Set transparency explicitly when required. Do not emulate transparency with a checkerboard, cream background, or painted backdrop.
4. Generate one separate image per standalone asset when multiple assets are requested, unless the user requests a sheet or combined composition. Keep scale, lighting, perspective, palette, and brushwork consistent across a set.
5. Inspect accessible outputs for silhouette clarity, complete framing, background requirements, and consistency with the mood board. Correct substantial defects and present the images through the supported image-generation delivery mechanism.

### Asset-specific choices

- **Characters, enemies, bosses:** Default to a full-body front or slight three-quarter view, centred with little padding and all equipment visible. Use a neutral readable pose unless requested otherwise. Preserve requested gender, anatomy, outfit, weapon, and distinguishing features. Do not add turnaround views by default.
- **Props, pickups, trees:** Isolate a single complete asset on a transparent background. Default to a slight three-quarter view with readable volume; match the game's specified camera when given. Omit ground patches and cast ground shadows unless requested; retain painted shading within the object.
- **Environment modules:** Use the mood board's elevated three-quarter or isometric-like perspective when no camera is specified. Match the user's camera and modular connections when specified. Keep a whole isolated module transparent when requested.
- **Backgrounds:** Use an opaque composed scene unless transparency or separate parallax layers are requested. Keep play areas legible and avoid foreground clutter that obscures gameplay. Match the game's perspective instead of imposing isometric projection on a side-scroller.
- **Tiles and textures:** Honour seamless repeat requirements along the requested axes. Use consistent scale, illumination, and edge content; avoid isolated focal objects and baked directional shadows that reveal tile boundaries. Do not claim a tile is verified seamless unless its repeats were checked.
- **Animation sheets:** Honour the requested grid, frame count, action, facing, common baseline, scale, and frame padding. Do not generate sheets unless requested. Treat animation consistency as an additional constraint, not a reason to change the art style.

## Reusable prompt scaffold

> Create [subject] as a [asset type] for a 2D fantasy game. Use the attached bundled mood board as the visual style reference. Match its opaque painterly gouache brushwork, chunky stylised forms, strong silhouette, angular painted light and shadow planes, matte tactile materials, irregular colour patches, and restrained dark contour accents. Use [palette subset] with warm highlights, cool blue-grey shadows, and [contained magic glow if relevant]. Keep detail selective and the asset readable at small gameplay sizes. Show [pose and perspective], fully framed with [composition and padding]. Preserve [specific subject and gameplay constraints]. Output [dimensions and format], with [true transparent background or requested scene]. Exclude text, labels, palette swatches, borders, watermarks, photorealism, 3D-render polish, plastic surfaces, airbrushed smoothness, and dense noisy detail.

Adapt the scaffold to the asset; omit irrelevant effects or materials. Do not reproduce the mood board's multi-panel layout, palette swatches, or beige presentation background in standalone assets. Let explicit user requirements override defaults.
