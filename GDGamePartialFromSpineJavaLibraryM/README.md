# GDGamePartialFromSpineJavaLibraryM

Use this optional adapter when a project has already converted Spine animations to named GD sprite animations, as in the converted Calcopus example. The caller supplies the generated sprite object or calls `GDPartialFromSpineAnimation.setLayerAnimation(layer, name)`. The layer method resets the underlying player only after the generated object accepts a change.

Name lookup, playback timing and rendering remain with GDGames. This adapter uses no Spine runtime, skeletal transforms, track mixing, atlas loading or Spine 4.2 parsing. It cannot recover skeletal data from a sprite.
