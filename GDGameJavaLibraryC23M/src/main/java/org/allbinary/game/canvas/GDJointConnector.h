#ifndef ORG_ALLBINARY_GAME_CANVAS_GDJOINTCONNECTOR_H
#define ORG_ALLBINARY_GAME_CANVAS_GDJOINTCONNECTOR_H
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
typedef struct GDPhysicsJoints GDPhysicsJoints;
typedef struct GDGameLayer GDGameLayer;
typedef struct GDObject GDObject;
typedef struct BasicArrayList BasicArrayList;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "java/util/ArrayList.h"
#include "java/lang/Integer.h"
#include "java/lang/Double.h"
#include "java/lang/Boolean.h"
#pragma pop_macro("C23_STRUCT_ONLY")

// Converts the JointConnector extension's marker sprites into Physics2 constraints. 
typedef struct GDJointConnector GDJointConnector;
struct GDJointConnector {
    int32_t joint;
    double distance;
    double frequency;
    double damping;
    double breakingForce;
    bool motor;
    double speed;
    double torque;
    bool limits;
    double lower;
    double upper;
};
extern const JavaRefs GDJointConnector_refs;


GDJointConnector* GDJointConnector_new(void);
void GDJointConnector_init(GDJointConnector* this);
#define GDJointConnector_new0 GDJointConnector_new
#define GDJointConnector_init0 GDJointConnector_init

void GDJointConnector_configure(GDJointConnector* this, double distance, double frequency, double damping, double breakingForce, bool motor, double speed, double torque, bool limits, double lower, double upper);

bool GDJointConnector_contains(GDObject* area, GDObject* point);





bool GDJointConnector_execute(GDInstruction* data, const char* type, GDGameLayer** picked, int32_t index);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDJointConnector_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDJointConnector_register(void);


#endif // ORG_ALLBINARY_GAME_CANVAS_GDJOINTCONNECTOR_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_CANVAS_GDJOINTCONNECTOR_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_CANVAS_GDJOINTCONNECTOR_H_AFTER_STRUCT

#include "java/util/ArrayList.h"
#include "java/lang/Integer.h"
#include "java/lang/Double.h"
#include "java/lang/Boolean.h"



#endif // ORG_ALLBINARY_GAME_CANVAS_GDJOINTCONNECTOR_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
