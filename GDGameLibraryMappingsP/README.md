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

## JOGL sphere physics

Selecting `Jolt` tells the generated JOGL scene to load `GDJoltSceneBodies` through Java ServiceLoader. Each scene has its own world. Dynamic spheres exchange position and velocity with the generated events. Box contacts and sphere contacts feed the existing object selection and collision conditions. The scene uses the existing collision code for mesh and capsule obstacles. Projectile scenes, cars, dynamic boxes and unsupported body settings retain the previous motion path. A missing provider produces a startup error.

Build the shared JOGL scene library from the current sources before installing the selected adapters. For separate application builds, run `mvn install` in `GDGameOptionalLibrariesP` after generating each game, including when switching back to a game with no adapters. A single reactor containing the scene library, optional projects and application also works. If assembling a combined JAR, preserve the `META-INF/services/org.allbinary.game.scene3d.GDSceneRigidBodies` entry.

Other adapters are available to game code through Maven. Their selection alone leaves the generated event logic unchanged. Android and Web use their existing scene implementations.

## Build

Use JDK 17, the existing AllBinary Maven dependencies and the adjacent working_thirdparty checkout. Run `mvn test` here for the full matrix. Run `mvn install` here to populate the local repository before a separate application build. JBox2D uses the upstream Maven artifact 2.2.1.1. Its matching Java source is in working_thirdparty/physics/jbox2d. The other three Java projects are included as source modules.

The 3D adapter maps GD positions in pixels with Z up to Jolt metres using (x, z, -y). Its gravity vector is in metres per second squared. The partial scene adapter delegates to existing ballistic motion. The partial Box2D adapter uses the existing scene's GDPhysicsWorld. The Recast4j adapter takes mesh triangles or grid data. The partial navigation adapter uses the existing grid solver. The Spine adapter takes an already loaded skeleton and the partial adapter uses named GD sprite animations.

The Java Jolt port is a subset. The Spine core does not load arbitrary Spine 4.2 exports. The earlier game-validation results cover the original execution paths. The adapter tests exercise the parallel implementations independently.
