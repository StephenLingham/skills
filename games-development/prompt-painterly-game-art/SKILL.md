---
name: prompt-painterly-game-art
description: Create, edit, and prompt consistent hand-drawn painterly 2D game art. Use for game characters, enemies, bosses, pickups, props, seamless textures, backgrounds, and asset variations in this established whimsical fantasy style; support transparent PNG assets, front-facing compositions, and gameplay readability while preserving asset-specific requirements.
---

# Painterly 2D Game Art

## Build the asset brief

1. Identify the asset type, subject, distinguishing features, pose or state, colours, view, background, dimensions, and number of outputs from the request.
2. Preserve explicit requirements over defaults: anatomy, equipment, expressions, open/closed states, floating versus grounded forms, framing, perspective, and palette. Do not impose no legs or floating anatomy on every enemy.
3. Use sensible defaults for unspecified details. Ask only when a missing requirement materially blocks the result; do not seek routine reconfirmation.
4. Read [references/style-prompt.md](references/style-prompt.md) before composing a prompt. Preserve its visual foundation across assets and variations. Read [references/asset-guidance.md](references/asset-guidance.md) for category-specific examples and requirements.

## Apply the visual foundation

- Prioritise a strong silhouette, stylised proportions, and clear large shapes readable at gameplay scale.
- Use expressive, varied linework: predominantly thin-to-medium ink-like outlines, with thicker emphasis where useful.
- Combine a cohesive limited palette, flat colour blocks, soft gradients, and subtle painterly or watercolour texture.
- Use gentle ambient lighting, restrained ethereal glow where appropriate, and minimal shading. Avoid cast shadows, ground shadow blobs, and dramatic lighting unless explicitly requested.
- Use rounded organic forms, slight asymmetry, matte tactile surfaces, and minimal expressive facial features where the subject has a face.
- Balance whimsical charm with subtle darkness. Avoid photorealism, harsh realistic lighting, excessive microdetail, heavy texture noise, and unrequested pixel art.

## Choose asset-specific constraints

| Asset | Defaults and requirements |
| --- | --- |
| Characters and enemies | Centre a complete front-facing subject on transparent PNG; keep limbs and equipment within frame, with modest padding. Make pose and key features readable. Use 512 × 512 as a prompt target if unspecified. |
| Bosses | Retain the same visual language; convey threat through silhouette, scale cues, and a few distinctive features rather than dense ornament. |
| Pickups | Create one easily recognised icon or object on transparent PNG. Keep the main shape clear beneath restrained glow; avoid tiny unreadable decoration. |
| Props | Show one centred object on transparent PNG, preserving the requested state and functional parts. Avoid adding a scene, ground plane, or unrelated objects. Use the gameplay perspective if specified. |
| Textures and tiles | Use an opaque full-canvas PNG unless transparency is requested. Default to 1024 × 1024 as a prompt target. For seamless requests, specify matching opposite edges, uniform visual density, no border, no vignette, and no isolated focal subject. Use the requested top-down or other surface view. |
| Backgrounds | Fill the canvas with a simple supporting environment and restrained contrast so gameplay subjects stand out. Preserve requested camera view and aspect ratio; do not impose front-facing sprite framing or transparency. |

Treat sizes as requested targets, not verified output dimensions. Check actual dimensions when tools permit and report any material mismatch.

## Compose and execute

Build each prompt in this order:

1. State the asset, count, distinguishing design, pose/state, and required details concretely.
2. Incorporate the canonical style prompt, adjusting only to resolve explicit user requirements or asset-specific constraints.
3. Append view, framing, PNG/background requirements, target dimensions, and exclusions relevant to this asset.

Use this reusable structure:

> Create one [asset type]: [subject and identifying features], [pose/state], [palette]. [Canonical style prompt.] [View and framing]. [Transparent background for isolated assets, or full-canvas surface/environment]. [Target size]. [Asset-specific constraints and exclusions].

- For prompt-only requests, return a complete usable prompt. Do not generate an image unless requested.
- For image creation or editing, use the available image-generation tool and its applicable instructions. Set its transparency option explicitly for transparent assets; wording alone is insufficient.
- For multiple standalone assets, generate each separately as an individual image. Do not generate a collage or sheet and cut it up. Use a sheet only when explicitly requested.
- For references or edits, inspect the provided image, include it through the tool's supported reference mechanism, and preserve identity, silhouette, proportions, and unrequested features. Do not assume an unseen earlier reference is available.
- For colour variants, change only the requested colours and maintain composition, equipment, proportions, and style.
- For animation or sprite sheets, preserve character identity, frame scale, baseline, and equipment; follow the requested frame count and layout. Do not claim animation consistency without inspecting the result.

## Inspect and refine

When the resulting image is available for inspection, check silhouette readability at small scale, palette coherence, outline weight, moderate texture, anatomy, required features, pose/state, framing, count, and background treatment. Check alpha transparency and seamless edges with appropriate file tools if available; a checkerboard drawn into an image is not transparency. Keep glow from obscuring the outline or clipping at the canvas edge.

Correct visible failures through targeted edits or regeneration. Do not claim alpha, dimensions, seamlessness, or engine readiness from prompt text alone. Deliver the requested assets with a concise description; follow the image tool's display and saving instructions.
