#ifndef ORG_ALLBINARY_GAME_CANVAS_GDPHYSICSJOINTS_H
#define ORG_ALLBINARY_GAME_CANVAS_GDPHYSICSJOINTS_H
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
typedef struct GDInstruction GDInstruction;
typedef struct Vec2 Vec2;
typedef struct Body Body;
typedef struct DistanceJointDef DistanceJointDef;
typedef struct FrictionJointDef FrictionJointDef;
typedef struct JointDef JointDef;
typedef struct PrismaticJointDef PrismaticJointDef;
typedef struct PulleyJointDef PulleyJointDef;
typedef struct RevoluteJointDef RevoluteJointDef;
typedef struct RopeJointDef RopeJointDef;
typedef struct WeldJointDef WeldJointDef;
typedef struct WheelJointDef WheelJointDef;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "java/lang/Boolean.h"
#pragma pop_macro("C23_STRUCT_ONLY")

// Build a constraint from the two independent world-space anchors supplied by Physics2. 
typedef struct GDPhysicsJoints GDPhysicsJoints;
struct GDPhysicsJoints {
    char unused;
};
extern const JavaRefs GDPhysicsJoints_refs;


GDPhysicsJoints* GDPhysicsJoints_new(void);

void GDPhysicsJoints_init(GDPhysicsJoints* this);

bool GDPhysicsJoints_enabled(const char* value);




JointDef* GDPhysicsJoints_create(const char* type, Body* a, Body* b, GDInstruction* data, float scale);
#define GDPhysicsJoints_new0 GDPhysicsJoints_new
#define GDPhysicsJoints_init0 GDPhysicsJoints_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDPhysicsJoints_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDPhysicsJoints_register(void);


#endif // ORG_ALLBINARY_GAME_CANVAS_GDPHYSICSJOINTS_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_CANVAS_GDPHYSICSJOINTS_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_CANVAS_GDPHYSICSJOINTS_H_AFTER_STRUCT

#include "java/lang/Boolean.h"


#if __has_include("org/jbox2d/dynamics/joints/JointDef.h")
#include "org/jbox2d/dynamics/joints/JointDef.h"
#endif

#endif // ORG_ALLBINARY_GAME_CANVAS_GDPHYSICSJOINTS_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
