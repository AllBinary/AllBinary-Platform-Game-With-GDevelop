package org.allbinary.game.physics.jbox2d;

import org.jbox2d.common.Vec2;
import org.jbox2d.dynamics.Body;
import org.jbox2d.dynamics.World;

/**
 * Coordinate boundary between GD scene pixels and JBox2D meters.
 * The scene and world both use positive Y down, so angles retain their sign.
 * Sprite positions describe the top-left corner of the unrotated rectangle.
 */
public final class GDJBox2D {
    public static final float DEFAULT_PIXELS_PER_METER = 100f;
    private final float pixelsPerMeter;

    public GDJBox2D() {
        this(GDJBox2D.DEFAULT_PIXELS_PER_METER);
    }

    public GDJBox2D(final float pixelsPerMeter) {
        if (!(pixelsPerMeter > 0) || Float.isInfinite(pixelsPerMeter)) {
            throw new IllegalArgumentException("Expected a positive finite number of pixels per meter");
        }
        this.pixelsPerMeter = pixelsPerMeter;
    }

    public float getPixelsPerMeter() { return this.pixelsPerMeter; }
    public float toMeters(final double pixels) { return (float) (pixels / this.pixelsPerMeter); }
    public float toPixels(final float meters) { return meters * this.pixelsPerMeter; }
    public Vec2 toWorld(final double x, final double y) {
        return Vec2.of(this.toMeters(x), this.toMeters(y));
    }

    public Vec2 toScene(final Vec2 point) {
        return Vec2.of(this.toPixels(point.x), this.toPixels(point.y));
    }

    public Vec2 bodyCenter(final double x, final double y, final double width, final double height) {
        return this.toWorld(x + width * 0.5, y + height * 0.5);
    }

    public Vec2 spriteOrigin(final Vec2 center, final float width, final float height) {
        return Vec2.of(this.toPixels(center.x) - width * 0.5f, this.toPixels(center.y) - height * 0.5f);
    }

    /** Gravity components in GD Physics2 world settings are already meters per second squared. */
    public World createWorld(final float gravityX, final float gravityY) {
        return World.create(Vec2.of(gravityX, gravityY));
    }

    public void setSpritePose(final Body body, final double x, final double y, final double width,
            final double height, final double degrees) {
        body.setTransform(this.bodyCenter(x, y, width, height), (float) Math.toRadians(degrees));
    }

    public Vec2 getSpriteOrigin(final Body body, final float width, final float height) {
        return this.spriteOrigin(body.getPosition(), width, height);
    }

    public float getAngleDegrees(final Body body) {
        return (float) Math.toDegrees(body.getAngle()) % 360f;
    }

    public void setVelocityPixelsPerSecond(final Body body, final double x, final double y) {
        body.setLinearVelocity(this.toWorld(x, y));
    }

    public Vec2 getVelocityPixelsPerSecond(final Body body) {
        return this.toScene(body.getLinearVelocity());
    }
}
