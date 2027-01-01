// Generated Code Do Not Modify
// package org.allbinary.game.canvas

// Keep solver scratch objects scoped to one Box2D step. 
class GDPhysicsPool : JObjectBase, IWorldPool
{
    DefaultWorldPool@ pool_GDPhysicsPool;
    ArrayList@ rotationStack_GDPhysicsPool;
    ArrayList@ vectorStack_GDPhysicsPool;
    int rotations_GDPhysicsPool;
    int vectors_GDPhysicsPool;

    // Java field initializers run after the super constructor
    void jfields_GDPhysicsPool()
    {
    @this.pool_GDPhysicsPool = DefaultWorldPool().jinit_DefaultWorldPool(World::WORLD_POOL_SIZE, World::WORLD_POOL_CONTAINER_SIZE);
    @this.rotationStack_GDPhysicsPool = ArrayList().jinit_ArrayList();
    @this.vectorStack_GDPhysicsPool = ArrayList().jinit_ArrayList();
    
    
    }

    GDPhysicsPool@ jinit_GDPhysicsPool()
    {
        this.jfields_GDPhysicsPool();
        return this;
    }
    

    void step(World@ world, float seconds, int velocityIterations, int positionIterations)
    {
        int startRotations = this.rotations_GDPhysicsPool;
        int startVectors = this.vectors_GDPhysicsPool;
        world.step(seconds, velocityIterations, positionIterations);
        if (this.rotations_GDPhysicsPool > startRotations) {
            this.pushRot(this.rotations_GDPhysicsPool - startRotations);
        }
        if (this.vectors_GDPhysicsPool > startVectors) {
            this.pushVec2(this.vectors_GDPhysicsPool - startVectors);
        }
    }
    

    Rot@ popRot()
    {
        if (this.rotations_GDPhysicsPool == this.rotationStack_GDPhysicsPool.size()) {
            this.rotationStack_GDPhysicsPool.add(Rot().jinit_Rot());
        }
        return (cast<Rot>(this.rotationStack_GDPhysicsPool.get(this.rotations_GDPhysicsPool++)));
    }
    

    void pushRot(int count)
    {
        if (count < 0 || count > this.rotations_GDPhysicsPool) {
            jthrow(IllegalArgumentException().jinit_IllegalArgumentException("Rotation pool underflow"));
        }
        this.rotations_GDPhysicsPool -= count;
    }
    

    Vec2@ popVec2()
    {
        if (this.vectors_GDPhysicsPool == this.vectorStack_GDPhysicsPool.size()) {
            this.vectorStack_GDPhysicsPool.add(Vec2().jinit_Vec2());
        }
        return (cast<Vec2>(this.vectorStack_GDPhysicsPool.get(this.vectors_GDPhysicsPool++)));
    }
    

    Vec2@[]@ popVec2Array(int count)
    {
        Vec2@[]@ values = array<Vec2@>(count);
        for (int index = 0; index < count; index++) {
            @values[index] = this.popVec2();
        }
        return values;
    }
    

    void pushVec2(int count)
    {
        if (count < 0 || count > this.vectors_GDPhysicsPool) {
            jthrow(IllegalArgumentException().jinit_IllegalArgumentException("Vector pool underflow"));
        }
        this.vectors_GDPhysicsPool -= count;
    }
    

    IDynamicStack@ getPolyContactStack()
    {
        return this.pool_GDPhysicsPool.getPolyContactStack();
    }
    

    IDynamicStack@ getCircleContactStack()
    {
        return this.pool_GDPhysicsPool.getCircleContactStack();
    }
    

    IDynamicStack@ getPolyCircleContactStack()
    {
        return this.pool_GDPhysicsPool.getPolyCircleContactStack();
    }
    

    IDynamicStack@ getEdgeCircleContactStack()
    {
        return this.pool_GDPhysicsPool.getEdgeCircleContactStack();
    }
    

    IDynamicStack@ getEdgePolyContactStack()
    {
        return this.pool_GDPhysicsPool.getEdgePolyContactStack();
    }
    

    IDynamicStack@ getChainCircleContactStack()
    {
        return this.pool_GDPhysicsPool.getChainCircleContactStack();
    }
    

    IDynamicStack@ getChainPolyContactStack()
    {
        return this.pool_GDPhysicsPool.getChainPolyContactStack();
    }
    

    Vec3@ popVec3()
    {
        return this.pool_GDPhysicsPool.popVec3();
    }
    

    Vec3@[]@ popVec3Array(int count)
    {
        return this.pool_GDPhysicsPool.popVec3Array(count);
    }
    

    void pushVec3(int count)
    {
        this.pool_GDPhysicsPool.pushVec3(count);
    }
    

    Mat22@ popMat22()
    {
        return this.pool_GDPhysicsPool.popMat22();
    }
    

    Mat22@[]@ popMat22Array(int count)
    {
        return this.pool_GDPhysicsPool.popMat22Array(count);
    }
    

    void pushMat22(int count)
    {
        this.pool_GDPhysicsPool.pushMat22(count);
    }
    

    Mat33@ popMat33()
    {
        return this.pool_GDPhysicsPool.popMat33();
    }
    

    void pushMat33(int count)
    {
        this.pool_GDPhysicsPool.pushMat33(count);
    }
    

    AABB@ popAABB()
    {
        return this.pool_GDPhysicsPool.popAABB();
    }
    

    AABB@[]@ popAABBArray(int count)
    {
        return this.pool_GDPhysicsPool.popAABBArray(count);
    }
    

    void pushAABB(int count)
    {
        this.pool_GDPhysicsPool.pushAABB(count);
    }
    

    Collision@ getCollision()
    {
        return this.pool_GDPhysicsPool.getCollision();
    }
    

    TimeOfImpact@ getTimeOfImpact()
    {
        return this.pool_GDPhysicsPool.getTimeOfImpact();
    }
    

    Distance@ getDistance()
    {
        return this.pool_GDPhysicsPool.getDistance();
    }
    

    float[]@ getFloatArray(int count)
    {
        return this.pool_GDPhysicsPool.getFloatArray(count);
    }
    

    int[]@ getIntArray(int count)
    {
        return this.pool_GDPhysicsPool.getIntArray(count);
    }
    

    Vec2@[]@ getVec2Array(int count)
    {
        return this.pool_GDPhysicsPool.getVec2Array(count);
    }
}

