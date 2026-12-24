package org.allbinary.game.scene3d;

/** Optional entry point shared by the desktop JOGL launchers. */
public final class GDScene3DLauncher {
    private GDScene3DLauncher() {
    }

    public static boolean openIfEnabled() {
        if (!Boolean.getBoolean("gd.scene3d.java")) {
            return false;
        }
        try {
            final Class<? extends GDJoglScene> project = Class.forName("org.allbinary.game.scene3d.GDScene3DProject")
                    .asSubclass(GDJoglScene.class);
            project.getDeclaredConstructor().newInstance().open();
            return true;
        } catch (final ReflectiveOperationException failure) {
            throw new IllegalStateException("Generate the Scene3D game and rebuild GDGameScene3DJOGLJavaLibrary before launching", failure);
        }
    }
}
