#ifndef ORG_ALLBINARY_GAME_CANVAS_GDABSORBUS_H
#define ORG_ALLBINARY_GAME_CANVAS_GDABSORBUS_H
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
typedef struct GDPhysicsWorld GDPhysicsWorld;
typedef struct GDInstruction GDInstruction;
typedef struct GDGameLayer GDGameLayer;
typedef struct GDObject GDObject;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "java/util/ArrayList.h"
#pragma pop_macro("C23_STRUCT_ONLY")

// Native implementation of the supplied Absorbus event functions. 
typedef struct GDAbsorbus GDAbsorbus;
struct GDAbsorbus {
    char unused;
};
extern const JavaRefs GDAbsorbus_refs;


GDAbsorbus* GDAbsorbus_new(void);

void GDAbsorbus_init(GDAbsorbus* this);


bool GDAbsorbus_execute(GDInstruction* data, const char* action, GDGameLayer** picked, int32_t sourceSlot, int32_t targetSlot);


#define GDAbsorbus_new0 GDAbsorbus_new
#define GDAbsorbus_init0 GDAbsorbus_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDAbsorbus_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDAbsorbus_register(void);


#endif // ORG_ALLBINARY_GAME_CANVAS_GDABSORBUS_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_CANVAS_GDABSORBUS_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_CANVAS_GDABSORBUS_H_AFTER_STRUCT

#include "java/util/ArrayList.h"



#endif // ORG_ALLBINARY_GAME_CANVAS_GDABSORBUS_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
