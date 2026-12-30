package org.allbinary.game.scene3d;

import java.util.Collections;

/** Optional facade over the existing scene body's mass and ballistic integration. */
public final class GDPartialFromJoltPhysics {
    private final GDSceneEventState<GDSceneBody> scene = new GDSceneEventState<GDSceneBody>();
    private final float scale;
    private float gravity = -9.81f;

    public GDPartialFromJoltPhysics(final float pixelsPerMetre) {
        if (Float.isInfinite(pixelsPerMetre) || Float.isNaN(pixelsPerMetre) || pixelsPerMetre <= 0) {
            throw new IllegalArgumentException("pixelsPerMetre");
        }
        this.scale = pixelsPerMetre;
        this.scene.hasProjectileBodies = true;
    }
    public void setGravityZ(final float value) {
        this.gravity = value;
        for (final GDSceneBody body : this.scene.pieces) { body.bodyGravity = -value*this.scale; }
    }
    public GDSceneBody addBox(final float x, final float y, final float z, final float width, final float height,
            final float depth, final float angle, final boolean dynamic, final float density) {
        final GDSceneBody body = new GDSceneBody("Box",true,angle);
        body.x = x;
        body.y = y;
        body.z = z;
        body.width = width;
        body.height = height;
        body.depth = depth;
        body.angle = angle;
        body.worldScale = this.scale;
        body.pushable = dynamic;
        body.bodyGravity = -this.gravity*this.scale;
        body.density = density;
        this.scene.pieces.add(body);
        return body;
    }
    public void setVelocity(final GDSceneBody body, final float x, final float y, final float z) {
        body.vx = x;
        body.vy = y;
        body.falling = -z;
    }
    public double getMass(final GDSceneBody body) { return GDSceneBallistics.mass(body); }
    public void remove(final GDSceneBody body) { this.scene.pieces.remove(body); }
    public void step(final float seconds) {
        if (Float.isInfinite(seconds) || Float.isNaN(seconds) || seconds < 0) { throw new IllegalArgumentException("seconds"); }
        this.scene.ballistics.update(seconds,Collections.<String>emptyList());
    }
    public void close() { this.scene.pieces.clear(); }
}
