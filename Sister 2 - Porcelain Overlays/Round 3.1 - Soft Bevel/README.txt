ANDROID CONFESSIONAL    /    SISTER 02
ROUND 3.1    /    B    /    SOFT BEVEL

Open Sister 2 - Soft Bevel 3.1.duf in DAZ Studio. Keep this folder in
E:\Projects\androidconfessional\Sister 2 - Porcelain Overlays\Round 3.1 - Soft Bevel
The scene uses local absolute paths and requires your existing Noki Shirokage
and Genesis 9 library. Keep the ZIP contents together at the path above.

The face, collar, back, ribs, limbs and hips share a continuous seam layout.
The chest seams meet at the collar and follow the outer edge and lower fold.
The inner thigh curves continue around each leg, leaving the center clear.
The nominal bevel width is up 32%, with local adjustments at the lower fold.
Extra arm bands, kneecap circles and cross are omitted.

For a lighting check, switch the viewport to NVIDIA Iray. A broad side light
should pick up the bevel. Texture Shaded can help check line placement.
The normal map creates depth through lighting and preserves the silhouette.

MATERIALS    /    Head, Body, Arms, Legs
Each surface has four matching 4096 x 4096 PNGs. The DUF applies them already.
To adjust the effect on Shirokage in Surfaces > Editor, use these settings.

Base Color    Top-level PNG above the original in Layered Image Editor
              Source Over, 85% Head, 95% elsewhere. Disable previous seams.
Normal Map    Normal folder, gamma 1, strength 0.78 Head or 0.92 elsewhere
              Base Bump off. Keep Shirokage's existing Detail Normal Map.
Specular Lobe 1 Roughness
              Roughness folder, Source Over at 88% on the original roughness
              map, linear gamma. Keep the original surface multiplier.
Detail Weight Detail Weight folder, gamma 1, strength 1

Teardrop.png shows the full unwrapped chest paths, including hidden edges.
Placement.png and Details.png are flat UV checks on the Shirokage base morph.
Bevel study.png is a lighting approximation using an actual Body map junction
on a curved test surface. Use Iray to judge the final material.
