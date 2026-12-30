package org.allbinary.game.scene3d;

import java.util.ArrayList;

/** Renderer-owned mesh data used by the shared collision solvers. */
interface GDSceneMeshQuery<Actor extends GDSceneBody> {
    ArrayList<double[]> meshBounds(final Actor actor);
    ArrayList<double[]> meshTriangles(final Actor actor);
}
