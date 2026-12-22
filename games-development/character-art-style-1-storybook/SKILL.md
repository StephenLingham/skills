---
name: character-art-style-1-storybook
description: Create consistent 2D painterly storybook fantasy characters using a bundled visual mood board and reusable prompt. Use for characters, mages, adventurers, enemies, or variations requested in this specific muted, earthy, ink-and-gouache style, or when the user invokes Storybook Fantasy Characters. Include transparent PNG output and separate images for multiple characters by default.
---



# Painterly Fantasy Characters for 2D Game

## Workflow

1. Resolve the bundled images relative to this skill directory, never relative to a previous conversation's scratch workspace. Inspect `assets/style-mood-board.png` before generating. Use `assets/original-mage.png` when finer rendering details or the original character are relevant.
2. Use the mood board as a visual style reference in the image-generation call, not merely as a text description. Pass its resolved local path through the tool's supported image-reference parameter. Follow the available image-generation skill/tool instructions; never invent parameters. If the required image cannot be loaded, report that limitation instead of claiming it was referenced.
3. Replace `[CHARACTER DESCRIPTION]` in the reusable prompt below with the user's subject, costume, equipment, palette, and pose. Make reasonable creative choices for unspecified details. Follow explicit user changes over defaults.
4. Generate the requested character using the available image-generation tool. Default to one full-body, front-facing, centred character with a truly transparent background, unclipped equipment, and modest padding. Set the tool's transparency option when available.
5. For multiple requested characters or male/female variants, generate each as a separate standalone image. Do not generate a combined sheet and cut it up unless explicitly requested.
6. Inspect the result for the requested character features, style fidelity, readable silhouette, complete framing, and transparency. Correct material mismatches before delivery. Follow current image output and saving instructions.

Use the board's parchment, labels, swatches, and multiple figures only as reference presentation. Never reproduce them in a single-character output. Preserve rendering and material language without automatically copying the original mage's hood, staff, lantern, or colour placement onto every character. Adapt humanoid proportions and facial rules appropriately for nonhuman enemies.

## Reusable prompt

Create [CHARACTER DESCRIPTION] using the attached mood board as the visual style reference.

Match its hand-painted storybook fantasy aesthetic: strong silhouette, compact proportions, oversized head, simple expressive features, and irregular thin-to-medium dark ink outlines. Use visible gouache-like brushwork, softly layered colour, matte surfaces, worn materials, and gently shaded forms.

Choose a cohesive, muted palette of earthy colours, with restrained amber or pale cyan magical accents where appropriate. Preserve the reference’s balance of whimsical charm and quiet darkness. Adapt the costume, equipment, and colours to the requested character while keeping the same rendering style.

Output one centred, full-body, front-facing character as a transparent PNG. Keep all equipment fully visible and the design readable at small gameplay sizes. No text, mood-board layout, scenery, ground shadow, photorealism, glossy 3D rendering, pixel art, or smooth vector finishes.

## Visual fidelity checks

- Retain tactile dry-brush pigment and irregular ink contours; avoid plastic or airbrushed surfaces.
- Use compact storybook proportions, approximately 3–4 heads tall for humanoids, simple dark oval eyes and understated mouths unless the request specifies alternatives.
- Prefer slate, olive, umber, ochre and cream as a starting palette, with small luminous accents; allow requested colours.
- Distinguish soft form shading and dark folds from unwanted cast ground shadows. Preserve the source's depth and weathered cloth, wood, leather and brass textures.
- Keep each character distinct while retaining the same rendering style.
