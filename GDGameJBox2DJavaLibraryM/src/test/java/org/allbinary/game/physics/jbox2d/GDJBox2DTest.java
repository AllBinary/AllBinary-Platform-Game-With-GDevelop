package org.allbinary.game.physics.jbox2d;

import org.jbox2d.common.Vec2;
import org.jbox2d.dynamics.Body;
import org.jbox2d.dynamics.BodyDef;
import org.jbox2d.dynamics.BodyType;
import org.jbox2d.dynamics.World;
import org.junit.Assert;
import org.junit.Test;

public final class GDJBox2DTest {
    private static final float EPSILON = 0.0001f;

    @Test
    public void oddSizedSpriteUsesTheGeometricCenter() {
        final GDJBox2D adapter = new GDJBox2D(50);
        final Vec2 center = adapter.bodyCenter(-20, 10, 21, 31);
        Assert.assertEquals(-0.19f, center.x, GDJBox2DTest.EPSILON);
        Assert.assertEquals(0.51f, center.y, GDJBox2DTest.EPSILON);
        final Vec2 origin = adapter.spriteOrigin(center, 21, 31);
        Assert.assertEquals(-20, origin.x, GDJBox2DTest.EPSILON);
        Assert.assertEquals(10, origin.y, GDJBox2DTest.EPSILON);
    }

    @Test
    public void realBodyPreservesAngleAndMovesDownUnderGravity() {
        final GDJBox2D adapter = new GDJBox2D();
        final World world = adapter.createWorld(0, 10);
        final BodyDef definition = new BodyDef();
        definition.type = BodyType.DYNAMIC;
        final Body body = world.createBody(definition);
        adapter.setSpritePose(body, 10, 15, 20, 30, -90);
        Assert.assertEquals(-90, adapter.getAngleDegrees(body), GDJBox2DTest.EPSILON);
        adapter.setVelocityPixelsPerSecond(body, 200, 0);
        world.step(0.1f, 8, 4);
        final Vec2 origin = adapter.getSpriteOrigin(body, 20, 30);
        Assert.assertEquals(30, origin.x, GDJBox2DTest.EPSILON);
        Assert.assertEquals(25, origin.y, GDJBox2DTest.EPSILON);
        final Vec2 velocity = adapter.getVelocityPixelsPerSecond(body);
        Assert.assertEquals(200, velocity.x, GDJBox2DTest.EPSILON);
        Assert.assertEquals(100, velocity.y, GDJBox2DTest.EPSILON);
        Assert.assertEquals(1, body.getLinearVelocity().y, GDJBox2DTest.EPSILON);
    }

    @Test(expected = IllegalArgumentException.class)
    public void zeroScaleIsRejected() {
        new GDJBox2D(0);
    }
}
