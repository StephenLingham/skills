---
name: character-art-style-3-brotato
description: Create or edit consistent bold cartoon human characters for 2D games using the bundled Human Heroes mood board. Use when the user invokes character-art-style-3-brotato or requests this Brotato-inspired style with people rather than potato-shaped characters, including mages, knights, rogues, rangers, engineers, enemies, and character variants. Default to separate transparent PNGs for standalone characters.
---

# Character Art Style 3

## Visual reference

Use `assets/human-heroes-moodboard.png` as the primary style reference. Resolve it relative to this skill directory and inspect it with the image viewing tool before generation. Include its absolute local path as a referenced image when calling the image generation tool. Treat the board as a style reference, not an edit target or a scene to reproduce.

Follow the board's actual appearance: compact human chibi anatomy, bold black contours, flat colour areas with restrained simple shading, expressive faces, and distinct equipment. Use Brotato as an inspiration for simplicity and small-scale readability while retaining the board's clearly human designs.

## Style rules

- Give characters a distinct head, visible hair or other requested head details, neck, clothed torso, two arms and hands, and two separate short legs and boots. Use approximately 2.5–3 heads of height. Preserve anatomy appropriate to user-requested species or creatures.
- Keep heads oversized and limbs compact. Avoid potato bodies, vegetable shapes, featureless blobs, and head-only characters unless explicitly requested.
- Use bold, slightly irregular black outer contours and simpler internal lines. Keep silhouettes clean and recognizable at small sprite sizes.
- Use rounded simplified forms with a few angular accents. Express personality through eyebrows, eyes, hair, posture, and one or two identifying outfit features.
- Use cohesive limited colours: muted teal, blue, berry red, violet, mustard gold, leather brown, steel grey, and varied natural skin tones. Adapt accent colours to the requested character.
- Use mostly flat fills with a few simple shadow patches or restrained highlights, matching the board. Avoid photorealism, 3D rendering, elaborate gradients, painterly texture, noisy detail, and excessive armour or fabric ornament.
- Keep equipment simple, slightly oversized, and readable. Place weapons so they do not obscure the face or silhouette.

## Workflow

1. Extract the requested character, clothing, species, gender, colours, equipment, pose, and output count. Preserve explicit requirements over defaults.
2. Inspect and attach the bundled mood board as the style reference. For edits, also inspect the target and include both images with their roles identified; preserve the character's identity and requested invariants.
3. Use the image generation tool. Generate one separate image per requested standalone character unless the user requests a sheet, lineup, or mood board.
4. Default to a centred full-body front-facing or slight three-quarter standing pose, complete visible equipment, minimal safe padding, and a genuinely transparent PNG background. Request transparency through the tool, not a checkerboard imitation. Omit text, labels, scenery, ground planes, and cast shadows on standalone assets.
5. Inspect the result for style consistency, requested details, intact limbs, readable silhouette, unclipped equipment, and genuine transparency. Correct material defects with a targeted edit.
6. For sheets or animations, preserve proportions, palette, outfit, and equipment across frames. Follow the user's layout and frame requirements; do not imply a decorative sheet is a validated animation asset.

## Reusable generation prompt

> Create [CHARACTER DESCRIPTION] as a standalone 2D game character matching the attached Human Heroes mood board. Treat the board as a style reference only. Use compact human chibi proportions, approximately 2.5–3 heads tall, a distinct head and clothed torso, two arms with hands, and two separate short legs with boots. Use bold slightly irregular black outlines, simplified rounded shapes, expressive minimal facial features, a cohesive limited palette, mostly flat colours, and restrained simple shading. Preserve [REQUIRED DETAILS]. Give the character a strong silhouette and simple readable equipment suitable for small gameplay sprites. Show the complete body and equipment in a centred [POSE] composition with minimal safe padding. Use a genuinely transparent PNG background, with no text, scenery, ground plane, or cast shadow. Avoid potato-shaped anatomy, featureless blobs, photorealism, 3D rendering, painterly texture, and excessive detail.

Replace placeholders with the user's request. For nonhuman enemies, adapt anatomy while preserving the same outline, colour, shading, and silhouette language. For new mood boards, use the reference board's visual organization as appropriate and allow labels and an opaque background.
