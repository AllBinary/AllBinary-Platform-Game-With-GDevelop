#ifndef ORG_ALLBINARY_GAME_CANVAS_GDPHYSICSPOOL_H
#define ORG_ALLBINARY_GAME_CANVAS_GDPHYSICSPOOL_H
// Generated Code Do Not Modify
// package org.allbinary.game.canvas

#include <ctype.h>
#include <math.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <strings.h>
#include "allbinary_java.h"
typedef struct AABB AABB;
typedef struct Collision Collision;
typedef struct Distance Distance;
typedef struct TimeOfImpact TimeOfImpact;
typedef struct Mat22 Mat22;
typedef struct Mat33 Mat33;
typedef struct Rot Rot;
typedef struct Vec2 Vec2;
typedef struct Vec3 Vec3;
typedef struct World World;
typedef struct Contact Contact;
typedef struct IDynamicStack IDynamicStack;
typedef struct IWorldPool IWorldPool;
typedef struct DefaultWorldPool DefaultWorldPool;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "java/util/ArrayList.h"
#include "org/jbox2d/pooling/IWorldPool.h"
#pragma pop_macro("C23_STRUCT_ONLY")

// Keep solver scratch objects scoped to one Box2D step. 
typedef struct GDPhysicsPool GDPhysicsPool;
struct GDPhysicsPool {
    IWorldPool IWorldPool_interface;
    DefaultWorldPool* pool;
    ArrayList* rotationStack;
    ArrayList* vectorStack;
    int32_t rotations;
    int32_t vectors;
};
extern const JavaRefs GDPhysicsPool_refs;


GDPhysicsPool* GDPhysicsPool_new(void);
void GDPhysicsPool_init(GDPhysicsPool* this);
#define GDPhysicsPool_new0 GDPhysicsPool_new
#define GDPhysicsPool_init0 GDPhysicsPool_init

void GDPhysicsPool_step(GDPhysicsPool* this, World* world, float seconds, int32_t velocityIterations, int32_t positionIterations);

Rot* GDPhysicsPool_popRot(GDPhysicsPool* this);

void GDPhysicsPool_pushRot(GDPhysicsPool* this, int32_t count);

Vec2* GDPhysicsPool_popVec2(GDPhysicsPool* this);

Vec2** GDPhysicsPool_popVec2Array(GDPhysicsPool* this, int32_t count);

void GDPhysicsPool_pushVec2(GDPhysicsPool* this, int32_t count);

IDynamicStack* GDPhysicsPool_getPolyContactStack(GDPhysicsPool* this);

IDynamicStack* GDPhysicsPool_getCircleContactStack(GDPhysicsPool* this);

IDynamicStack* GDPhysicsPool_getPolyCircleContactStack(GDPhysicsPool* this);

IDynamicStack* GDPhysicsPool_getEdgeCircleContactStack(GDPhysicsPool* this);

IDynamicStack* GDPhysicsPool_getEdgePolyContactStack(GDPhysicsPool* this);

IDynamicStack* GDPhysicsPool_getChainCircleContactStack(GDPhysicsPool* this);

IDynamicStack* GDPhysicsPool_getChainPolyContactStack(GDPhysicsPool* this);

Vec3* GDPhysicsPool_popVec3(GDPhysicsPool* this);

Vec3** GDPhysicsPool_popVec3Array(GDPhysicsPool* this, int32_t count);

void GDPhysicsPool_pushVec3(GDPhysicsPool* this, int32_t count);

Mat22* GDPhysicsPool_popMat22(GDPhysicsPool* this);

Mat22** GDPhysicsPool_popMat22Array(GDPhysicsPool* this, int32_t count);

void GDPhysicsPool_pushMat22(GDPhysicsPool* this, int32_t count);

Mat33* GDPhysicsPool_popMat33(GDPhysicsPool* this);

void GDPhysicsPool_pushMat33(GDPhysicsPool* this, int32_t count);

AABB* GDPhysicsPool_popAABB(GDPhysicsPool* this);

AABB** GDPhysicsPool_popAABBArray(GDPhysicsPool* this, int32_t count);

void GDPhysicsPool_pushAABB(GDPhysicsPool* this, int32_t count);

Collision* GDPhysicsPool_getCollision(GDPhysicsPool* this);

TimeOfImpact* GDPhysicsPool_getTimeOfImpact(GDPhysicsPool* this);

Distance* GDPhysicsPool_getDistance(GDPhysicsPool* this);

float* GDPhysicsPool_getFloatArray(GDPhysicsPool* this, int32_t count);

int32_t* GDPhysicsPool_getIntArray(GDPhysicsPool* this, int32_t count);

Vec2** GDPhysicsPool_getVec2Array(GDPhysicsPool* this, int32_t count);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDPhysicsPool_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDPhysicsPool_register(void);


#endif // ORG_ALLBINARY_GAME_CANVAS_GDPHYSICSPOOL_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_CANVAS_GDPHYSICSPOOL_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_CANVAS_GDPHYSICSPOOL_H_AFTER_STRUCT

#include "java/util/ArrayList.h"
#include "org/jbox2d/pooling/IWorldPool.h"

#if __has_include("org/jbox2d/common/Rot.h")
#include "org/jbox2d/common/Rot.h"
#endif
#if __has_include("org/jbox2d/common/Vec2.h")
#include "org/jbox2d/common/Vec2.h"
#endif
#if __has_include("org/jbox2d/pooling/normal/DefaultWorldPool.h")
#include "org/jbox2d/pooling/normal/DefaultWorldPool.h"
#endif

#if __has_include("org/jbox2d/collision/AABB.h")
#include "org/jbox2d/collision/AABB.h"
#endif
#if __has_include("org/jbox2d/collision/Collision.h")
#include "org/jbox2d/collision/Collision.h"
#endif
#if __has_include("org/jbox2d/collision/Distance.h")
#include "org/jbox2d/collision/Distance.h"
#endif
#if __has_include("org/jbox2d/collision/TimeOfImpact.h")
#include "org/jbox2d/collision/TimeOfImpact.h"
#endif
#if __has_include("org/jbox2d/common/Mat22.h")
#include "org/jbox2d/common/Mat22.h"
#endif
#if __has_include("org/jbox2d/common/Mat33.h")
#include "org/jbox2d/common/Mat33.h"
#endif
#if __has_include("org/jbox2d/common/Rot.h")
#include "org/jbox2d/common/Rot.h"
#endif
#if __has_include("org/jbox2d/common/Vec2.h")
#include "org/jbox2d/common/Vec2.h"
#endif
#if __has_include("org/jbox2d/common/Vec3.h")
#include "org/jbox2d/common/Vec3.h"
#endif
#if __has_include("org/jbox2d/pooling/IDynamicStack.h")
#include "org/jbox2d/pooling/IDynamicStack.h"
#endif

#endif // ORG_ALLBINARY_GAME_CANVAS_GDPHYSICSPOOL_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
