# GDGames library mappings

At the top level of a GDevelop project, put the adapter names under `properties.gdGameLibraries`. For example, this configuration requests the 3D physics and navigation adapters.

```json
{
  "properties": {
    "gdGameLibraries": ["Jolt", "Recast4j"]
  }
}
```

| Feature | Java library adapter | Existing behavior adapter |
|---|---|---|
| 3D rigid bodies | `Jolt` · [GDJoltPhysics](../GDGameJoltJavaLibraryM/src/main/java/org/allbinary/game/scene3d/GDJoltPhysics.java) | `PartialFromJolt` · [GDPartialFromJoltPhysics](../GDGamePartialFromJoltJavaLibraryM/src/main/java/org/allbinary/game/scene3d/GDPartialFromJoltPhysics.java) |
| 2D physics | `JBox2D` · [GDJBox2D](../GDGameJBox2DJavaLibraryM/src/main/java/org/allbinary/game/physics/jbox2d/GDJBox2D.java) | `PartialFromBox2D` · [GDPartialFromBox2D](../GDGamePartialFromBox2DJavaLibraryM/src/main/java/org/allbinary/game/physics/box2d/GDPartialFromBox2D.java) |
| Navigation | `Recast4j` · [GDRecast4jNavigation](../GDGameRecast4jJavaLibraryM/src/main/java/org/allbinary/game/scene3d/GDRecast4jNavigation.java) | `PartialFromRecast` · [GDPartialRecastNavigation](../GDGamePartialFromRecastJavaLibraryM/src/main/java/org/allbinary/game/scene3d/GDPartialRecastNavigation.java) |
| Animation | `Spine` · [GDSpineAnimation](../GDGameSpineJavaLibraryM/src/main/java/org/allbinary/game/spine/GDSpineAnimation.java) | `PartialFromSpine` · [GDPartialFromSpineAnimation](../GDGamePartialFromSpineJavaLibraryM/src/main/java/org/allbinary/game/spine/GDPartialFromSpineAnimation.java) |

The module directory for each name is `GDGame<name>JavaLibraryM`. The Java generator writes the selected modules to GDGameOptionalLibrariesP and their artifacts to GDGameOptionalLibrariesJavaLibraryM. Names are case sensitive and duplicates are ignored. Omitting the property preserves existing behavior.

## Scene integration

For a single validation build, pass `-Dgd.libraries=Jolt,Recast4j` to GDGenerator. Select `-Dgd.scene3d.java=true` for 3D, with `-Dgd.scene3d.android=true` or `-Dgd.scene3d.web=true` for the corresponding target. Android uses the `gdScene3d` Gradle property. The optional `gdSceneVerification` property selects the isolated test application ID. Leave that property off for distribution.

For Spine, see the [JSON, binary, atlas and origin options](../GDGameSpineJavaLibraryM/README.md). The generator accepts `-Dgd.spine.sprite=<object>` on normalized Sprite projects, and `-Dgd.spine.origin=skeleton` when the source coordinates refer to the skeleton pivot.

The 2D Recast adapter retains triangles on grid maps to keep browser startup responsive. Indexed 3D meshes still support polygons with up to six vertices. A terrain sample, a navigation request, a completed path and a rigid-body collision are distinct observations in the validation reports.

Selecting `Jolt` connects the JOGL scene to the Java rigid-body provider through ServiceLoader. Android and Web use the portable solver directly. The current scope includes sphere, box, capsule, cylinder and mesh contacts. The character and car controllers still handle their own movement, gravity and response. They consult Jolt for obstacle and ground queries.

Build the shared JOGL scene library from the current sources before installing the selected adapters. For separate application builds, run `mvn install` in `GDGameOptionalLibrariesP` after generating each game, including when switching back to a game with no adapters. A single reactor containing the scene library, optional projects and application also works. If assembling a combined JAR, preserve the `META-INF/services/org.allbinary.game.scene3d.GDSceneRigidBodies` entry.

Selecting `Recast4j` connects scene navigation to the Recast and Detour route provider. To enable an adapter for one generator invocation without editing the input file, pass `-Dgd.libraries=Recast4j` or a comma-separated list of provider names to the JVM.

For [Spine animation](../GDGameSpineJavaLibraryM/README.md), select `Spine` and bind the normalized sprite to its JSON and atlas. With a single skeleton in the resource project, the generation flag `-Dgd.spine.sprite=octopus_spine` both selects the adapter and names the sprite. The AllBinary Java renderer draws the posed triangles using GDGames surfaces.

## Build

Use JDK 17 to run Maven with the existing AllBinary dependencies and the adjacent `working_thirdparty` checkout. Run `mvn test` here for the combined matrix. The reactor builds all four libraries from source, including the adapted JBox2D core. The unmodified upstream JBox2D jar does not provide the new API. Run `mvn install` here before building applications separately.

## Converter compatibility

Keep the shipped Java library and adapter code compatible with Java 5. The converter itself supports Java 11. Check the client sources against Java 5 platform classes, since setting the compiler's source level alone still allows calls to newer APIs.

Use one constructor per class and descriptive factory names for other construction paths. For example, `Vec2.of(x, y)` creates a vector from coordinates, `Vec2.copyOf(source)` copies one and `World.create(gravity)` chooses the default pool and broad phase. Use `vector.setXY(x, y)` for components and `vector.set(other)` for an existing vector. Update the Java callers and regenerate the parser XML when these APIs change.

The 3D adapter maps GD positions in pixels with Z up to Jolt metres using (x, z, -y). Its gravity vector is in metres per second squared. The partial scene adapter delegates to existing ballistic motion. The partial Box2D adapter uses the existing scene's GDPhysicsWorld. The Recast4j adapter takes mesh triangles or grid data. The partial navigation adapter uses the existing grid solver. The Spine adapter loads skeletal JSON and atlas data and the partial adapter uses named GD sprite animations.

The Java Jolt port is a subset. The Spine core does not load arbitrary Spine 4.2 exports. The earlier game-validation results cover the original execution paths. The adapter tests exercise the parallel implementations independently.
