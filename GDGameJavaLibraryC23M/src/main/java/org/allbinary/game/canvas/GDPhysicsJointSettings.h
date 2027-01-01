#ifndef ORG_ALLBINARY_GAME_CANVAS_GDPHYSICSJOINTSETTINGS_H
#define ORG_ALLBINARY_GAME_CANVAS_GDPHYSICSJOINTSETTINGS_H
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
typedef struct Vec2 Vec2;
typedef struct Joint Joint;
typedef struct DistanceJoint DistanceJoint;
typedef struct FrictionJoint FrictionJoint;
typedef struct GearJoint GearJoint;
typedef struct MouseJoint MouseJoint;
typedef struct PrismaticJoint PrismaticJoint;
typedef struct PulleyJoint PulleyJoint;
typedef struct RevoluteJoint RevoluteJoint;
typedef struct RopeJoint RopeJoint;
typedef struct WeldJoint WeldJoint;
typedef struct WheelJoint WheelJoint;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "java/util/HashMap.h"
#include "java/lang/Integer.h"
#include "java/lang/Double.h"
#pragma pop_macro("C23_STRUCT_ONLY")

// Property conversion between GDevelop pixels/degrees and JBox2D metres/radians. 
typedef struct GDPhysicsJointSettings GDPhysicsJointSettings;
struct GDPhysicsJointSettings {
    char unused;
};
extern const JavaRefs GDPhysicsJointSettings_refs;


GDPhysicsJointSettings* GDPhysicsJointSettings_new(void);
void GDPhysicsJointSettings_init(GDPhysicsJointSettings* this);
#define GDPhysicsJointSettings_new0 GDPhysicsJointSettings_new
#define GDPhysicsJointSettings_init0 GDPhysicsJointSettings_init



double GDPhysicsJointSettings_read(HashMap* joints, Joint* joint, const char* property, float scale, float inverseDt);

void GDPhysicsJointSettings_update(Joint* joint, const char* property, double value, float scale);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDPhysicsJointSettings_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDPhysicsJointSettings_register(void);


#endif // ORG_ALLBINARY_GAME_CANVAS_GDPHYSICSJOINTSETTINGS_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_CANVAS_GDPHYSICSJOINTSETTINGS_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_CANVAS_GDPHYSICSJOINTSETTINGS_H_AFTER_STRUCT

#include "java/util/HashMap.h"
#include "java/lang/Integer.h"
#include "java/lang/Double.h"



#endif // ORG_ALLBINARY_GAME_CANVAS_GDPHYSICSJOINTSETTINGS_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
