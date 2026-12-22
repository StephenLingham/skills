# From blockout to engine

## Lantern Grove examples

Use scripts/build.py as editable source. Model in metres, Z up and front facing −Y. Root is the shared origin. A direct child Empty marks each pivot. Mesh vertices are stored relative to that pivot. All part transforms start with identity scale and rotation. The glTF exporter converts axes. Confirm forward in Godot using a named landmark or eye direction and avoid applying the same correction twice.

|Asset|Shape and pivot lesson|
|---|---|
|mage|Swept hat, honey brim, scarf and dark face. Rotate Head and sleeves about their own joints.|
|golem|Bevel stone blocks at actual size, recess face, reserve mint for the eyes and core.|
|slime|Offset progressively smaller rings to create asymmetry. Scale Body around the floor for squash.|
|ghost|Scalloped hem and two independent arms. Allow intentional floor clearance.|
|spider|Separate eight legs named Leg.L0 to Leg.L3 and Leg.R0 to Leg.R3. Split knees for planted multi-joint IK.|
|chest|Lid origin at rear hinge. The closed solid base needs an inset cavity if players can see inside.|
|staff and sword|Origin within grip, blade or staff along +Z. Fit the receiving hand before attaching a socket.|
|crystal|Floating facets and two satellites. Use the central pivot for rotation.|
|tree|Shared canopy language and broad light-dark grouping. Keep collision on trunk for free traversal.|

The kit uses hard, flat faces with small bevels and separate rigid components. It has no skinning, texture maps, generated collisions or automatic LODs. Multiple material surfaces make it an authoring example. For a crowd, bake a palette or vertex colours and merge compatible geometry after preserving pivots or transferring weights. Do not bake disconnected rigid pieces into a flexible anatomical mesh.

## Generate and refine

- Sketch projected heights and negative spaces first. Read the character at the smallest camera footprint. Give tools and ears room to rotate. Use a slightly stronger hand or weapon silhouette when small. Match reference proportions in orthographic views before detailing.
- Use explicit cross sections for garments, bevelled boxes for carved surfaces, BMesh cylinders along bones and low-resolution curves for cables or vines. For repeatable variations seed a local random generator and record inputs. Mirror around a deliberate plane, merge seam vertices and verify winding. Use Geometry Nodes for repeated vegetation with exposed count and seed. Realise or bake only what the export needs.
- For minimalist or voxel styles group large colour masses and remove hidden interiors. For hand-painted fantasy unwrap seam lines away from focal areas, pack a padded atlas and preserve texel density. For cel shading define normals and material IDs with game-shaders. For semi-realistic characters budget anatomical references, sculpt, retopology, deformation tests and baking before promising final quality.
- Clean duplicate and zero-area faces, check isolated components, inverted normals, non-manifold edges, excessive n-gons and unintended overlaps. Avoid mirrored negative scale at export. Preserve seams and place edge loops either side of bending joints. Flex shoulders, hips and knees early. Leave room under shoulder pads. Test gripping both weapon sockets and the empty-hand pose.
- Use Principled materials and limited scalar parameters for portable GLB. Convert palette colours once from sRGB to linear. Use sRGB for colour maps and non-colour data for normal, roughness and metallic maps. Bake complex procedural networks. Confirm colours after import under the intended light.
- Isolate game geometry. Export GLB with Y-up conversion and no embedded test cameras. Keep .blend sources outside the project import path unless direct import was chosen. Check material slots, units, roots, bounds, winding, rest transforms and IDs after reimport. Keep gameplay scripts in a wrapper outside the imported scene.

## Budget and scale
For this demonstration the golem Slam is a heavy forward strike against a torso-height target. Its fists do not reach ground level. Use a separate kneeling pose for a ground slam.

Illustrative starting triangle counts are 50–300 for pickups, 100–1,000 for props, 300–1,500 for common enemies, 1,000–3,000 for elites, 2,000–8,000 for heroes and 5,000–15,000 for bosses. Simpler models can fall below those bands. Measure the exported indexed geometry, surfaces, texture memory, bones and shadows. Hard normals and UV seams can split runtime vertices. The generator records actual exported triangle and primitive counts, not draw calls.

Keep the original source. For distant versions remove small accessories, simplify curves and bevels, then decimate a duplicate while preserving UV and material boundaries. Compare projected contour and animation. Check Godot import LOD settings before creating extra meshes. Prefer capsules and boxes for moving bodies, and simple convex pieces for complex blockers. Test collision separately from render proportions. Share geometry and materials for repeated scenery. Group by visibility region. With game-performance measure representative visible groups of 10, 50, 100 and 500 only where relevant. Record renderer, hardware, frame-time distribution and readability before and after.

## Source notes

- [Blender BMesh](https://docs.blender.org/api/current/bmesh.html) documents mesh construction and ownership. Free temporary meshes. Inspect the installed version's operator signatures before porting bevel scripts.
- [Blender glTF exporter](https://docs.blender.org/manual/en/4.0/addons/import_export/scene_gltf2.html) describes runtime vertex splitting and material conversion. Use the matching manual for the target Blender version.
- [Godot 3D formats](https://docs.godotengine.org/en/stable/tutorials/assets_pipeline/importing_3d_scenes/available_formats.html) recommends glTF 2.0. Prefer explicit exports for reproducible review.
- Optional reference catalogues include [Kenney](https://kenney.nl/assets), [Quaternius](https://quaternius.com/), [Poly Haven](https://polyhaven.com/) and [ambientCG](https://ambientcg.com/). Record exact asset URL, author, licence, attribution and intended redistribution for every external component. Check models, textures and fonts separately.
- Consider [MeshLab](https://www.meshlab.net/) for independent mesh inspection. [Meshy](https://www.meshy.ai/) and [Tripo](https://www.tripo3d.ai/) are optional external generation routes. Only use with explicit authorisation for uploads and any paid action. Check current terms, availability and commercial rights. Rework topology, scale, material count and rig compatibility locally. The kit requires no third-party assets or accounts.
