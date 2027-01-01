#ifndef ORG_ALLBINARY_GAME_CANVAS_GDOBJECTSPAWNER_H
#define ORG_ALLBINARY_GAME_CANVAS_GDOBJECTSPAWNER_H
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
typedef struct GDExtensionObjectList GDExtensionObjectList;
typedef struct GDGameLayer GDGameLayer;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "java/util/ArrayList.h"
#pragma pop_macro("C23_STRUCT_ONLY")

// Native periodic ObjectSpawner behavior. Capacity is lifetime remaining, maximum is concurrently alive. 
typedef struct GDObjectSpawner GDObjectSpawner;
struct GDObjectSpawner {
    ArrayList* children;
    int32_t maximum;
    int32_t offsetX;
    int32_t offsetY;
    int64_t last;
    bool full;
    bool unlimited;
    int32_t capacity;
    double period;
    bool spawned;
};
extern const JavaRefs GDObjectSpawner_refs;


GDObjectSpawner* GDObjectSpawner_new(void);
void GDObjectSpawner_init(GDObjectSpawner* this);
#define GDObjectSpawner_new0 GDObjectSpawner_new
#define GDObjectSpawner_init0 GDObjectSpawner_init

void GDObjectSpawner_configure(GDObjectSpawner* this, double period, int32_t capacity, int32_t maximum, int32_t offsetX, int32_t offsetY, bool unlimited);

int32_t GDObjectSpawner_capacity(GDObjectSpawner* this);

double GDObjectSpawner_period(GDObjectSpawner* this);

int32_t GDObjectSpawner_active(GDObjectSpawner* this);

void GDObjectSpawner_spawn(GDObjectSpawner* this, GDInstructionState* state, GDGameLayer* owner, GDExtensionObjectList* target);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDObjectSpawner_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDObjectSpawner_register(void);


#endif // ORG_ALLBINARY_GAME_CANVAS_GDOBJECTSPAWNER_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_CANVAS_GDOBJECTSPAWNER_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_CANVAS_GDOBJECTSPAWNER_H_AFTER_STRUCT

#include "java/util/ArrayList.h"

#if __has_include("org/allbinary/game/layer/GDGameLayer.h")
#include "org/allbinary/game/layer/GDGameLayer.h"
#endif


#endif // ORG_ALLBINARY_GAME_CANVAS_GDOBJECTSPAWNER_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
