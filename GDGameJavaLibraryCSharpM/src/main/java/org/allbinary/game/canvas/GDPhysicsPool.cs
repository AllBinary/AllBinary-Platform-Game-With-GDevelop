// Generated Code Do Not Modify

using System;
using System.Linq;
using java.util;
using AABB = org.jbox2d.collision.AABB;
using Collision = org.jbox2d.collision.Collision;
using Distance = org.jbox2d.collision.Distance;
using TimeOfImpact = org.jbox2d.collision.TimeOfImpact;
using Mat22 = org.jbox2d.common.Mat22;
using Mat33 = org.jbox2d.common.Mat33;
using Rot = org.jbox2d.common.Rot;
using Vec2 = org.jbox2d.common.Vec2;
using Vec3 = org.jbox2d.common.Vec3;
using World = org.jbox2d.dynamics.World;
using Contact = org.jbox2d.dynamics.contacts.Contact;
using org.jbox2d.pooling;
using IWorldPool = org.jbox2d.pooling.IWorldPool;
using DefaultWorldPool = org.jbox2d.pooling.normal.DefaultWorldPool;

namespace org.allbinary.game.canvas;

// Keep solver scratch objects scoped to one Box2D step. 
public class GDPhysicsPool : IWorldPool
{
    private readonly DefaultWorldPool pool = new DefaultWorldPool(World.WORLD_POOL_SIZE, World.WORLD_POOL_CONTAINER_SIZE);
    private readonly ArrayList<Rot> rotationStack = new ArrayList<Rot>();
    private readonly ArrayList<Vec2> vectorStack = new ArrayList<Vec2>();
    private int rotations = 0;
    private int vectors = 0;
    public virtual void step(World world, float seconds, int velocityIterations, int positionIterations)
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

    public virtual Rot popRot()
    {
        if (this.rotations == this.rotationStack.size()) {
            this.rotationStack.add(new Rot());
        }
        return this.rotationStack.get(this.rotations++);
    }

    public virtual void pushRot(int count)
    {
        if (count < 0 || count > this.rotations) {
            throw new ArgumentException("Rotation pool underflow");
        }
        this.rotations -= count;
    }

    public virtual Vec2 popVec2()
    {
        if (this.vectors == this.vectorStack.size()) {
            this.vectorStack.add(new Vec2());
        }
        return this.vectorStack.get(this.vectors++);
    }

    public virtual Vec2[] popVec2Array(int count)
    {
        Vec2[] values = new Vec2[count];
        for (int index = 0; index < count; index++) {
            values[index] = this.popVec2();
        }
        return values;
    }

    public virtual void pushVec2(int count)
    {
        if (count < 0 || count > this.vectors) {
            throw new ArgumentException("Vector pool underflow");
        }
        this.vectors -= count;
    }

    public virtual IDynamicStack<Contact> getPolyContactStack()
    {
        return this.pool.getPolyContactStack();
    }

    public virtual IDynamicStack<Contact> getCircleContactStack()
    {
        return this.pool.getCircleContactStack();
    }

    public virtual IDynamicStack<Contact> getPolyCircleContactStack()
    {
        return this.pool.getPolyCircleContactStack();
    }

    public virtual IDynamicStack<Contact> getEdgeCircleContactStack()
    {
        return this.pool.getEdgeCircleContactStack();
    }

    public virtual IDynamicStack<Contact> getEdgePolyContactStack()
    {
        return this.pool.getEdgePolyContactStack();
    }

    public virtual IDynamicStack<Contact> getChainCircleContactStack()
    {
        return this.pool.getChainCircleContactStack();
    }

    public virtual IDynamicStack<Contact> getChainPolyContactStack()
    {
        return this.pool.getChainPolyContactStack();
    }

    public virtual Vec3 popVec3()
    {
        return this.pool.popVec3();
    }

    public virtual Vec3[] popVec3Array(int count)
    {
        return this.pool.popVec3Array(count);
    }

    public virtual void pushVec3(int count)
    {
        this.pool.pushVec3(count);
    }

    public virtual Mat22 popMat22()
    {
        return this.pool.popMat22();
    }

    public virtual Mat22[] popMat22Array(int count)
    {
        return this.pool.popMat22Array(count);
    }

    public virtual void pushMat22(int count)
    {
        this.pool.pushMat22(count);
    }

    public virtual Mat33 popMat33()
    {
        return this.pool.popMat33();
    }

    public virtual void pushMat33(int count)
    {
        this.pool.pushMat33(count);
    }

    public virtual AABB popAABB()
    {
        return this.pool.popAABB();
    }

    public virtual AABB[] popAABBArray(int count)
    {
        return this.pool.popAABBArray(count);
    }

    public virtual void pushAABB(int count)
    {
        this.pool.pushAABB(count);
    }

    public virtual Collision getCollision()
    {
        return this.pool.getCollision();
    }

    public virtual TimeOfImpact getTimeOfImpact()
    {
        return this.pool.getTimeOfImpact();
    }

    public virtual Distance getDistance()
    {
        return this.pool.getDistance();
    }

    public virtual float[] getFloatArray(int count)
    {
        return this.pool.getFloatArray(count);
    }

    public virtual int[] getIntArray(int count)
    {
        return this.pool.getIntArray(count);
    }

    public virtual Vec2[] getVec2Array(int count)
    {
        return this.pool.getVec2Array(count);
    }

}

