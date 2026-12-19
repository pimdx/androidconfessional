SISTER 2    /    BLACK CROSS 3.1    /    IRAY

Use one of these options with your local Genesis 9 Shirokage installation.

1. For the complete scene, open Sister 2 - Black Cross Iray.duf.
2. For the existing 3.1 Black Cross scene, select Shirokage in Scene and
   use File > Merge with Apply to Black Cross 3.1 - Body only.duf. Save as a
   new scene to keep your current pose. This preset expects the original
   cross layer in Body Base Color and updates five Body shader channels.

For the translucency fix alone, choose Shirokage > Surfaces > Body.
Assign Body - Translucency Weight.png to Translucency Weight at 0.70,
with linear gamma 1. Leave Cutout Opacity alone.

The complete fix also adds the cross to Translucency Color and suppresses
the porcelain grooves and detail under the black patch using the Normal Map,
Detail Weight and Specular Lobe 1 Roughness channels. This is a surface
treatment, so the shape of the mesh and reflections from light remain.

Keep these files and the original Black Cross and Soft Bevel folders at
their existing paths. For the bare porcelain finish, use the Soft Bevel
scene. Hiding only the Base Color layer leaves the Iray masks in place.
