// Generated Code Do Not Modify
#include "org/allbinary/game/canvas/GDPhysicsPool.h"
#include "org/jbox2d/collision/AABB.h"
#include "org/jbox2d/collision/Collision.h"
#include "org/jbox2d/collision/Distance.h"
#include "org/jbox2d/collision/TimeOfImpact.h"
#include "org/jbox2d/common/Mat22.h"
#include "org/jbox2d/common/Mat33.h"
#include "org/jbox2d/common/Rot.h"
#include "org/jbox2d/common/Vec2.h"
#include "org/jbox2d/common/Vec3.h"
#include "org/jbox2d/dynamics/World.h"
#include "org/jbox2d/dynamics/contacts/Contact.h"
#include "org/jbox2d/pooling/IDynamicStack.h"
#include "org/jbox2d/pooling/normal/DefaultWorldPool.h"


JAVA_REFS_OF(GDPhysicsPool, nullptr, JAVA_FIELD_OFFSET(GDPhysicsPool, pool), JAVA_FIELD_OFFSET(GDPhysicsPool, rotationStack), JAVA_FIELD_OFFSET(GDPhysicsPool, vectorStack), JAVA_FIELD_OFFSET(GDPhysicsPool, rotations), JAVA_FIELD_OFFSET(GDPhysicsPool, vectors), -1);
































static void GDPhysicsPool_staticInitBody(void) {
}

void GDPhysicsPool_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDPhysicsPool", GDPhysicsPool_staticInitBody);
}

void GDPhysicsPool_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDPhysicsPool", nullptr);
    java_register_class_name("GDPhysicsPool", "org.allbinary.game.canvas.GDPhysicsPool");
    java_register_interfaces("GDPhysicsPool", " IWorldPool ");
    java_register_method("GDPhysicsPool", "<new>", (void*) GDPhysicsPool_new);
    java_register_method("GDPhysicsPool", "step", (void*) GDPhysicsPool_step);
    java_register_method("GDPhysicsPool", "step(World|float|int|int|)", (void*) GDPhysicsPool_step);
    java_register_method("GDPhysicsPool", "step@5", (void*) GDPhysicsPool_step);
    java_register_method("GDPhysicsPool", "popRot", (void*) GDPhysicsPool_popRot);
    java_register_method("GDPhysicsPool", "popRot()", (void*) GDPhysicsPool_popRot);
    java_register_method("GDPhysicsPool", "popRot@1", (void*) GDPhysicsPool_popRot);
    java_register_method("GDPhysicsPool", "pushRot", (void*) GDPhysicsPool_pushRot);
    java_register_method("GDPhysicsPool", "pushRot(int|)", (void*) GDPhysicsPool_pushRot);
    java_register_method("GDPhysicsPool", "pushRot@2", (void*) GDPhysicsPool_pushRot);
    java_register_method("GDPhysicsPool", "popVec2", (void*) GDPhysicsPool_popVec2);
    java_register_method("GDPhysicsPool", "popVec2()", (void*) GDPhysicsPool_popVec2);
    java_register_method("GDPhysicsPool", "popVec2@1", (void*) GDPhysicsPool_popVec2);
    java_register_method("GDPhysicsPool", "popVec2Array", (void*) GDPhysicsPool_popVec2Array);
    java_register_method("GDPhysicsPool", "popVec2Array(int|)", (void*) GDPhysicsPool_popVec2Array);
    java_register_method("GDPhysicsPool", "popVec2Array@2", (void*) GDPhysicsPool_popVec2Array);
    java_register_method("GDPhysicsPool", "pushVec2", (void*) GDPhysicsPool_pushVec2);
    java_register_method("GDPhysicsPool", "pushVec2(int|)", (void*) GDPhysicsPool_pushVec2);
    java_register_method("GDPhysicsPool", "pushVec2@2", (void*) GDPhysicsPool_pushVec2);
    java_register_method("GDPhysicsPool", "getPolyContactStack", (void*) GDPhysicsPool_getPolyContactStack);
    java_register_method("GDPhysicsPool", "getPolyContactStack()", (void*) GDPhysicsPool_getPolyContactStack);
    java_register_method("GDPhysicsPool", "getPolyContactStack@1", (void*) GDPhysicsPool_getPolyContactStack);
    java_register_method("GDPhysicsPool", "getCircleContactStack", (void*) GDPhysicsPool_getCircleContactStack);
    java_register_method("GDPhysicsPool", "getCircleContactStack()", (void*) GDPhysicsPool_getCircleContactStack);
    java_register_method("GDPhysicsPool", "getCircleContactStack@1", (void*) GDPhysicsPool_getCircleContactStack);
    java_register_method("GDPhysicsPool", "getPolyCircleContactStack", (void*) GDPhysicsPool_getPolyCircleContactStack);
    java_register_method("GDPhysicsPool", "getPolyCircleContactStack()", (void*) GDPhysicsPool_getPolyCircleContactStack);
    java_register_method("GDPhysicsPool", "getPolyCircleContactStack@1", (void*) GDPhysicsPool_getPolyCircleContactStack);
    java_register_method("GDPhysicsPool", "getEdgeCircleContactStack", (void*) GDPhysicsPool_getEdgeCircleContactStack);
    java_register_method("GDPhysicsPool", "getEdgeCircleContactStack()", (void*) GDPhysicsPool_getEdgeCircleContactStack);
    java_register_method("GDPhysicsPool", "getEdgeCircleContactStack@1", (void*) GDPhysicsPool_getEdgeCircleContactStack);
    java_register_method("GDPhysicsPool", "getEdgePolyContactStack", (void*) GDPhysicsPool_getEdgePolyContactStack);
    java_register_method("GDPhysicsPool", "getEdgePolyContactStack()", (void*) GDPhysicsPool_getEdgePolyContactStack);
    java_register_method("GDPhysicsPool", "getEdgePolyContactStack@1", (void*) GDPhysicsPool_getEdgePolyContactStack);
    java_register_method("GDPhysicsPool", "getChainCircleContactStack", (void*) GDPhysicsPool_getChainCircleContactStack);
    java_register_method("GDPhysicsPool", "getChainCircleContactStack()", (void*) GDPhysicsPool_getChainCircleContactStack);
    java_register_method("GDPhysicsPool", "getChainCircleContactStack@1", (void*) GDPhysicsPool_getChainCircleContactStack);
    java_register_method("GDPhysicsPool", "getChainPolyContactStack", (void*) GDPhysicsPool_getChainPolyContactStack);
    java_register_method("GDPhysicsPool", "getChainPolyContactStack()", (void*) GDPhysicsPool_getChainPolyContactStack);
    java_register_method("GDPhysicsPool", "getChainPolyContactStack@1", (void*) GDPhysicsPool_getChainPolyContactStack);
    java_register_method("GDPhysicsPool", "popVec3", (void*) GDPhysicsPool_popVec3);
    java_register_method("GDPhysicsPool", "popVec3()", (void*) GDPhysicsPool_popVec3);
    java_register_method("GDPhysicsPool", "popVec3@1", (void*) GDPhysicsPool_popVec3);
    java_register_method("GDPhysicsPool", "popVec3Array", (void*) GDPhysicsPool_popVec3Array);
    java_register_method("GDPhysicsPool", "popVec3Array(int|)", (void*) GDPhysicsPool_popVec3Array);
    java_register_method("GDPhysicsPool", "popVec3Array@2", (void*) GDPhysicsPool_popVec3Array);
    java_register_method("GDPhysicsPool", "pushVec3", (void*) GDPhysicsPool_pushVec3);
    java_register_method("GDPhysicsPool", "pushVec3(int|)", (void*) GDPhysicsPool_pushVec3);
    java_register_method("GDPhysicsPool", "pushVec3@2", (void*) GDPhysicsPool_pushVec3);
    java_register_method("GDPhysicsPool", "popMat22", (void*) GDPhysicsPool_popMat22);
    java_register_method("GDPhysicsPool", "popMat22()", (void*) GDPhysicsPool_popMat22);
    java_register_method("GDPhysicsPool", "popMat22@1", (void*) GDPhysicsPool_popMat22);
    java_register_method("GDPhysicsPool", "popMat22Array", (void*) GDPhysicsPool_popMat22Array);
    java_register_method("GDPhysicsPool", "popMat22Array(int|)", (void*) GDPhysicsPool_popMat22Array);
    java_register_method("GDPhysicsPool", "popMat22Array@2", (void*) GDPhysicsPool_popMat22Array);
    java_register_method("GDPhysicsPool", "pushMat22", (void*) GDPhysicsPool_pushMat22);
    java_register_method("GDPhysicsPool", "pushMat22(int|)", (void*) GDPhysicsPool_pushMat22);
    java_register_method("GDPhysicsPool", "pushMat22@2", (void*) GDPhysicsPool_pushMat22);
    java_register_method("GDPhysicsPool", "popMat33", (void*) GDPhysicsPool_popMat33);
    java_register_method("GDPhysicsPool", "popMat33()", (void*) GDPhysicsPool_popMat33);
    java_register_method("GDPhysicsPool", "popMat33@1", (void*) GDPhysicsPool_popMat33);
    java_register_method("GDPhysicsPool", "pushMat33", (void*) GDPhysicsPool_pushMat33);
    java_register_method("GDPhysicsPool", "pushMat33(int|)", (void*) GDPhysicsPool_pushMat33);
    java_register_method("GDPhysicsPool", "pushMat33@2", (void*) GDPhysicsPool_pushMat33);
    java_register_method("GDPhysicsPool", "popAABB", (void*) GDPhysicsPool_popAABB);
    java_register_method("GDPhysicsPool", "popAABB()", (void*) GDPhysicsPool_popAABB);
    java_register_method("GDPhysicsPool", "popAABB@1", (void*) GDPhysicsPool_popAABB);
    java_register_method("GDPhysicsPool", "popAABBArray", (void*) GDPhysicsPool_popAABBArray);
    java_register_method("GDPhysicsPool", "popAABBArray(int|)", (void*) GDPhysicsPool_popAABBArray);
    java_register_method("GDPhysicsPool", "popAABBArray@2", (void*) GDPhysicsPool_popAABBArray);
    java_register_method("GDPhysicsPool", "pushAABB", (void*) GDPhysicsPool_pushAABB);
    java_register_method("GDPhysicsPool", "pushAABB(int|)", (void*) GDPhysicsPool_pushAABB);
    java_register_method("GDPhysicsPool", "pushAABB@2", (void*) GDPhysicsPool_pushAABB);
    java_register_method("GDPhysicsPool", "getCollision", (void*) GDPhysicsPool_getCollision);
    java_register_method("GDPhysicsPool", "getCollision()", (void*) GDPhysicsPool_getCollision);
    java_register_method("GDPhysicsPool", "getCollision@1", (void*) GDPhysicsPool_getCollision);
    java_register_method("GDPhysicsPool", "getTimeOfImpact", (void*) GDPhysicsPool_getTimeOfImpact);
    java_register_method("GDPhysicsPool", "getTimeOfImpact()", (void*) GDPhysicsPool_getTimeOfImpact);
    java_register_method("GDPhysicsPool", "getTimeOfImpact@1", (void*) GDPhysicsPool_getTimeOfImpact);
    java_register_method("GDPhysicsPool", "getDistance", (void*) GDPhysicsPool_getDistance);
    java_register_method("GDPhysicsPool", "getDistance()", (void*) GDPhysicsPool_getDistance);
    java_register_method("GDPhysicsPool", "getDistance@1", (void*) GDPhysicsPool_getDistance);
    java_register_method("GDPhysicsPool", "getFloatArray", (void*) GDPhysicsPool_getFloatArray);
    java_register_method("GDPhysicsPool", "getFloatArray(int|)", (void*) GDPhysicsPool_getFloatArray);
    java_register_method("GDPhysicsPool", "getFloatArray@2", (void*) GDPhysicsPool_getFloatArray);
    java_register_method("GDPhysicsPool", "getIntArray", (void*) GDPhysicsPool_getIntArray);
    java_register_method("GDPhysicsPool", "getIntArray(int|)", (void*) GDPhysicsPool_getIntArray);
    java_register_method("GDPhysicsPool", "getIntArray@2", (void*) GDPhysicsPool_getIntArray);
    java_register_method("GDPhysicsPool", "getVec2Array", (void*) GDPhysicsPool_getVec2Array);
    java_register_method("GDPhysicsPool", "getVec2Array(int|)", (void*) GDPhysicsPool_getVec2Array);
    java_register_method("GDPhysicsPool", "getVec2Array@2", (void*) GDPhysicsPool_getVec2Array);
    registered = true;
}

static void GDPhysicsPool_initFields(GDPhysicsPool* this) {
    J_S(J_SET(this->pool, J_X(DefaultWorldPool_new(J_LS(World_staticInit(), World_WORLD_POOL_SIZE), J_LS(World_staticInit(), World_WORLD_POOL_CONTAINER_SIZE)))));
    J_S(J_SET(this->rotationStack, J_X(ArrayList_new())));
    J_S(J_SET(this->vectorStack, J_X(ArrayList_new())));
    
    
}

void GDPhysicsPool_init(GDPhysicsPool* this) {
    GDPhysicsPool_register();
    GDPhysicsPool_staticInit();
    GDPhysicsPool_initFields(this);
}

GDPhysicsPool* GDPhysicsPool_new(void) {
    GDPhysicsPool* this = JAVA_NEW(GDPhysicsPool);
    GDPhysicsPool_init(this);
    return this;
}


void GDPhysicsPool_step(GDPhysicsPool* this, World* world, float seconds, int32_t velocityIterations, int32_t positionIterations) {
        int32_t startRotations = J_X(J_F(this->rotations));
        int32_t startVectors = J_X(J_F(this->vectors));
        J_S(({ void* c23_receiver = (void*) (world); ((typeof(&World_step)) java_virtual_method(c23_receiver, "step", "step(float|int|int|)", (void*) &World_step))(c23_receiver, seconds, velocityIterations, positionIterations); }));
        if (J_X(J_F(this->rotations) > startRotations)) {
            J_S(((typeof(&GDPhysicsPool_pushRot)) java_virtual_method(this, "pushRot", "pushRot(int|)", (void*) &GDPhysicsPool_pushRot))(this, J_X(J_F(this->rotations) - startRotations)));
        }
        if (J_X(J_F(this->vectors) > startVectors)) {
            J_S(((typeof(&GDPhysicsPool_pushVec2)) java_virtual_method(this, "pushVec2", "pushVec2(int|)", (void*) &GDPhysicsPool_pushVec2))(this, J_X(J_F(this->vectors) - startVectors)));
        }
}


Rot* GDPhysicsPool_popRot(GDPhysicsPool* this) {
        if (J_X(({ auto jo1 = J_X(J_F(this->rotations)); (bool) (jo1 == J_X(ArrayList_size(J_F(this->rotationStack)))); }))) {
            J_S(ArrayList_add(J_F(this->rotationStack), J_X(Rot_new())));
        }
        return J_X(J_X(ArrayList_get(J_F(this->rotationStack), this->rotations++)));
}


void GDPhysicsPool_pushRot(GDPhysicsPool* this, int32_t count) {
        if (J_X(count < 0 || J_X(count > J_F(this->rotations)))) {
            java_throw(J_X(java_exception_new("IllegalArgumentException", "Rotation pool underflow")));
        }
        this->rotations -= count;
}


Vec2* GDPhysicsPool_popVec2(GDPhysicsPool* this) {
        if (J_X(({ auto jo1 = J_X(J_F(this->vectors)); (bool) (jo1 == J_X(ArrayList_size(J_F(this->vectorStack)))); }))) {
            J_S(ArrayList_add(J_F(this->vectorStack), J_X(Vec2_new())));
        }
        return J_X(J_X(ArrayList_get(J_F(this->vectorStack), this->vectors++)));
}


Vec2** GDPhysicsPool_popVec2Array(GDPhysicsPool* this, int32_t count) {
        J_VAR(Vec2**, values, J_X(JAVA_ARRAY_NEW(Vec2*, count)));
        for (int32_t index = 0; index < count; index++) {
            J_S(J_SET((*JAVA_AT(values, index)), J_X(((typeof(&GDPhysicsPool_popVec2)) java_virtual_method(this, "popVec2", "popVec2()", (void*) &GDPhysicsPool_popVec2))(this))));
        }
        return J_X(values);
}


void GDPhysicsPool_pushVec2(GDPhysicsPool* this, int32_t count) {
        if (J_X(count < 0 || J_X(count > J_F(this->vectors)))) {
            java_throw(J_X(java_exception_new("IllegalArgumentException", "Vector pool underflow")));
        }
        this->vectors -= count;
}


IDynamicStack* GDPhysicsPool_getPolyContactStack(GDPhysicsPool* this) {
        return J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->pool)); ((typeof(&DefaultWorldPool_getPolyContactStack)) java_virtual_method(c23_receiver, "getPolyContactStack", "getPolyContactStack()", (void*) &DefaultWorldPool_getPolyContactStack))(c23_receiver); })));
}


IDynamicStack* GDPhysicsPool_getCircleContactStack(GDPhysicsPool* this) {
        return J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->pool)); ((typeof(&DefaultWorldPool_getCircleContactStack)) java_virtual_method(c23_receiver, "getCircleContactStack", "getCircleContactStack()", (void*) &DefaultWorldPool_getCircleContactStack))(c23_receiver); })));
}


IDynamicStack* GDPhysicsPool_getPolyCircleContactStack(GDPhysicsPool* this) {
        return J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->pool)); ((typeof(&DefaultWorldPool_getPolyCircleContactStack)) java_virtual_method(c23_receiver, "getPolyCircleContactStack", "getPolyCircleContactStack()", (void*) &DefaultWorldPool_getPolyCircleContactStack))(c23_receiver); })));
}


IDynamicStack* GDPhysicsPool_getEdgeCircleContactStack(GDPhysicsPool* this) {
        return J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->pool)); ((typeof(&DefaultWorldPool_getEdgeCircleContactStack)) java_virtual_method(c23_receiver, "getEdgeCircleContactStack", "getEdgeCircleContactStack()", (void*) &DefaultWorldPool_getEdgeCircleContactStack))(c23_receiver); })));
}


IDynamicStack* GDPhysicsPool_getEdgePolyContactStack(GDPhysicsPool* this) {
        return J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->pool)); ((typeof(&DefaultWorldPool_getEdgePolyContactStack)) java_virtual_method(c23_receiver, "getEdgePolyContactStack", "getEdgePolyContactStack()", (void*) &DefaultWorldPool_getEdgePolyContactStack))(c23_receiver); })));
}


IDynamicStack* GDPhysicsPool_getChainCircleContactStack(GDPhysicsPool* this) {
        return J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->pool)); ((typeof(&DefaultWorldPool_getChainCircleContactStack)) java_virtual_method(c23_receiver, "getChainCircleContactStack", "getChainCircleContactStack()", (void*) &DefaultWorldPool_getChainCircleContactStack))(c23_receiver); })));
}


IDynamicStack* GDPhysicsPool_getChainPolyContactStack(GDPhysicsPool* this) {
        return J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->pool)); ((typeof(&DefaultWorldPool_getChainPolyContactStack)) java_virtual_method(c23_receiver, "getChainPolyContactStack", "getChainPolyContactStack()", (void*) &DefaultWorldPool_getChainPolyContactStack))(c23_receiver); })));
}


Vec3* GDPhysicsPool_popVec3(GDPhysicsPool* this) {
        return J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->pool)); ((typeof(&DefaultWorldPool_popVec3)) java_virtual_method(c23_receiver, "popVec3", "popVec3()", (void*) &DefaultWorldPool_popVec3))(c23_receiver); })));
}


Vec3** GDPhysicsPool_popVec3Array(GDPhysicsPool* this, int32_t count) {
        return J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->pool)); ((typeof(&DefaultWorldPool_popVec3Array)) java_virtual_method(c23_receiver, "popVec3Array", "popVec3Array(int|)", (void*) &DefaultWorldPool_popVec3Array))(c23_receiver, count); })));
}


void GDPhysicsPool_pushVec3(GDPhysicsPool* this, int32_t count) {
        J_S(({ void* c23_receiver = (void*) (J_F(this->pool)); ((typeof(&DefaultWorldPool_pushVec3)) java_virtual_method(c23_receiver, "pushVec3", "pushVec3(int|)", (void*) &DefaultWorldPool_pushVec3))(c23_receiver, count); }));
}


Mat22* GDPhysicsPool_popMat22(GDPhysicsPool* this) {
        return J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->pool)); ((typeof(&DefaultWorldPool_popMat22)) java_virtual_method(c23_receiver, "popMat22", "popMat22()", (void*) &DefaultWorldPool_popMat22))(c23_receiver); })));
}


Mat22** GDPhysicsPool_popMat22Array(GDPhysicsPool* this, int32_t count) {
        return J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->pool)); ((typeof(&DefaultWorldPool_popMat22Array)) java_virtual_method(c23_receiver, "popMat22Array", "popMat22Array(int|)", (void*) &DefaultWorldPool_popMat22Array))(c23_receiver, count); })));
}


void GDPhysicsPool_pushMat22(GDPhysicsPool* this, int32_t count) {
        J_S(({ void* c23_receiver = (void*) (J_F(this->pool)); ((typeof(&DefaultWorldPool_pushMat22)) java_virtual_method(c23_receiver, "pushMat22", "pushMat22(int|)", (void*) &DefaultWorldPool_pushMat22))(c23_receiver, count); }));
}


Mat33* GDPhysicsPool_popMat33(GDPhysicsPool* this) {
        return J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->pool)); ((typeof(&DefaultWorldPool_popMat33)) java_virtual_method(c23_receiver, "popMat33", "popMat33()", (void*) &DefaultWorldPool_popMat33))(c23_receiver); })));
}


void GDPhysicsPool_pushMat33(GDPhysicsPool* this, int32_t count) {
        J_S(({ void* c23_receiver = (void*) (J_F(this->pool)); ((typeof(&DefaultWorldPool_pushMat33)) java_virtual_method(c23_receiver, "pushMat33", "pushMat33(int|)", (void*) &DefaultWorldPool_pushMat33))(c23_receiver, count); }));
}


AABB* GDPhysicsPool_popAABB(GDPhysicsPool* this) {
        return J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->pool)); ((typeof(&DefaultWorldPool_popAABB)) java_virtual_method(c23_receiver, "popAABB", "popAABB()", (void*) &DefaultWorldPool_popAABB))(c23_receiver); })));
}


AABB** GDPhysicsPool_popAABBArray(GDPhysicsPool* this, int32_t count) {
        return J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->pool)); ((typeof(&DefaultWorldPool_popAABBArray)) java_virtual_method(c23_receiver, "popAABBArray", "popAABBArray(int|)", (void*) &DefaultWorldPool_popAABBArray))(c23_receiver, count); })));
}


void GDPhysicsPool_pushAABB(GDPhysicsPool* this, int32_t count) {
        J_S(({ void* c23_receiver = (void*) (J_F(this->pool)); ((typeof(&DefaultWorldPool_pushAABB)) java_virtual_method(c23_receiver, "pushAABB", "pushAABB(int|)", (void*) &DefaultWorldPool_pushAABB))(c23_receiver, count); }));
}


Collision* GDPhysicsPool_getCollision(GDPhysicsPool* this) {
        return J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->pool)); ((typeof(&DefaultWorldPool_getCollision)) java_virtual_method(c23_receiver, "getCollision", "getCollision()", (void*) &DefaultWorldPool_getCollision))(c23_receiver); })));
}


TimeOfImpact* GDPhysicsPool_getTimeOfImpact(GDPhysicsPool* this) {
        return J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->pool)); ((typeof(&DefaultWorldPool_getTimeOfImpact)) java_virtual_method(c23_receiver, "getTimeOfImpact", "getTimeOfImpact()", (void*) &DefaultWorldPool_getTimeOfImpact))(c23_receiver); })));
}


Distance* GDPhysicsPool_getDistance(GDPhysicsPool* this) {
        return J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->pool)); ((typeof(&DefaultWorldPool_getDistance)) java_virtual_method(c23_receiver, "getDistance", "getDistance()", (void*) &DefaultWorldPool_getDistance))(c23_receiver); })));
}


float* GDPhysicsPool_getFloatArray(GDPhysicsPool* this, int32_t count) {
        return J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->pool)); ((typeof(&DefaultWorldPool_getFloatArray)) java_virtual_method(c23_receiver, "getFloatArray", "getFloatArray(int|)", (void*) &DefaultWorldPool_getFloatArray))(c23_receiver, count); })));
}


int32_t* GDPhysicsPool_getIntArray(GDPhysicsPool* this, int32_t count) {
        return J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->pool)); ((typeof(&DefaultWorldPool_getIntArray)) java_virtual_method(c23_receiver, "getIntArray", "getIntArray(int|)", (void*) &DefaultWorldPool_getIntArray))(c23_receiver, count); })));
}


Vec2** GDPhysicsPool_getVec2Array(GDPhysicsPool* this, int32_t count) {
        return J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->pool)); ((typeof(&DefaultWorldPool_getVec2Array)) java_virtual_method(c23_receiver, "getVec2Array", "getVec2Array(int|)", (void*) &DefaultWorldPool_getVec2Array))(c23_receiver, count); })));
}

