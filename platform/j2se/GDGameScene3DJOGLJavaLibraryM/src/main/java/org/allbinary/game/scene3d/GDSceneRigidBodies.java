package org.allbinary.game.scene3d;

import java.util.ArrayList;
import org.allbinary.game.scene3d.GDJoglScene.Piece;

/** One motion provider per JOGL scene. The default preserves existing games. */
public class GDSceneRigidBodies {
    public String library() { return "PartialFromJolt"; }

    void update(final ArrayList<Piece> pieces, final GDSceneSphereMotion<Piece> spheres,
                final double seconds, final boolean projectiles) {
        spheres.update(seconds);
    }
}
