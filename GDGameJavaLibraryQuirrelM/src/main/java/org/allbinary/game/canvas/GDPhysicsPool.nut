// Generated Code Do Not Modify
// package org.allbinary.game.canvas

// Keep solver scratch objects scoped to one Box2D step. 
::GDPhysicsPool <- class(::JObject) {
    static jclassname = "GDPhysicsPool";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " IWorldPool ";
    pool = null;
    rotationStack = null;
    vectorStack = null;
    rotations = 0;
    vectors = 0;

    function initFields_GDPhysicsPool() {
        this.pool = ::DefaultWorldPool().jinit_DefaultWorldPool_2(::World.staticGet_WORLD_POOL_SIZE(), ::World.staticGet_WORLD_POOL_CONTAINER_SIZE());
        this.rotationStack = ::ArrayList().jinit_ArrayList_0();
        this.vectorStack = ::ArrayList().jinit_ArrayList_0();
        ;
        ;
    }

    function jinit_GDPhysicsPool_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDPhysicsPool();
        return this;
    }
    

    function step_4(world, seconds, velocityIterations, positionIterations) {
        local startRotations = this.rotations;
        local startVectors = this.vectors;
        world.step_3(seconds, velocityIterations, positionIterations);
        if ((this.rotations > startRotations)) {
            this.pushRot_1(::jint(this.rotations - startRotations));
        }
        if ((this.vectors > startVectors)) {
            this.pushVec2_1(::jint(this.vectors - startVectors));
        }
    }
    

    function popRot_0() {
        if ((this.rotations == this.rotationStack.size_0())) {
            this.rotationStack.add_1(::Rot().jinit_Rot_0());
        }
        return this.rotationStack.get_1((this.rotations++ == 2147483647 ? (this.rotations -= 4294967296) + 4294967295 : this.rotations - 1));
    }
    

    function pushRot_1(count) {
        if (((count < 0) || (count > this.rotations))) {
            throw ::IllegalArgumentException().jinit_IllegalArgumentException_1("Rotation pool underflow");
        }
        this.rotations = ::jint(this.rotations - count);
    }
    

    function popVec2_0() {
        if ((this.vectors == this.vectorStack.size_0())) {
            this.vectorStack.add_1(::Vec2().jinit_Vec2_0());
        }
        return this.vectorStack.get_1((this.vectors++ == 2147483647 ? (this.vectors -= 4294967296) + 4294967295 : this.vectors - 1));
    }
    

    function popVec2Array_1(count) {
        local values = ::jnewarray(count, null);
        for (local index = 0; (index < count); index++) {
            values[index] = this.popVec2_0();
        }
        return values;
    }
    

    function pushVec2_1(count) {
        if (((count < 0) || (count > this.vectors))) {
            throw ::IllegalArgumentException().jinit_IllegalArgumentException_1("Vector pool underflow");
        }
        this.vectors = ::jint(this.vectors - count);
    }
    

    function getPolyContactStack_0() {
        return this.pool.getPolyContactStack_0();
    }
    

    function getCircleContactStack_0() {
        return this.pool.getCircleContactStack_0();
    }
    

    function getPolyCircleContactStack_0() {
        return this.pool.getPolyCircleContactStack_0();
    }
    

    function getEdgeCircleContactStack_0() {
        return this.pool.getEdgeCircleContactStack_0();
    }
    

    function getEdgePolyContactStack_0() {
        return this.pool.getEdgePolyContactStack_0();
    }
    

    function getChainCircleContactStack_0() {
        return this.pool.getChainCircleContactStack_0();
    }
    

    function getChainPolyContactStack_0() {
        return this.pool.getChainPolyContactStack_0();
    }
    

    function popVec3_0() {
        return this.pool.popVec3_0();
    }
    

    function popVec3Array_1(count) {
        return this.pool.popVec3Array_1(count);
    }
    

    function pushVec3_1(count) {
        this.pool.pushVec3_1(count);
    }
    

    function popMat22_0() {
        return this.pool.popMat22_0();
    }
    

    function popMat22Array_1(count) {
        return this.pool.popMat22Array_1(count);
    }
    

    function pushMat22_1(count) {
        this.pool.pushMat22_1(count);
    }
    

    function popMat33_0() {
        return this.pool.popMat33_0();
    }
    

    function pushMat33_1(count) {
        this.pool.pushMat33_1(count);
    }
    

    function popAABB_0() {
        return this.pool.popAABB_0();
    }
    

    function popAABBArray_1(count) {
        return this.pool.popAABBArray_1(count);
    }
    

    function pushAABB_1(count) {
        this.pool.pushAABB_1(count);
    }
    

    function getCollision_0() {
        return this.pool.getCollision_0();
    }
    

    function getTimeOfImpact_0() {
        return this.pool.getTimeOfImpact_0();
    }
    

    function getDistance_0() {
        return this.pool.getDistance_0();
    }
    

    function getFloatArray_1(count) {
        return this.pool.getFloatArray_1(count);
    }
    

    function getIntArray_1(count) {
        return this.pool.getIntArray_1(count);
    }
    

    function getVec2Array_1(count) {
        return this.pool.getVec2Array_1(count);
    }
}


