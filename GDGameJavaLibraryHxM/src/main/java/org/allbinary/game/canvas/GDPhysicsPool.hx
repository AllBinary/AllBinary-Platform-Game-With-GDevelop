// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import jre.util.ArrayList;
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

// Keep solver scratch objects scoped to one Box2D step. 
class GDPhysicsPool implements IWorldPool {
    private final pool : DefaultWorldPool = new DefaultWorldPool(World.WORLD_POOL_SIZE, World.WORLD_POOL_CONTAINER_SIZE);
    private final rotationStack : ArrayList<Rot> = new ArrayList<Rot>();
    private final vectorStack : ArrayList<Vec2> = new ArrayList<Vec2>();
    private var rotations : Int = 0;
    private var vectors : Int = 0;
    public function step(world : World, seconds : Float, velocityIterations : Int, positionIterations : Int) : Void {
        final startRotations : Int = this.rotations;
        final startVectors : Int = this.vectors;
        world.step(seconds, velocityIterations, positionIterations);
        if (this.rotations > startRotations) {
            this.pushRot(this.rotations - startRotations);
        }
        if (this.vectors > startVectors) {
            this.pushVec2(this.vectors - startVectors);
        }
    }

    public function popRot() : Rot {
        if (this.rotations == this.rotationStack.size()) {
            this.rotationStack.add(new Rot());
        }
        return this.rotationStack.get(this.rotations++);
    }

    public function pushRot(count : Int) : Void {
        if (count < 0 || count > this.rotations) {
            throw new IllegalArgumentException("Rotation pool underflow");
        }
        this.rotations -= count;
    }

    public function popVec2() : Vec2 {
        if (this.vectors == this.vectorStack.size()) {
            this.vectorStack.add(new Vec2());
        }
        return this.vectorStack.get(this.vectors++);
    }

    public function popVec2Array(count : Int) : haxe.ds.Vector<Vec2> {
        final values : haxe.ds.Vector<Vec2> = haxe.ds.Vector.fromArrayCopy([for (index in 0...count) null]);
        for (index in 0...count) {
            values[index] = this.popVec2();
        }
        return values;
    }

    public function pushVec2(count : Int) : Void {
        if (count < 0 || count > this.vectors) {
            throw new IllegalArgumentException("Vector pool underflow");
        }
        this.vectors -= count;
    }

    public function getPolyContactStack() : IDynamicStack<Contact> {
        return this.pool.getPolyContactStack();
    }

    public function getCircleContactStack() : IDynamicStack<Contact> {
        return this.pool.getCircleContactStack();
    }

    public function getPolyCircleContactStack() : IDynamicStack<Contact> {
        return this.pool.getPolyCircleContactStack();
    }

    public function getEdgeCircleContactStack() : IDynamicStack<Contact> {
        return this.pool.getEdgeCircleContactStack();
    }

    public function getEdgePolyContactStack() : IDynamicStack<Contact> {
        return this.pool.getEdgePolyContactStack();
    }

    public function getChainCircleContactStack() : IDynamicStack<Contact> {
        return this.pool.getChainCircleContactStack();
    }

    public function getChainPolyContactStack() : IDynamicStack<Contact> {
        return this.pool.getChainPolyContactStack();
    }

    public function popVec3() : Vec3 {
        return this.pool.popVec3();
    }

    public function popVec3Array(count : Int) : haxe.ds.Vector<Vec3> {
        return this.pool.popVec3Array(count);
    }

    public function pushVec3(count : Int) : Void {
        this.pool.pushVec3(count);
    }

    public function popMat22() : Mat22 {
        return this.pool.popMat22();
    }

    public function popMat22Array(count : Int) : haxe.ds.Vector<Mat22> {
        return this.pool.popMat22Array(count);
    }

    public function pushMat22(count : Int) : Void {
        this.pool.pushMat22(count);
    }

    public function popMat33() : Mat33 {
        return this.pool.popMat33();
    }

    public function pushMat33(count : Int) : Void {
        this.pool.pushMat33(count);
    }

    public function popAABB() : AABB {
        return this.pool.popAABB();
    }

    public function popAABBArray(count : Int) : haxe.ds.Vector<AABB> {
        return this.pool.popAABBArray(count);
    }

    public function pushAABB(count : Int) : Void {
        this.pool.pushAABB(count);
    }

    public function getCollision() : Collision {
        return this.pool.getCollision();
    }

    public function getTimeOfImpact() : TimeOfImpact {
        return this.pool.getTimeOfImpact();
    }

    public function getDistance() : Distance {
        return this.pool.getDistance();
    }

    public function getFloatArray(count : Int) : haxe.ds.Vector<Float> {
        return this.pool.getFloatArray(count);
    }

    public function getIntArray(count : Int) : haxe.ds.Vector<Int> {
        return this.pool.getIntArray(count);
    }

    public function getVec2Array(count : Int) : haxe.ds.Vector<Vec2> {
        return this.pool.getVec2Array(count);
    }

    public function new() {
    }
}

