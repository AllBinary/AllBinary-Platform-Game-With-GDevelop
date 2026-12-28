package org.allbinary.game.physics.box2d;

import org.allbinary.game.canvas.GDInstructionState;
import org.allbinary.game.canvas.GDPhysicsWorld;

/**
 * Access the existing Physics2 integration for a single scene. The scene owns
 * the world, bodies, joints, contacts and simulation clock. The caller begins
 * a frame, binds layers through the returned world and steps once per frame.
 */
public final class GDPartialFromBox2D {
    private final GDInstructionState state;

    public GDPartialFromBox2D(final GDInstructionState state) {
        if (state == null) { throw new IllegalArgumentException("A scene instruction state is required"); }
        this.state = state;
    }

    public GDPhysicsWorld getWorld() {
        return this.state.physics();
    }

    public GDPhysicsWorld begin(final double pixelsPerMeter, final double gravityX, final double gravityY) {
        final GDPhysicsWorld world = this.getWorld();
        world.begin(pixelsPerMeter, gravityX, gravityY);
        return world;
    }

    /** Register an anchor after world.bind has registered the object in the first frame. */
    public void anchor(final String object, final String point, final double x, final double y) {
        this.getWorld().anchor(object, point, x, y);
    }

    public void step(final long elapsedMillis) throws Exception {
        this.getWorld().step(this.state, elapsedMillis);
    }
}
