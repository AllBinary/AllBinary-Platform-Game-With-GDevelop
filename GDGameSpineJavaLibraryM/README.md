# GDGameSpineJavaLibraryM

This optional module plays Spine JSON exports using the AllBinary Java runtime. The shared `GDSpineSprite` and `GDSpineRasterizer` draw textured regions and meshes in slot order.

## Bind a sprite

Include `"Spine"` in the normalized project's `properties.gdGameLibraries` array. For a project with one skeleton and atlas, add `"gdSpine": {}` to the normalized sprite object. To select resources explicitly, use a binding like this on the sprite.

```json
{
  "gdSpine": {
    "spine": "hero.json",
    "atlas": "hero.atlas",
    "image": "hero.png"
  }
}
```

Use the project's actual resource names. The sprite renderer supports one texture page per sprite. Match the sprite animation names to the clips in the skeleton.

## Use the animation API

```java
final GDSpineAnimation animation = GDSpineAnimation.readJson(jsonText, atlasText);
animation.setAnimation("walk", true);
animation.advanceMillis(16);
```

Call `advanceMillis` with elapsed time on each tick. The loader accepts strings or input streams. To use an existing skeleton, pass it to the constructor. Use `setSkin` for named skins and `getEvents()` for the latest tick's events. For custom rendering, iterate from zero to `getDrawCount() - 1` with `getDraw(index)`. Each part exposes world vertices, normalized UVs, triangle indices, texture name, tint and blend mode. Consume the arrays before the next update.

The single-argument selector loops. The two-argument form accepts a loop flag. A missing name leaves the old pose intact. Selecting the same clip and loop mode preserves playback time. Use `restart()` to replay it explicitly.

## Scope and tests

The reader supports a subset of Spine 4.x JSON, including linked and weighted meshes, deformation, sequences, animated inheritance, draw-order folders, sliders, clipping, inverse kinematics and physics constraints. Path and transform constraints have [limitations](../../working_thirdparty/graphics/spine/JAVA-CORE.md). Binary skeletons, multi-track mixing and event replay across multiple skipped loops remain unsupported.

Run the module tests with these optional Maven properties to exercise local exports. The tests read the files in place.

* `-Dgd.spine.examples=<GDevelop-examples-sanitized>/examples` enables Calcopus and Music Jukebox.
* `-Dgd.spine.upstream=<spine-runtimes-4.3>/spine-libgdx/spine-libgdx-tests/assets` enables Spineboy, Goblins, Raptor, Cloud Pot, Coin, Sack and Mix and Match.

Check [Spine runtime licensing](https://esotericsoftware.com/spine-runtimes-license) before distribution.
