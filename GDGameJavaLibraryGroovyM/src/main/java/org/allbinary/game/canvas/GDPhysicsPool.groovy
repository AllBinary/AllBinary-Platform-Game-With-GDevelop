/* Generated Code Do Not Modify */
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
@groovy.transform.CompileStatic
final class GDPhysicsPool implements IWorldPool {
    private final DefaultWorldPool pool = new DefaultWorldPool(World.WORLD_POOL_SIZE, World.WORLD_POOL_CONTAINER_SIZE);

    // Many coincident constraints can exhaust the fixed stack within a single step.
    private final ArrayList<Rot> rotationStack = new ArrayList<Rot>();

    private final ArrayList<Vec2> vectorStack = new ArrayList<Vec2>();

    private int rotations;

    private int vectors;

    @groovy.transform.PackageScope void step(final World world, final float seconds, final int velocityIterations, final int positionIterations) {
        final int startRotations = this.rotations;
        final int startVectors = this.vectors;
        world.step(seconds, velocityIterations, positionIterations);
        // has finished, preserving any objects borrowed before the step.
        if (this.rotations > startRotations) {
            this.pushRot(this.rotations - startRotations);
        }
        if (this.vectors > startVectors) {
            this.pushVec2(this.vectors - startVectors);
        }
    }

    public Rot popRot() {
        if (this.rotations == this.rotationStack.size()) {
            this.rotationStack.add(new Rot());
        }
        return this.rotationStack.get(this.rotations++);
    }

    public void pushRot(final int count) {
        if (count < 0 || count > this.rotations) {
            throw new IllegalArgumentException('Rotation pool underflow');
        }
        this.@rotations -= count;
    }

    public Vec2 popVec2() {
        if (this.vectors == this.vectorStack.size()) {
            this.vectorStack.add(new Vec2());
        }
        return this.vectorStack.get(this.vectors++);
    }

    public Vec2[] popVec2Array(final int count) {
        final Vec2[] values = new Vec2[count];
        for (int index = 0; index < count; index++) {
            values[index] = this.popVec2();
        }
        return values;
    }

    public void pushVec2(final int count) {
        if (count < 0 || count > this.vectors) {
            throw new IllegalArgumentException('Vector pool underflow');
        }
        this.@vectors -= count;
    }

    public IDynamicStack<Contact> getPolyContactStack() {
        return this.pool.getPolyContactStack();
    }

    public IDynamicStack<Contact> getCircleContactStack() {
        return this.pool.getCircleContactStack();
    }

    public IDynamicStack<Contact> getPolyCircleContactStack() {
        return this.pool.getPolyCircleContactStack();
    }

    public IDynamicStack<Contact> getEdgeCircleContactStack() {
        return this.pool.getEdgeCircleContactStack();
    }

    public IDynamicStack<Contact> getEdgePolyContactStack() {
        return this.pool.getEdgePolyContactStack();
    }

    public IDynamicStack<Contact> getChainCircleContactStack() {
        return this.pool.getChainCircleContactStack();
    }

    public IDynamicStack<Contact> getChainPolyContactStack() {
        return this.pool.getChainPolyContactStack();
    }

    public Vec3 popVec3() {
        return this.pool.popVec3();
    }

    public Vec3[] popVec3Array(final int count) {
        return this.pool.popVec3Array(count);
    }

    public void pushVec3(final int count) {
        this.pool.pushVec3(count);
    }

    public Mat22 popMat22() {
        return this.pool.popMat22();
    }

    public Mat22[] popMat22Array(final int count) {
        return this.pool.popMat22Array(count);
    }

    public void pushMat22(final int count) {
        this.pool.pushMat22(count);
    }

    public Mat33 popMat33() {
        return this.pool.popMat33();
    }

    public void pushMat33(final int count) {
        this.pool.pushMat33(count);
    }

    public AABB popAABB() {
        return this.pool.popAABB();
    }

    public AABB[] popAABBArray(final int count) {
        return this.pool.popAABBArray(count);
    }

    public void pushAABB(final int count) {
        this.pool.pushAABB(count);
    }

    public Collision getCollision() {
        return this.pool.getCollision();
    }

    public TimeOfImpact getTimeOfImpact() {
        return this.pool.getTimeOfImpact();
    }

    public Distance getDistance() {
        return this.pool.getDistance();
    }

    public float[] getFloatArray(final int count) {
        return this.pool.getFloatArray(count);
    }

    public int[] getIntArray(final int count) {
        return this.pool.getIntArray(count);
    }

    public Vec2[] getVec2Array(final int count) {
        return this.pool.getVec2Array(count);
    }

}


