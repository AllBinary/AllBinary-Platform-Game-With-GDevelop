# GDGameSpineJavaLibraryM

This optional module plays Spine JSON and 4.3 binary exports using the AllBinary Java runtime. The shared `GDSpineSprite` and `GDSpineRasterizer` draw textured regions and meshes in slot order.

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

Use the project's actual resource names. A `.skel` filename selects binary input. Match the sprite animation names to the clips in the skeleton. For an atlas with multiple pages, `gdSpine.pages` can map each original page name to a project image resource. For example, `"pages": {"Hero.png": "hero.png", "Hero 2.png": "hero_2.png"}`. The `image` field applies to the first page when no explicit mapping exists.

If the source instance and its tweens still use the skeleton pivot, set `"origin": "skeleton"` inside `gdSpine`, or use `-Dgd.spine.origin=skeleton` with the generator. This fits the original Music Jukebox disk coordinates. The default `sprite` keeps normalized top-left coordinates, as used by Calcopus. Playback applies the GD object speed scale and retains fractional milliseconds across updates.

## Use the animation API

The numeric GDevelop action `SpineObject::SpineObject::SetAnimation` sets the mixing duration in seconds for the selected instances. For example, the value `0.2` makes subsequent clip changes crossfade for 200 ms. The matching `Animation` condition compares that duration. Choose the clip itself with the normal named animation action. Existing normalized Sprite exports start with zero mixing unless their events set it.

```java
final GDSpineAnimation animation = GDSpineAnimation.readJson(jsonText, atlasText);
animation.setAnimationLooping("walk", true);
animation.advanceMillis(16);
```

Call `advanceMillis` with elapsed time on each tick. The loader accepts strings or input streams. To use an existing skeleton, pass it to the constructor. Use `setSkin` for named skins and `getEvents()` for the latest tick's events. For custom rendering, iterate from zero to `getDrawCount() - 1` with `getDraw(index)`. Each part exposes world vertices, normalized UVs, triangle indices, texture name, tint and blend mode. Consume the arrays before the next update.

For a binary skeleton, call `GDSpineAnimation.readBinary(skeletonBytes, atlasText)` or `GDSpineAnimation.readBinaryStreams(binary, atlas)` for input streams. JSON also supports `readJsonWithoutAtlas(json)` and `readJsonStreams(json, atlas)`. Select a clip after loading. The caller owns the streams. Binary input is limited to 32 MiB. The local tests use 4.3.75-beta exports. Earlier binary formats have different layouts and are rejected.

The single-argument selector loops. The two-argument form accepts a loop flag. A missing name leaves the old pose intact. Selecting the same clip and loop mode preserves playback time. Use `restart()` to replay it explicitly.

## Layer and queue clips

Track zero is the sprite's main animation. Higher track numbers overlay the lower tracks. This example gives a running character a wave on a second track and queues a transition to a resting arm pose.

```java
animation.setAnimationLooping("run", true);
animation.setMix("wave", "rest-arm", 0.25f);
animation.setTrack(1, "wave", false, 0.75f, false);
animation.addAnimation(1, "rest-arm", true, 0f);
animation.advanceMillis(16);
```

The last two `setTrack` arguments are weight from zero to one and an additive bone-motion flag. `addAnimation` accepts a delay in seconds. A zero delay starts the next clip at the previous clip's duration minus its mix time. Use `clearTrack(1)` to reveal the base pose. The main getters refer to track zero. `getTrackTime(index)` and `getTrackAnimationName(index)` inspect other tracks. `isPlaying()` covers all tracks. These are Java playback APIs. The sprite's named animation action still selects track zero.

## Scope and tests

The readers support a subset of Spine 4.x JSON and 4.3 binary features, including point attachments, weighted bounding boxes, linked and weighted meshes, deformation, sequences, animated inheritance, draw-order folders, nested sliders, clipping, inverse kinematics and physics constraints. Skin changes activate the selected bones and constraints. See the [core notes](../../working_thirdparty/graphics/spine/JAVA-CORE.md) for limits on transitions, slider order, paths and transforms.

The adapter reports events crossed during playback, including repeated keys at the same time and events from complete loops between ticks. Read the event list before the next update. The first and last partial loops are always included. For long pauses, `wereEventsTruncated()` reports whether complete intermediate loops exceeded a budget of 65,536 event entries. Event audio paths, volume and stereo balance are metadata only. The adapter never opens or plays these files.

Run the module tests with these optional Maven properties to exercise local exports. The tests read the files in place.

* `-Dgd.spine.examples=<GDevelop-examples-sanitized>/examples` enables Calcopus and Music Jukebox.
* `-Dgd.spine.upstream=<spine-runtimes-4.3>/spine-libgdx/spine-libgdx-tests/assets` enables Spineboy, Goblins, Raptor, Cloud Pot, Coin, Sack, Mix and Match, Celestial Circus, Snowglobe and Dragon.

Check [Spine runtime licensing](https://esotericsoftware.com/spine-runtimes-license) before distribution.

Use `setAnimation(name)` for a looping clip on the main track, `setAnimationLooping(name, loop)` to set the looping flag or `setTrackAnimation(index, name, loop)` for another track. Construct single-page sprite factories with `GDSpineSprite.Factory.singleTexture` or `singleTextureWithOrigin`. Generated code uses the full constructor for page arrays and binary input.
