package org.allbinary.game.scene3d;

import java.util.ArrayList;
import org.allbinary.game.scene3d.GDJoglScene.Piece;

/** JOGL service entry point for the portable GD Jolt solver. */
public final class GDJoltSceneBodies extends GDSceneRigidBodies {
    private final GDJoltBodies<Piece> solver = new GDJoltBodies<Piece>();

    @Override
    public String library() { return "Jolt"; }

    public int getBodyCount() { return this.solver.getBodyCount(); }

    @Override
    void update(final ArrayList<Piece> pieces, final GDSceneSphereMotion<Piece> spheres,
            final double seconds, final boolean projectiles) {
        this.solver.update(pieces, spheres, seconds, projectiles);
    }
}
