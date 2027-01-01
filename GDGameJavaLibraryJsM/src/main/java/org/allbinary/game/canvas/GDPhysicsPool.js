/* Generated Code Do Not Modify */
import { Object } from '../../../../java/lang/Object.js';
import { IllegalArgumentException } from '../../../../java/lang/IllegalArgumentException.js';
import { ArrayList } from '../../../../java/util/ArrayList.js';
//not GWT import const Mat33
import { Rot } from '../../../../org/jbox2d/common/Rot.js';
//not GWT import const Rot
import { Vec2 } from '../../../../org/jbox2d/common/Vec2.js';
//not GWT import const Vec3
import { World } from '../../../../org/jbox2d/dynamics/World.js';
//not GWT import const IWorldPool
import { DefaultWorldPool } from '../../../../org/jbox2d/pooling/normal/DefaultWorldPool.js';
//not GWT import const DefaultWorldPool
//Current folder imports from return types, extended types, and scope (deduplicated)
// Keep solver scratch objects scoped to one Box2D step. 
export class GDPhysicsPool extends Object {
    constructor() {
        super(...arguments);
        this.pool = new DefaultWorldPool(World.WORLD_POOL_SIZE, World.WORLD_POOL_CONTAINER_SIZE);
        this.rotationStack = new ArrayList();
        this.vectorStack = new ArrayList();
        this.rotations = 0;
        this.vectors = 0;
    }
    step(world, seconds, velocityIterations, positionIterations) {
        let startRotations = this.rotations;
        ;
        let startVectors = this.vectors;
        ;
        world.step(seconds, velocityIterations, positionIterations);
        if (this.rotations > startRotations) {
            this.pushRot((this.rotations - startRotations | 0));
        }
        if (this.vectors > startVectors) {
            this.pushVec2((this.vectors - startVectors | 0));
        }
    }
    popRot() {
        if (this.rotations == this.rotationStack.length) {
            this.rotationStack.add(new Rot());
        }
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.rotationStack.get(((this.rotations = this.rotations + 1 | 0) - 1 | 0));
        ;
    }
    pushRot(count) {
        if (count < 0 || count > this.rotations) {
            throw new IllegalArgumentException("Rotation pool underflow");
        }
        this.rotations = this.rotations - count | 0;
    }
    popVec2() {
        if (this.vectors == this.vectorStack.length) {
            this.vectorStack.add(new Vec2());
        }
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.vectorStack.get(((this.vectors = this.vectors + 1 | 0) - 1 | 0));
        ;
    }
    popVec2Array(count) {
        let values = new Array(count).fill(null);
        ;
        for (let index = 0; index < count; index++) {
            values[index] = this.popVec2();
        }
        //if statement needs to be on the same line and ternary does not work the same way.
        return values;
    }
    pushVec2(count) {
        if (count < 0 || count > this.vectors) {
            throw new IllegalArgumentException("Vector pool underflow");
        }
        this.vectors = this.vectors - count | 0;
    }
    getPolyContactStack() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.pool.getPolyContactStack();
        ;
    }
    getCircleContactStack() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.pool.getCircleContactStack();
        ;
    }
    getPolyCircleContactStack() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.pool.getPolyCircleContactStack();
        ;
    }
    getEdgeCircleContactStack() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.pool.getEdgeCircleContactStack();
        ;
    }
    getEdgePolyContactStack() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.pool.getEdgePolyContactStack();
        ;
    }
    getChainCircleContactStack() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.pool.getChainCircleContactStack();
        ;
    }
    getChainPolyContactStack() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.pool.getChainPolyContactStack();
        ;
    }
    popVec3() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.pool.popVec3();
        ;
    }
    popVec3Array(count) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.pool.popVec3Array(count);
        ;
    }
    pushVec3(count) {
        this.pool.pushVec3(count);
    }
    popMat22() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.pool.popMat22();
        ;
    }
    popMat22Array(count) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.pool.popMat22Array(count);
        ;
    }
    pushMat22(count) {
        this.pool.pushMat22(count);
    }
    popMat33() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.pool.popMat33();
        ;
    }
    pushMat33(count) {
        this.pool.pushMat33(count);
    }
    popAABB() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.pool.popAABB();
        ;
    }
    popAABBArray(count) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.pool.popAABBArray(count);
        ;
    }
    pushAABB(count) {
        this.pool.pushAABB(count);
    }
    getCollision() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.pool.getCollision();
        ;
    }
    getTimeOfImpact() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.pool.getTimeOfImpact();
        ;
    }
    getDistance() {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.pool.getDistance();
        ;
    }
    getFloatArray(count) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.pool.getFloatArray(count);
        ;
    }
    getIntArray(count) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.pool.getIntArray(count);
        ;
    }
    getVec2Array(count) {
        //if statement needs to be on the same line and ternary does not work the same way.
        return this.pool.getVec2Array(count);
        ;
    }
}
