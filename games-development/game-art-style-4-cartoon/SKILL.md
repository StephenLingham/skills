---
name: game-art-style-4-cartoon
description: Create or edit simple hand-drawn cartoon 2D game art using the bundled moodboard, with large round white heads, small bodies, stick limbs, bold outlines and bright flat colours. Use when the user invokes game-art-style-4-cartoon or requests this established style for characters, enemies, props, pickups, backgrounds or textures. Default to separate transparent PNGs for standalone assets.
---

# Cartoon 2D Game Art

## Visual reference

Use `assets/cartoon-moodboard.png` as the authoritative visual reference. Inspect it with `view_image` before generation and pass its resolved absolute path as a reference to the image-generation tool. Treat it as a style guide, not a layout to reproduce. Use the built-in image-generation workflow for raster creation and editing.

## Style

- Use intentionally simple, friendly hand-drawn cartoon forms with strong silhouettes readable at small sprite sizes.
- Give human characters oversized round white heads, small clothed bodies and thin black stick limbs. Keep eyes small and circular, mouths tiny and expressive; communicate emotion with minimal marks.
- Use bold charcoal-black contours with slight hand-drawn irregularity, rounded edges and sparse interior lines. Keep limbs slimmer than outer contours.
- Use bright mostly flat colour fills: sky cyan/light blue, grass green, dark teal foliage, clothing blue, warm brown, white and charcoal. Allow other restrained accent colours for requested themes.
- Keep shading minimal; allow at most a simple darker colour patch or small highlight as shown in the board. Use subtle sky colour variation only when appropriate.
- Build trees and bushes from rounded scalloped masses, clouds from white blobs and grass from sparse simple tufts.
- Simplify creatures and props to a few distinctive shapes. Avoid realistic anatomy, glossy rendering, elaborate chibi detail, painterly textures, pixel art and 3D effects.

## Workflow and output

1. Preserve the user's subject, number of assets, pose, equipment, colours and output requirements. Infer routine details without adding unnecessary questions.
2. Resolve and inspect the bundled moodboard. Combine the reusable prompt below with the requested subject and asset-specific constraints.
3. Generate a separate image for each requested standalone asset unless the user asks for a sheet or shared composition. Request actual transparent backgrounds for characters, enemies, pickups and props, with no ground plane or cast shadow by default.
4. Keep standalone assets full-body or fully visible, centred and generously sized within the canvas, with enough padding to avoid clipping. Use a front-facing neutral pose by default; honour requested views.
5. For backgrounds, use a complete opaque scene unless requested otherwise. Preserve clear gameplay space. For seamless textures, explicitly require matching opposite edges and avoid a focal character. For parallax requests, follow the requested layers and transparency.
6. For animation sheets, keep proportions, colours, equipment, scale and alignment consistent across frames; follow the requested grid and frame count.
7. Inspect results for consistent linework, simple shapes, readable silhouettes, correct asset count, uncut extremities and requested transparency. Correct material mismatches before delivery.

Do not reproduce moodboard headings, panel borders, labels, palette swatches or screenshot playback controls in game assets. Add text only when requested.

## Reusable generation prompt

> Create [SUBJECT] as 2D game art matching the attached cartoon moodboard. Use simple hand-drawn cartoon shapes, bold slightly irregular charcoal-black outlines, bright mostly flat colours, rounded forms, minimal shading and sparse detail. For human characters, use a large round white head, a small clothed body, thin black stick arms and legs, simple circular eyes and a tiny expressive mouth. Match the reference's friendly doodle-like proportions and keep the silhouette readable at small gameplay sizes. [POSE, EQUIPMENT, COLOURS AND VIEW]. [OUTPUT AND BACKGROUND REQUIREMENTS]. Keep the complete asset visible. No realism, complex textures, 3D rendering, unsolicited text, labels or watermarks.

For standalone assets, replace the output placeholder with: "Separate PNG asset on a genuinely transparent background, centred, with no ground or cast shadow."
