package org.allbinary.game.canvas;

import junit.framework.TestCase;
import org.jbox2d.common.Rot;
import org.jbox2d.common.Vec2;
import org.jbox2d.dynamics.BodyDef;
import org.jbox2d.dynamics.BodyType;
import org.jbox2d.dynamics.World;
import org.jbox2d.dynamics.joints.RopeJointDef;

public final class GDPhysicsPoolTest extends TestCase {
    public void testCoincidentAnchorsAcrossSteps() {
        final GDPhysicsPool pool = new GDPhysicsPool();
        final World world = World.withPool(new Vec2(),pool);
        final BodyDef body = new BodyDef();
        final RopeJointDef rope = new RopeJointDef();
        rope.bodyA = world.createBody(body);
        body.type = BodyType.DYNAMIC;
        body.allowSleep = false;
        rope.bodyB = world.createBody(body);
        rope.localAnchorA.setZero();
        rope.localAnchorB.setZero();
        rope.maxLength = 1.0f;
        for (int index = 0; index < 128; index++) {
            world.createJoint(rope);
        }
        final Rot reserved = pool.popRot();
        final Vec2 vector = pool.popVec2();
        for (int index = 0; index < 600; index++) {
            pool.step(world,1.0f/60,8,4);
        }
        pool.pushVec2(1);
        pool.pushRot(1);
        assertSame(reserved,pool.popRot());
        assertSame(vector,pool.popVec2());
        pool.pushVec2(1);
        pool.pushRot(1);
        rope.bodyB.setLinearVelocity(Vec2.of(4,0));
        for (int index = 0; index < 120; index++) {
            pool.step(world,1.0f/60,8,4);
        }
        assertEquals(1.0f,rope.bodyB.getPosition().x,0.01f);
    }
}
