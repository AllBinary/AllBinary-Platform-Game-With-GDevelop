// Generated Code Do Not Modify
// package org.allbinary.game.canvas
// import java.util.ArrayList
// import org.jbox2d.collision.AABB
// import org.jbox2d.collision.Collision
// import org.jbox2d.collision.Distance
// import org.jbox2d.collision.TimeOfImpact
// import org.jbox2d.common.Mat22
// import org.jbox2d.common.Mat33
// import org.jbox2d.common.Rot
// import org.jbox2d.common.Vec2
// import org.jbox2d.common.Vec3
// import org.jbox2d.dynamics.World
// import org.jbox2d.dynamics.contacts.Contact
// import org.jbox2d.pooling.IDynamicStack
// import org.jbox2d.pooling.IWorldPool
// import org.jbox2d.pooling.normal.DefaultWorldPool

// Keep solver scratch objects scoped to one Box2D step. 
@global export class GDPhysicsPool extends JObject implements IWorldPool {

    jclassName(): string {
        return "org.allbinary.game.canvas.GDPhysicsPool";
    }
    pool: DefaultWorldPool | null = null;
    rotationStack: JArrayList | null = null;
    vectorStack: JArrayList | null = null;
    rotations: i32 = 0;
    vectors: i32 = 0;

    jfields_GDPhysicsPool(): void {
    this.pool = new DefaultWorldPool().jinit_DefaultWorldPool_2(World.WORLD_POOL_SIZE, World.WORLD_POOL_CONTAINER_SIZE);
    this.rotationStack = new JArrayList().jinit_JArrayList_0();
    this.vectorStack = new JArrayList().jinit_JArrayList_0();
    this.rotations = 0;
    this.vectors = 0;
    }

    jinit_GDPhysicsPool_0(): GDPhysicsPool {
        super.jinit_JObject_0();
        this.jfields_GDPhysicsPool();
        return this;
    }
    

    step(world: World | null, seconds: f32, velocityIterations: i32, positionIterations: i32): void {
        if (JThrowable.pending !== null) return;
        let startRotations: i32 = this.rotations;
        let startVectors: i32 = this.vectors;
        world!.step(seconds, velocityIterations, positionIterations); if (JThrowable.pending !== null) return;
        if (this.rotations > startRotations) {
            this.pushRot(this.rotations - startRotations); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        if (this.vectors > startVectors) {
            this.pushVec2(this.vectors - startVectors); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    popRot(): Rot | null {
        if (JThrowable.pending !== null) return null;
        if (this.rotations == this.rotationStack!.size()) { if (JThrowable.pending !== null) return null;
            this.rotationStack!.add1(new Rot().jinit_Rot_0()); if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return this.rotationStack!.get(this.rotations++);
    }
    

    pushRot(count: i32): void {
        if (JThrowable.pending !== null) return;
        if (count < 0 || count > this.rotations) {
            { JThrowable.raise(new JIllegalArgumentException().jinit_JIllegalArgumentException_1("Rotation pool underflow")); return; }
        } if (JThrowable.pending !== null) return;
        this.rotations -= count;
    }
    

    popVec2(): Vec2 | null {
        if (JThrowable.pending !== null) return null;
        if (this.vectors == this.vectorStack!.size()) { if (JThrowable.pending !== null) return null;
            this.vectorStack!.add1(new Vec2().jinit_Vec2_0()); if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return this.vectorStack!.get(this.vectors++);
    }
    

    popVec2Array(count: i32): StaticArray<Vec2 | null> | null {
        if (JThrowable.pending !== null) return null;
        let values: StaticArray<Vec2 | null> | null = new StaticArray<Vec2 | null>(count);
        for (let index: i32 = 0; index < count; index++) {
            JArrays.put(values, index, this.popVec2()); if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return values;
    }
    

    pushVec2(count: i32): void {
        if (JThrowable.pending !== null) return;
        if (count < 0 || count > this.vectors) {
            { JThrowable.raise(new JIllegalArgumentException().jinit_JIllegalArgumentException_1("Vector pool underflow")); return; }
        } if (JThrowable.pending !== null) return;
        this.vectors -= count;
    }
    

    getPolyContactStack(): IDynamicStack | null {
        if (JThrowable.pending !== null) return null;
        return this.pool!.getPolyContactStack();
    }
    

    getCircleContactStack(): IDynamicStack | null {
        if (JThrowable.pending !== null) return null;
        return this.pool!.getCircleContactStack();
    }
    

    getPolyCircleContactStack(): IDynamicStack | null {
        if (JThrowable.pending !== null) return null;
        return this.pool!.getPolyCircleContactStack();
    }
    

    getEdgeCircleContactStack(): IDynamicStack | null {
        if (JThrowable.pending !== null) return null;
        return this.pool!.getEdgeCircleContactStack();
    }
    

    getEdgePolyContactStack(): IDynamicStack | null {
        if (JThrowable.pending !== null) return null;
        return this.pool!.getEdgePolyContactStack();
    }
    

    getChainCircleContactStack(): IDynamicStack | null {
        if (JThrowable.pending !== null) return null;
        return this.pool!.getChainCircleContactStack();
    }
    

    getChainPolyContactStack(): IDynamicStack | null {
        if (JThrowable.pending !== null) return null;
        return this.pool!.getChainPolyContactStack();
    }
    

    popVec3(): Vec3 | null {
        if (JThrowable.pending !== null) return null;
        return this.pool!.popVec3();
    }
    

    popVec3Array(count: i32): StaticArray<Vec3 | null> | null {
        if (JThrowable.pending !== null) return null;
        return this.pool!.popVec3Array(count);
    }
    

    pushVec3(count: i32): void {
        if (JThrowable.pending !== null) return;
        this.pool!.pushVec3(count); if (JThrowable.pending !== null) return;
    }
    

    popMat22(): Mat22 | null {
        if (JThrowable.pending !== null) return null;
        return this.pool!.popMat22();
    }
    

    popMat22Array(count: i32): StaticArray<Mat22 | null> | null {
        if (JThrowable.pending !== null) return null;
        return this.pool!.popMat22Array(count);
    }
    

    pushMat22(count: i32): void {
        if (JThrowable.pending !== null) return;
        this.pool!.pushMat22(count); if (JThrowable.pending !== null) return;
    }
    

    popMat33(): Mat33 | null {
        if (JThrowable.pending !== null) return null;
        return this.pool!.popMat33();
    }
    

    pushMat33(count: i32): void {
        if (JThrowable.pending !== null) return;
        this.pool!.pushMat33(count); if (JThrowable.pending !== null) return;
    }
    

    popAABB(): AABB | null {
        if (JThrowable.pending !== null) return null;
        return this.pool!.popAABB();
    }
    

    popAABBArray(count: i32): StaticArray<AABB | null> | null {
        if (JThrowable.pending !== null) return null;
        return this.pool!.popAABBArray(count);
    }
    

    pushAABB(count: i32): void {
        if (JThrowable.pending !== null) return;
        this.pool!.pushAABB(count); if (JThrowable.pending !== null) return;
    }
    

    getCollision(): Collision | null {
        if (JThrowable.pending !== null) return null;
        return this.pool!.getCollision();
    }
    

    getTimeOfImpact(): TimeOfImpact | null {
        if (JThrowable.pending !== null) return null;
        return this.pool!.getTimeOfImpact();
    }
    

    getDistance(): Distance | null {
        if (JThrowable.pending !== null) return null;
        return this.pool!.getDistance();
    }
    

    getFloatArray(count: i32): StaticArray<f32> | null {
        if (JThrowable.pending !== null) return null;
        return this.pool!.getFloatArray(count);
    }
    

    getIntArray(count: i32): StaticArray<i32> | null {
        if (JThrowable.pending !== null) return null;
        return this.pool!.getIntArray(count);
    }
    

    getVec2Array(count: i32): StaticArray<Vec2 | null> | null {
        if (JThrowable.pending !== null) return null;
        return this.pool!.getVec2Array(count);
    }
}

