# Generated Code Do Not Modify
# package org.allbinary.game.canvas
# java-import java.util.ArrayList
# java-import org.jbox2d.collision.AABB
# java-import org.jbox2d.collision.Collision
# java-import org.jbox2d.collision.Distance
# java-import org.jbox2d.collision.TimeOfImpact
# java-import org.jbox2d.common.Mat22
# java-import org.jbox2d.common.Mat33
# java-import org.jbox2d.common.Rot
# java-import org.jbox2d.common.Vec2
# java-import org.jbox2d.common.Vec3
# java-import org.jbox2d.dynamics.World
# java-import org.jbox2d.dynamics.contacts.Contact
# java-import org.jbox2d.pooling.IDynamicStack
# java-import org.jbox2d.pooling.IWorldPool
# java-import org.jbox2d.pooling.normal.DefaultWorldPool
# java-interfaces GDPhysicsPool IWorldPool

# Keep solver scratch objects scoped to one Box2D step. 
mutable struct GDPhysicsPool <: JObject
    pool_pGDPhysicsPool::Any
    rotationStack_pGDPhysicsPool::Any
    vectorStack_pGDPhysicsPool::Any
    rotations_pGDPhysicsPool::Int32
    vectors_pGDPhysicsPool::Int32
    GDPhysicsPool() = new(nothing, nothing, nothing, Int32(0), Int32(0))
end


function initFieldsGDPhysicsPool(this::GDPhysicsPool)
    this.pool_pGDPhysicsPool = AllBinary.newDefaultWorldPool(staticGet_WORLD_POOL_SIZE(World), staticGet_WORLD_POOL_CONTAINER_SIZE(World))
    this.rotationStack_pGDPhysicsPool = AllBinary.newArrayList()
    this.vectorStack_pGDPhysicsPool = AllBinary.newArrayList()
    
    
    nothing
end

function initGDPhysicsPool(this::GDPhysicsPool)
    initFieldsGDPhysicsPool(this)
end

function newGDPhysicsPool()
    this = GDPhysicsPool()
    initGDPhysicsPool(this)
    this
end


function step(this::GDPhysicsPool, world::jOverloadType(:World), seconds, velocityIterations, positionIterations)
        seconds = jAs(Float32, seconds)
        velocityIterations = jAs(Int32, velocityIterations)
        positionIterations = jAs(Int32, positionIterations)
        local startRotations::Int32 = this.rotations_pGDPhysicsPool
        local startVectors::Int32 = this.vectors_pGDPhysicsPool
        AllBinary.step(world, seconds, velocityIterations, positionIterations)
        if this.rotations_pGDPhysicsPool > startRotations
            AllBinary.pushRot(this, this.rotations_pGDPhysicsPool - startRotations)
        end
        if this.vectors_pGDPhysicsPool > startVectors
            AllBinary.pushVec2(this, this.vectors_pGDPhysicsPool - startVectors)
        end
        nothing
end


function popRot(this::GDPhysicsPool)
        if this.rotations_pGDPhysicsPool == AllBinary.size(this.rotationStack_pGDPhysicsPool)
            AllBinary.add(this.rotationStack_pGDPhysicsPool, AllBinary.newRot())
        end
        return AllBinary.get(this.rotationStack_pGDPhysicsPool, (let old = this.rotations_pGDPhysicsPool; this.rotations_pGDPhysicsPool += Int32(1); old end))
end


function pushRot(this::GDPhysicsPool, count)
        count = jAs(Int32, count)
        if count < (0 % Int32) || count > this.rotations_pGDPhysicsPool
            throw(jNewException("IllegalArgumentException", "Rotation pool underflow"))
        end
        this.rotations_pGDPhysicsPool -= count
        nothing
end


function popVec2(this::GDPhysicsPool)
        if this.vectors_pGDPhysicsPool == AllBinary.size(this.vectorStack_pGDPhysicsPool)
            AllBinary.add(this.vectorStack_pGDPhysicsPool, AllBinary.newVec2())
        end
        return AllBinary.get(this.vectorStack_pGDPhysicsPool, (let old = this.vectors_pGDPhysicsPool; this.vectors_pGDPhysicsPool += Int32(1); old end))
end


function popVec2Array(this::GDPhysicsPool, count)
        count = jAs(Int32, count)
        local values = jNewArray(Any, count, nothing)
        let
            local index::Int32 = (0 % Int32)
            while index < count
            values[index + 1] = AllBinary.popVec2(this)
                index += Int32(1)
            end
        end
        return values
end


function pushVec2(this::GDPhysicsPool, count)
        count = jAs(Int32, count)
        if count < (0 % Int32) || count > this.vectors_pGDPhysicsPool
            throw(jNewException("IllegalArgumentException", "Vector pool underflow"))
        end
        this.vectors_pGDPhysicsPool -= count
        nothing
end


function getPolyContactStack(this::GDPhysicsPool)
        return AllBinary.getPolyContactStack(this.pool_pGDPhysicsPool)
end


function getCircleContactStack(this::GDPhysicsPool)
        return AllBinary.getCircleContactStack(this.pool_pGDPhysicsPool)
end


function getPolyCircleContactStack(this::GDPhysicsPool)
        return AllBinary.getPolyCircleContactStack(this.pool_pGDPhysicsPool)
end


function getEdgeCircleContactStack(this::GDPhysicsPool)
        return AllBinary.getEdgeCircleContactStack(this.pool_pGDPhysicsPool)
end


function getEdgePolyContactStack(this::GDPhysicsPool)
        return AllBinary.getEdgePolyContactStack(this.pool_pGDPhysicsPool)
end


function getChainCircleContactStack(this::GDPhysicsPool)
        return AllBinary.getChainCircleContactStack(this.pool_pGDPhysicsPool)
end


function getChainPolyContactStack(this::GDPhysicsPool)
        return AllBinary.getChainPolyContactStack(this.pool_pGDPhysicsPool)
end


function popVec3(this::GDPhysicsPool)
        return AllBinary.popVec3(this.pool_pGDPhysicsPool)
end


function popVec3Array(this::GDPhysicsPool, count)
        count = jAs(Int32, count)
        return AllBinary.popVec3Array(this.pool_pGDPhysicsPool, count)
end


function pushVec3(this::GDPhysicsPool, count)
        count = jAs(Int32, count)
        AllBinary.pushVec3(this.pool_pGDPhysicsPool, count)
        nothing
end


function popMat22(this::GDPhysicsPool)
        return AllBinary.popMat22(this.pool_pGDPhysicsPool)
end


function popMat22Array(this::GDPhysicsPool, count)
        count = jAs(Int32, count)
        return AllBinary.popMat22Array(this.pool_pGDPhysicsPool, count)
end


function pushMat22(this::GDPhysicsPool, count)
        count = jAs(Int32, count)
        AllBinary.pushMat22(this.pool_pGDPhysicsPool, count)
        nothing
end


function popMat33(this::GDPhysicsPool)
        return AllBinary.popMat33(this.pool_pGDPhysicsPool)
end


function pushMat33(this::GDPhysicsPool, count)
        count = jAs(Int32, count)
        AllBinary.pushMat33(this.pool_pGDPhysicsPool, count)
        nothing
end


function popAABB(this::GDPhysicsPool)
        return AllBinary.popAABB(this.pool_pGDPhysicsPool)
end


function popAABBArray(this::GDPhysicsPool, count)
        count = jAs(Int32, count)
        return AllBinary.popAABBArray(this.pool_pGDPhysicsPool, count)
end


function pushAABB(this::GDPhysicsPool, count)
        count = jAs(Int32, count)
        AllBinary.pushAABB(this.pool_pGDPhysicsPool, count)
        nothing
end


function getCollision(this::GDPhysicsPool)
        return AllBinary.getCollision(this.pool_pGDPhysicsPool)
end


function getTimeOfImpact(this::GDPhysicsPool)
        return AllBinary.getTimeOfImpact(this.pool_pGDPhysicsPool)
end


function getDistance(this::GDPhysicsPool)
        return AllBinary.getDistance(this.pool_pGDPhysicsPool)
end


function getFloatArray(this::GDPhysicsPool, count)
        count = jAs(Int32, count)
        return AllBinary.getFloatArray(this.pool_pGDPhysicsPool, count)
end


function getIntArray(this::GDPhysicsPool, count)
        count = jAs(Int32, count)
        return AllBinary.getIntArray(this.pool_pGDPhysicsPool, count)
end


function getVec2Array(this::GDPhysicsPool, count)
        count = jAs(Int32, count)
        return AllBinary.getVec2Array(this.pool_pGDPhysicsPool, count)
end

