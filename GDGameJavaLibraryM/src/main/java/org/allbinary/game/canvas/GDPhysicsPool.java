package org.allbinary.game.canvas;

import java.util.ArrayList;
import org.jbox2d.collision.AABB;
import org.jbox2d.collision.Collision;
import org.jbox2d.collision.Distance;
import org.jbox2d.collision.TimeOfImpact;
import org.jbox2d.common.Mat22;
import org.jbox2d.common.Mat33;
import org.jbox2d.common.Rot;
import org.jbox2d.common.Vec2;
import org.jbox2d.common.Vec3;
import org.jbox2d.dynamics.World;
import org.jbox2d.dynamics.contacts.Contact;
import org.jbox2d.pooling.IDynamicStack;
import org.jbox2d.pooling.IWorldPool;
import org.jbox2d.pooling.normal.DefaultWorldPool;

/** Keep solver scratch objects scoped to one Box2D step. */
final class GDPhysicsPool implements IWorldPool {
    private final DefaultWorldPool pool = new DefaultWorldPool(World.WORLD_POOL_SIZE, World.WORLD_POOL_CONTAINER_SIZE);
    // Many coincident constraints can exhaust the fixed stack within a single step.
    private final ArrayList<Rot> rotationStack = new ArrayList<>();
    private final ArrayList<Vec2> vectorStack = new ArrayList<>();
    private int rotations;
    private int vectors;

    void step(final World world, final float seconds, final int velocityIterations, final int positionIterations) {
        final int startRotations = this.rotations;
        final int startVectors = this.vectors;
        world.step(seconds,velocityIterations,positionIterations);
        // JBox2D 2.2.1.1 RopeJoint.initVelocityConstraints returns early when
        // the anchors coincide. Only release outstanding borrows after the solver
        // has finished, preserving any objects borrowed before the step.
        if (this.rotations > startRotations) { this.pushRot(this.rotations - startRotations); }
        if (this.vectors > startVectors) { this.pushVec2(this.vectors - startVectors); }
    }

    @Override
    public Rot popRot() {
        if (this.rotations == this.rotationStack.size()) {
            this.rotationStack.add(new Rot());
        }
        return this.rotationStack.get(this.rotations++);
    }

    @Override
    public void pushRot(final int count) {
        if (count < 0 || count > this.rotations) { throw new IllegalArgumentException("Rotation pool underflow"); }
        this.rotations -= count;
    }

    @Override
    public Vec2 popVec2() {
        if (this.vectors == this.vectorStack.size()) {
            this.vectorStack.add(new Vec2());
        }
        return this.vectorStack.get(this.vectors++);
    }

    @Override
    public Vec2[] popVec2(final int count) {
        final Vec2[] values = new Vec2[count];
        for (int index = 0; index < count; index++) { values[index] = this.popVec2(); }
        return values;
    }

    @Override
    public void pushVec2(final int count) {
        if (count < 0 || count > this.vectors) { throw new IllegalArgumentException("Vector pool underflow"); }
        this.vectors -= count;
    }

    @Override
    public IDynamicStack<Contact> getPolyContactStack() { return this.pool.getPolyContactStack(); }
    @Override
    public IDynamicStack<Contact> getCircleContactStack() { return this.pool.getCircleContactStack(); }
    @Override
    public IDynamicStack<Contact> getPolyCircleContactStack() { return this.pool.getPolyCircleContactStack(); }
    @Override
    public IDynamicStack<Contact> getEdgeCircleContactStack() { return this.pool.getEdgeCircleContactStack(); }
    @Override
    public IDynamicStack<Contact> getEdgePolyContactStack() { return this.pool.getEdgePolyContactStack(); }
    @Override
    public IDynamicStack<Contact> getChainCircleContactStack() { return this.pool.getChainCircleContactStack(); }
    @Override
    public IDynamicStack<Contact> getChainPolyContactStack() { return this.pool.getChainPolyContactStack(); }
    @Override
    public Vec3 popVec3() { return this.pool.popVec3(); }
    @Override
    public Vec3[] popVec3(final int count) { return this.pool.popVec3(count); }
    @Override
    public void pushVec3(final int count) { this.pool.pushVec3(count); }
    @Override
    public Mat22 popMat22() { return this.pool.popMat22(); }
    @Override
    public Mat22[] popMat22(final int count) { return this.pool.popMat22(count); }
    @Override
    public void pushMat22(final int count) { this.pool.pushMat22(count); }
    @Override
    public Mat33 popMat33() { return this.pool.popMat33(); }
    @Override
    public void pushMat33(final int count) { this.pool.pushMat33(count); }
    @Override
    public AABB popAABB() { return this.pool.popAABB(); }
    @Override
    public AABB[] popAABB(final int count) { return this.pool.popAABB(count); }
    @Override
    public void pushAABB(final int count) { this.pool.pushAABB(count); }
    @Override
    public Collision getCollision() { return this.pool.getCollision(); }
    @Override
    public TimeOfImpact getTimeOfImpact() { return this.pool.getTimeOfImpact(); }
    @Override
    public Distance getDistance() { return this.pool.getDistance(); }
    @Override
    public float[] getFloatArray(final int count) { return this.pool.getFloatArray(count); }
    @Override
    public int[] getIntArray(final int count) { return this.pool.getIntArray(count); }
    @Override
    public Vec2[] getVec2Array(final int count) { return this.pool.getVec2Array(count); }
}
