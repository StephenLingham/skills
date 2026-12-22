# Blender export review
In a new background process from this skill, render a trusted GLB to a fresh directory with Cycles on CPU. It writes transparent PNG files. The simple lighting rig is for diagnostic views. Match the actual game camera, shaders and lighting separately.

    blender -b -t 2 --python-exit-code 1 -P scripts/render.py -- /path/mage.glb /path/views --frames 4 --size 512 --angle 0 --samples 16
    blender -b -t 2 --python-exit-code 1 -P scripts/render.py -- /path/mage.glb /path/poses --clip Cast --frames 13 --size 512 --elevation 20

The default camera starts at 25 degrees around the model. Without a clip the camera orbits for one turn. With an imported NLA track it stays fixed and samples the full action including both endpoints. For a seamless looping video remove the duplicated endpoint. Estimate framing from the posed mesh vertices at nine times. Check high speed or unusually wide movements for clipping. Increase samples if noisy. Use a suitable detail proxy for large meshes.

Review a contact sheet before encoding. For example, for a 1.3 second clip with 13 source images, set the input rate to 10. Select a background colour for transparent areas when exporting opaque media.

    magick montage /path/poses/mage_*.png -tile 5x -geometry 256x256+4+4 -background "#243347" /path/poses.jpg
    ffmpeg -framerate 10 -i /path/poses/mage_%04d.png -pix_fmt yuv420p -movflags +faststart /path/preview.mp4
    ffmpeg -framerate 10 -i /path/poses/mage_%04d.png -filter_complex "split[a][b];[a]palettegen[p];[b][p]paletteuse" /path/preview.gif

Use installed equivalents when needed. Confirm timing, transparency, file dimensions and whether the destination should loop. Avoid distributing third-party models in an interactive preview without the appropriate rights.

For matched reviews set --span to the same positive width in metres across candidates. Choose enough room for the largest motion, inspect for clipping, and keep --size, --angle, --elevation and --samples identical. The default fits each asset separately. Align the feet in a comparison sheet or use a common scene when floor position matters.
