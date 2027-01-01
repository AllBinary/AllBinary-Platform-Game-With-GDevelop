// Generated Code Do Not Modify
module org_allbinary_game_canvas_GDPhysicsPool;

import jall;
static import java_util_ArrayList;
static import org_jbox2d_collision_AABB;
static import org_jbox2d_collision_Collision;
static import org_jbox2d_collision_Distance;
static import org_jbox2d_collision_TimeOfImpact;
static import org_jbox2d_common_Mat22;
static import org_jbox2d_common_Mat33;
static import org_jbox2d_common_Rot;
static import org_jbox2d_common_Vec2;
static import org_jbox2d_common_Vec3;
static import org_jbox2d_dynamics_World;
static import org_jbox2d_dynamics_contacts_Contact;
static import org_jbox2d_pooling_IDynamicStack;
static import org_jbox2d_pooling_IWorldPool;
static import org_jbox2d_pooling_normal_DefaultWorldPool;

//Keep solver scratch objects scoped to one Box2D step.
final class GDPhysicsPool : JObjectBase, org_jbox2d_pooling_IWorldPool.IWorldPool
{
    alias ArrayList = java_util_ArrayList.ArrayList;
    alias AABB = org_jbox2d_collision_AABB.AABB;
    alias Collision = org_jbox2d_collision_Collision.Collision;
    alias Distance = org_jbox2d_collision_Distance.Distance;
    alias TimeOfImpact = org_jbox2d_collision_TimeOfImpact.TimeOfImpact;
    alias Mat22 = org_jbox2d_common_Mat22.Mat22;
    alias Mat33 = org_jbox2d_common_Mat33.Mat33;
    alias Rot = org_jbox2d_common_Rot.Rot;
    alias Vec2 = org_jbox2d_common_Vec2.Vec2;
    alias Vec3 = org_jbox2d_common_Vec3.Vec3;
    alias World = org_jbox2d_dynamics_World.World;
    alias Contact = org_jbox2d_dynamics_contacts_Contact.Contact;
    alias IDynamicStack = org_jbox2d_pooling_IDynamicStack.IDynamicStack;
    alias IWorldPool = org_jbox2d_pooling_IWorldPool.IWorldPool;
    alias DefaultWorldPool = org_jbox2d_pooling_normal_DefaultWorldPool.DefaultWorldPool;
    private DefaultWorldPool pool; alias pool_jfield = pool;
    private ArrayList rotationStack; alias rotationStack_jfield = rotationStack;
    private ArrayList vectorStack; alias vectorStack_jfield = vectorStack;
    private int rotations; alias rotations_jfield = rotations;
    private int vectors; alias vectors_jfield = vectors;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDPhysicsPool()
{
    this.pool = new DefaultWorldPool(World.WORLD_POOL_SIZE, World.WORLD_POOL_CONTAINER_SIZE);
    this.rotationStack = new ArrayList();
    this.vectorStack = new ArrayList();
}

this()
{
    this.jfields_GDPhysicsPool();
}
    

    void step(World world, float seconds, int velocityIterations, int positionIterations)
    {
        int startRotations = this.rotations;
        int startVectors = this.vectors;
        world.step(seconds, velocityIterations, positionIterations);
        if (this.rotations > startRotations) {
            this.pushRot(this.rotations - startRotations);
        }
        if (this.vectors > startVectors) {
            this.pushVec2(this.vectors - startVectors);
        }
    }
    

    Rot popRot()
    {
        if (this.rotations == this.rotationStack.size()) {
            this.rotationStack.add(new Rot());
        }
        return (jcast!(Rot)(this.rotationStack.get(this.rotations++)));
    }
    

    void pushRot(int count)
    {
        if (count < 0 || count > this.rotations) {
            throw jthrowable(new JIllegalArgumentException("Rotation pool underflow"));
        }
        this.rotations -= count;
    }
    

    Vec2 popVec2()
    {
        if (this.vectors == this.vectorStack.size()) {
            this.vectorStack.add(new Vec2());
        }
        return (jcast!(Vec2)(this.vectorStack.get(this.vectors++)));
    }
    

    Vec2[] popVec2Array(int count)
    {
        Vec2[] values = jnewArray!(Vec2[])(count);
        for (int index = 0; index < count; index++) {
            values[index] = this.popVec2();
        }
        return values;
    }
    

    void pushVec2(int count)
    {
        if (count < 0 || count > this.vectors) {
            throw jthrowable(new JIllegalArgumentException("Vector pool underflow"));
        }
        this.vectors -= count;
    }
    

    IDynamicStack getPolyContactStack()
    {
        return this.pool.getPolyContactStack();
    }
    

    IDynamicStack getCircleContactStack()
    {
        return this.pool.getCircleContactStack();
    }
    

    IDynamicStack getPolyCircleContactStack()
    {
        return this.pool.getPolyCircleContactStack();
    }
    

    IDynamicStack getEdgeCircleContactStack()
    {
        return this.pool.getEdgeCircleContactStack();
    }
    

    IDynamicStack getEdgePolyContactStack()
    {
        return this.pool.getEdgePolyContactStack();
    }
    

    IDynamicStack getChainCircleContactStack()
    {
        return this.pool.getChainCircleContactStack();
    }
    

    IDynamicStack getChainPolyContactStack()
    {
        return this.pool.getChainPolyContactStack();
    }
    

    Vec3 popVec3()
    {
        return this.pool.popVec3();
    }
    

    Vec3[] popVec3Array(int count)
    {
        return this.pool.popVec3Array(count);
    }
    

    void pushVec3(int count)
    {
        this.pool.pushVec3(count);
    }
    

    Mat22 popMat22()
    {
        return this.pool.popMat22();
    }
    

    Mat22[] popMat22Array(int count)
    {
        return this.pool.popMat22Array(count);
    }
    

    void pushMat22(int count)
    {
        this.pool.pushMat22(count);
    }
    

    Mat33 popMat33()
    {
        return this.pool.popMat33();
    }
    

    void pushMat33(int count)
    {
        this.pool.pushMat33(count);
    }
    

    AABB popAABB()
    {
        return this.pool.popAABB();
    }
    

    AABB[] popAABBArray(int count)
    {
        return this.pool.popAABBArray(count);
    }
    

    void pushAABB(int count)
    {
        this.pool.pushAABB(count);
    }
    

    Collision getCollision()
    {
        return this.pool.getCollision();
    }
    

    TimeOfImpact getTimeOfImpact()
    {
        return this.pool.getTimeOfImpact();
    }
    

    Distance getDistance()
    {
        return this.pool.getDistance();
    }
    

    float[] getFloatArray(int count)
    {
        return this.pool.getFloatArray(count);
    }
    

    int[] getIntArray(int count)
    {
        return this.pool.getIntArray(count);
    }
    

    Vec2[] getVec2Array(int count)
    {
        return this.pool.getVec2Array(count);
    }
}

