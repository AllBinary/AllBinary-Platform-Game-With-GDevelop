/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import _root_.java.util.ArrayList
import _root_.org.jbox2d.collision.AABB
import _root_.org.jbox2d.collision.Collision
import _root_.org.jbox2d.collision.Distance
import _root_.org.jbox2d.collision.TimeOfImpact
import _root_.org.jbox2d.common.Mat22
import _root_.org.jbox2d.common.Mat33
import _root_.org.jbox2d.common.Rot
import _root_.org.jbox2d.common.Vec2
import _root_.org.jbox2d.common.Vec3
import _root_.org.jbox2d.dynamics.World
import _root_.org.jbox2d.dynamics.contacts.Contact
import _root_.org.jbox2d.pooling.IDynamicStack
import _root_.org.jbox2d.pooling.IWorldPool
import _root_.org.jbox2d.pooling.normal.DefaultWorldPool

/** Keep solver scratch objects scoped to one Box2D step. */
final class GDPhysicsPool extends IWorldPool {

    private val pool : DefaultWorldPool = new DefaultWorldPool(World.WORLD_POOL_SIZE, World.WORLD_POOL_CONTAINER_SIZE)

    // Many coincident constraints can exhaust the fixed stack within a single step.
    private val rotationStack : ArrayList[Rot] = new ArrayList[Rot]()

    private val vectorStack : ArrayList[Vec2] = new ArrayList[Vec2]()

    private var rotations : Int = scala.compiletime.uninitialized

    private var vectors : Int = scala.compiletime.uninitialized

    def step(world : World, seconds : Float, velocityIterations : Int, positionIterations : Int) : Unit = {
        val startRotations : Int = this.rotations
        val startVectors : Int = this.vectors
        world.step(seconds, velocityIterations, positionIterations)
        // has finished, preserving any objects borrowed before the step.
        if (this.rotations > startRotations) {
            this.pushRot(this.rotations - startRotations)
        }
        if (this.vectors > startVectors) {
            this.pushVec2(this.vectors - startVectors)
        }
    }

    def popRot() : Rot = {
        if (this.rotations == this.rotationStack.size()) {
            this.rotationStack.add(new Rot())
        }
        return this.rotationStack.get({ val value_N74148 = this.rotations; this.rotations += 1; value_N74148 })
    }

    def pushRot(count : Int) : Unit = {
        if ((count < 0) || (count > this.rotations)) {
            throw new IllegalArgumentException("Rotation pool underflow")
        }
        this.rotations -= count
    }

    def popVec2() : Vec2 = {
        if (this.vectors == this.vectorStack.size()) {
            this.vectorStack.add(new Vec2())
        }
        return this.vectorStack.get({ val value_N74460 = this.vectors; this.vectors += 1; value_N74460 })
    }

    def popVec2Array(count : Int) : Array[Vec2] = {
        val values : Array[Vec2] = new Array[Vec2](count)

        {
            var index : Int = 0
            while (index < count) {
                values(index) = this.popVec2()
                index += 1
            }
        }
        return values
    }

    def pushVec2(count : Int) : Unit = {
        if ((count < 0) || (count > this.vectors)) {
            throw new IllegalArgumentException("Vector pool underflow")
        }
        this.vectors -= count
    }

    def getPolyContactStack() : IDynamicStack[Contact] = {
        return this.pool.getPolyContactStack()
    }

    def getCircleContactStack() : IDynamicStack[Contact] = {
        return this.pool.getCircleContactStack()
    }

    def getPolyCircleContactStack() : IDynamicStack[Contact] = {
        return this.pool.getPolyCircleContactStack()
    }

    def getEdgeCircleContactStack() : IDynamicStack[Contact] = {
        return this.pool.getEdgeCircleContactStack()
    }

    def getEdgePolyContactStack() : IDynamicStack[Contact] = {
        return this.pool.getEdgePolyContactStack()
    }

    def getChainCircleContactStack() : IDynamicStack[Contact] = {
        return this.pool.getChainCircleContactStack()
    }

    def getChainPolyContactStack() : IDynamicStack[Contact] = {
        return this.pool.getChainPolyContactStack()
    }

    def popVec3() : Vec3 = {
        return this.pool.popVec3()
    }

    def popVec3Array(count : Int) : Array[Vec3] = {
        return this.pool.popVec3Array(count)
    }

    def pushVec3(count : Int) : Unit = {
        this.pool.pushVec3(count)
    }

    def popMat22() : Mat22 = {
        return this.pool.popMat22()
    }

    def popMat22Array(count : Int) : Array[Mat22] = {
        return this.pool.popMat22Array(count)
    }

    def pushMat22(count : Int) : Unit = {
        this.pool.pushMat22(count)
    }

    def popMat33() : Mat33 = {
        return this.pool.popMat33()
    }

    def pushMat33(count : Int) : Unit = {
        this.pool.pushMat33(count)
    }

    def popAABB() : AABB = {
        return this.pool.popAABB()
    }

    def popAABBArray(count : Int) : Array[AABB] = {
        return this.pool.popAABBArray(count)
    }

    def pushAABB(count : Int) : Unit = {
        this.pool.pushAABB(count)
    }

    def getCollision() : Collision = {
        return this.pool.getCollision()
    }

    def getTimeOfImpact() : TimeOfImpact = {
        return this.pool.getTimeOfImpact()
    }

    def getDistance() : Distance = {
        return this.pool.getDistance()
    }

    def getFloatArray(count : Int) : Array[Float] = {
        return this.pool.getFloatArray(count)
    }

    def getIntArray(count : Int) : Array[Int] = {
        return this.pool.getIntArray(count)
    }

    def getVec2Array(count : Int) : Array[Vec2] = {
        return this.pool.getVec2Array(count)
    }

}

object GDPhysicsPool {
}


