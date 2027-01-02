
/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import org.jbox2d.collision.AABB
import java.util.ArrayList
import org.jbox2d.collision.Collision
import org.jbox2d.dynamics.contacts.Contact
import org.jbox2d.pooling.normal.DefaultWorldPool
import org.jbox2d.collision.Distance
import org.jbox2d.pooling.IDynamicStack
import org.jbox2d.pooling.IWorldPool
import org.jbox2d.common.Mat22
import org.jbox2d.common.Mat33
import org.jbox2d.common.Rot
import org.jbox2d.collision.TimeOfImpact
import org.jbox2d.common.Vec2
import org.jbox2d.common.Vec3
import org.jbox2d.dynamics.World

open class GDPhysicsPool : java.lang.Object, IWorldPool {
    constructor() : super()

    private val pool: DefaultWorldPool = DefaultWorldPool(World.WORLD_POOL_SIZE, World.WORLD_POOL_CONTAINER_SIZE)

    private val rotationStack: ArrayList<Rot?> = ArrayList<Rot?>()

    private val vectorStack: ArrayList<Vec2?> = ArrayList<Vec2?>()

    private var rotations: Int = 0

    private var vectors: Int = 0

    open fun step(world: World?, seconds: Float, velocityIterations: Int, positionIterations: Int) {
        val startRotations: Int = this.rotations
        val startVectors: Int = this.vectors
        world!!.step(seconds, velocityIterations, positionIterations)
        if (this.rotations > startRotations) {
            this.pushRot(this.rotations - startRotations)
        }
        if (this.vectors > startVectors) {
            this.pushVec2(this.vectors - startVectors)
        }
    }

    public override fun popRot(): Rot? {
        if (this.rotations == this.rotationStack.size) {
            this.rotationStack.add(Rot())
        }
        return this.rotationStack.get(this.rotations++)
    }

    public override fun pushRot(count: Int) {
        if (count < 0 || count > this.rotations) {
            throw IllegalArgumentException("Rotation pool underflow")
        }
        this.rotations -= count
    }

    public override fun popVec2(): Vec2? {
        if (this.vectors == this.vectorStack.size) {
            this.vectorStack.add(Vec2())
        }
        return this.vectorStack.get(this.vectors++)
    }

    public override fun popVec2Array(count: Int): Array<Vec2?>? {
        val values: Array<Vec2?> = arrayOfNulls<Vec2>(count)
        var index: Int = 0
        while (index < count) {
            values[index] = this.popVec2()
            index++
        }
        return values
    }

    public override fun pushVec2(count: Int) {
        if (count < 0 || count > this.vectors) {
            throw IllegalArgumentException("Vector pool underflow")
        }
        this.vectors -= count
    }

    public override fun getPolyContactStack(): IDynamicStack<Contact?>? {
        return this.pool.getPolyContactStack()
    }

    public override fun getCircleContactStack(): IDynamicStack<Contact?>? {
        return this.pool.getCircleContactStack()
    }

    public override fun getPolyCircleContactStack(): IDynamicStack<Contact?>? {
        return this.pool.getPolyCircleContactStack()
    }

    public override fun getEdgeCircleContactStack(): IDynamicStack<Contact?>? {
        return this.pool.getEdgeCircleContactStack()
    }

    public override fun getEdgePolyContactStack(): IDynamicStack<Contact?>? {
        return this.pool.getEdgePolyContactStack()
    }

    public override fun getChainCircleContactStack(): IDynamicStack<Contact?>? {
        return this.pool.getChainCircleContactStack()
    }

    public override fun getChainPolyContactStack(): IDynamicStack<Contact?>? {
        return this.pool.getChainPolyContactStack()
    }

    public override fun popVec3(): Vec3? {
        return this.pool.popVec3()
    }

    public override fun popVec3Array(count: Int): Array<Vec3?>? {
        return this.pool.popVec3Array(count)
    }

    public override fun pushVec3(count: Int) {
        this.pool.pushVec3(count)
    }

    public override fun popMat22(): Mat22? {
        return this.pool.popMat22()
    }

    public override fun popMat22Array(count: Int): Array<Mat22?>? {
        return this.pool.popMat22Array(count)
    }

    public override fun pushMat22(count: Int) {
        this.pool.pushMat22(count)
    }

    public override fun popMat33(): Mat33? {
        return this.pool.popMat33()
    }

    public override fun pushMat33(count: Int) {
        this.pool.pushMat33(count)
    }

    public override fun popAABB(): AABB? {
        return this.pool.popAABB()
    }

    public override fun popAABBArray(count: Int): Array<AABB?>? {
        return this.pool.popAABBArray(count)
    }

    public override fun pushAABB(count: Int) {
        this.pool.pushAABB(count)
    }

    public override fun getCollision(): Collision? {
        return this.pool.getCollision()
    }

    public override fun getTimeOfImpact(): TimeOfImpact? {
        return this.pool.getTimeOfImpact()
    }

    public override fun getDistance(): Distance? {
        return this.pool.getDistance()
    }

    public override fun getFloatArray(count: Int): FloatArray? {
        return this.pool.getFloatArray(count)
    }

    public override fun getIntArray(count: Int): IntArray? {
        return this.pool.getIntArray(count)
    }

    public override fun getVec2Array(count: Int): Array<Vec2?>? {
        return this.pool.getVec2Array(count)
    }

}


