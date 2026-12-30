package org.allbinary.game.scene3d;




/** Callbacks used by the flat grid path solver. */
final class GDFlatTerrainCallbacks implements GDSceneHeightQuery, GDSceneTerrainAvailable, Runnable {
    private final GDPartialRecastNavigation navigation;

    GDFlatTerrainCallbacks(final GDPartialRecastNavigation navigation) {
        this.navigation = navigation;
    }


    public double applyAsDouble(final double x, final double y) {
        return this.navigation.elevation(x, y);
    }


    public boolean getAsBoolean() {
        return true;
    }


    public void run() {
        // The caller reads the resulting waypoints directly.
    }
}
