# Shared Scene3D JOGL library

The J2SE and Avian JOGL launchers use this module for the renderer, model loading, lighting, labels and dialogs. The default Java launch path is unchanged. Setting the JVM property `gd.scene3d.java=true` selects the generated Scene3D project.

For a standalone application build, run this from the GDGamesP root.

```powershell
mvn -f platform\j2se\GDGameScene3DJOGLJavaLibraryM\pom.xml clean install
```

The library builds without a game. For Scene3D, prepare the game resources, run GDGenerator with `-Dgd.scene3d.java=true` and `-language=Java` and rebuild the library before packaging the application. A JOGL platform reactor that includes this module rebuilds it as part of the reactor.

GDGenerator places `GDScene3DProject.java` in `src/main/java/org/allbinary/game/scene3d` and assets in `src/main/resources/gdscene3d`. These generated files are ignored by Git. The JAR contains the current project and its assets. Keep the matching JAR on the runtime classpath when distributing a game.
