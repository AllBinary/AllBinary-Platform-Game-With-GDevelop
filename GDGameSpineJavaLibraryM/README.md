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

If the source instance and its tweens still use the skeleton pivot, set `"origin": "skeleton"` inside `gdSpine`, or use `-Dgd.spine.origin=skeleton` with the generator. This fits the original Music Jukebox disk coordinates. The default `sprite` keeps normalized top-left coordinates, as used by Calcopus. Playback applies the GD object speed scale and retains fractional milliseconds across updates.

## Use the animation API

```java
final GDSpineAnimation animation = GDSpineAnimation.readJson(jsonText, atlasText);
animation.setAnimation("walk", true);
animation.advanceMillis(16);
```

Call `advanceMillis` with elapsed time on each tick. The loader accepts strings or input streams. To use an existing skeleton, pass it to the constructor. Use `setSkin` for named skins and `getEvents()` for the latest tick's events. For custom rendering, iterate from zero to `getDrawCount() - 1` with `getDraw(index)`. Each part exposes world vertices, normalized UVs, triangle indices, texture name, tint and blend mode. Consume the arrays before the next update.

The single-argument selector loops. The two-argument form accepts a loop flag. A missing name leaves the old pose intact. Selecting the same clip and loop mode preserves playback time. Use `restart()` to replay it explicitly.

## Layer and queue clips

Track zero is the sprite's main animation. Higher track numbers overlay the lower tracks. This example gives a running character a wave on a second track and queues a transition to a resting arm pose.

```java
animation.setAnimation("run", true);
animation.setMix("wave", "rest-arm", 0.25f);
animation.setTrack(1, "wave", false, 0.75f, false);
animation.addAnimation(1, "rest-arm", true, 0f);
animation.advanceMillis(16);
```

The last two `setTrack` arguments are weight from zero to one and an additive bone-motion flag. `addAnimation` accepts a delay in seconds. A zero delay starts the next clip at the previous clip's duration minus its mix time. Use `clearTrack(1)` to reveal the base pose. The main getters refer to track zero. `getTime(index)` and `getAnimationName(index)` inspect other tracks. `isPlaying()` covers all tracks. These are Java playback APIs. The sprite's named animation action still selects track zero.

## Scope and tests

The reader supports a subset of Spine 4.x JSON, including linked and weighted meshes, deformation, sequences, animated inheritance, draw-order folders, nested sliders, clipping, inverse kinematics and physics constraints. Skin changes activate the selected bones and constraints. See the [core notes](../../working_thirdparty/graphics/spine/JAVA-CORE.md) for limits on transitions, slider order, paths and transforms. Binary `.skel` exports remain unsupported.

The adapter reports events crossed during playback, including repeated keys at the same time and events from complete loops between ticks. Read the event list before the next update. The first and last partial loops are always included. For long pauses, `wereEventsTruncated()` reports whether complete intermediate loops exceeded a budget of 65,536 event entries. Event audio paths, volume and stereo balance are metadata only. The adapter never opens or plays these files.

Run the module tests with these optional Maven properties to exercise local exports. The tests read the files in place.

* `-Dgd.spine.examples=<GDevelop-examples-sanitized>/examples` enables Calcopus and Music Jukebox.
* `-Dgd.spine.upstream=<spine-runtimes-4.3>/spine-libgdx/spine-libgdx-tests/assets` enables Spineboy, Goblins, Raptor, Cloud Pot, Coin, Sack and Mix and Match.

Check [Spine runtime licensing](https://esotericsoftware.com/spine-runtimes-license) before distribution.
