#ifndef ORG_ALLBINARY_GAME_CANVAS_GDHEDGEHOGMOTION_H
#define ORG_ALLBINARY_GAME_CANVAS_GDHEDGEHOGMOTION_H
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
typedef struct GDInstructionState GDInstructionState;
typedef struct GDGameLayer GDGameLayer;
typedef struct GDObject GDObject;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "java/util/ArrayList.h"
#include "java/util/IdentityHashMap.h"
#include "java/lang/Integer.h"
#include "java/lang/Double.h"
#pragma pop_macro("C23_STRUCT_ONLY")

// Fixed-step ground and air motion on a Tiled polygon profile. 
typedef struct GDHedgehogMotion_Body GDHedgehogMotion_Body;
typedef struct GDHedgehogMotion_Profile GDHedgehogMotion_Profile;
typedef struct GDHedgehogMotion GDHedgehogMotion;
struct GDHedgehogMotion {
    IdentityHashMap* bodies;
};
extern const JavaRefs GDHedgehogMotion_refs;


GDHedgehogMotion* GDHedgehogMotion_new(void);
void GDHedgehogMotion_init(GDHedgehogMotion* this);
#define GDHedgehogMotion_new0 GDHedgehogMotion_new
#define GDHedgehogMotion_init0 GDHedgehogMotion_init


void GDHedgehogMotion_reset(GDHedgehogMotion* this);

void GDHedgehogMotion_control(GDHedgehogMotion* this, GDGameLayer* layer, const char* control);


void GDHedgehogMotion_step(GDHedgehogMotion* this, GDGameLayer* layer, GDInstructionState* state, GDHedgehogMotion_Profile* profile, int64_t milliseconds, const char* name, bool controls, double gravity, double jump, double maxSpeed, double fallLimit, double acceleration, double airAcceleration, double friction, double braking, double jumpReducer, double originToFoot, double sensor);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDHedgehogMotion_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDHedgehogMotion_register(void);
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDHedgehogMotion_Profile GDHedgehogMotion_Profile;
struct GDHedgehogMotion_Profile {
    ArrayList* edges;
};
extern const JavaRefs GDHedgehogMotion_Profile_refs;


GDHedgehogMotion_Profile* GDHedgehogMotion_Profile_new(const char* encoded);
    
void GDHedgehogMotion_Profile_init(GDHedgehogMotion_Profile* this, const char* encoded);
    
#define GDHedgehogMotion_Profile_new1 GDHedgehogMotion_Profile_new
#define GDHedgehogMotion_Profile_init1 GDHedgehogMotion_Profile_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDHedgehogMotion_Profile_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDHedgehogMotion_Profile_register(void);


#endif // ORG_ALLBINARY_GAME_CANVAS_GDHEDGEHOGMOTION_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_CANVAS_GDHEDGEHOGMOTION_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_CANVAS_GDHEDGEHOGMOTION_H_AFTER_STRUCT

#include "java/util/ArrayList.h"
#include "java/util/IdentityHashMap.h"
#include "java/lang/Integer.h"
#include "java/lang/Double.h"

#if __has_include("org/allbinary/game/layer/GDGameLayer.h")
#include "org/allbinary/game/layer/GDGameLayer.h"
#endif


#endif // ORG_ALLBINARY_GAME_CANVAS_GDHEDGEHOGMOTION_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
