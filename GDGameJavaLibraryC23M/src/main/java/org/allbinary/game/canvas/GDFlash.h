#ifndef ORG_ALLBINARY_GAME_CANVAS_GDFLASH_H
#define ORG_ALLBINARY_GAME_CANVAS_GDFLASH_H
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
typedef struct BasicColor BasicColor;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "java/lang/Boolean.h"
#pragma pop_macro("C23_STRUCT_ONLY")

// One running flash per behavior and object, advanced in layer time. 
typedef struct GDFlash GDFlash;
struct GDFlash {
    const char* kind;
    double halfPeriod;
    int64_t elapsed;
    int64_t duration;
    bool running;
    bool original;
    float opacity;
    double target;
    BasicColor* color;
    BasicColor* tint;
    const char* effect;
};
extern const JavaRefs GDFlash_refs;


GDFlash* GDFlash_new(const char* kind, double period);

void GDFlash_init(GDFlash* this, const char* kind, double period);

bool GDFlash_running(GDFlash* this);

double GDFlash_period1(GDFlash* this);

void GDFlash_period2(GDFlash* this, double seconds);

void GDFlash_start(GDFlash* this, GDGameLayer* layer, GDInstructionState* state, double seconds, BasicColor* tint, double target, const char* effect);

void GDFlash_stop(GDFlash* this, GDGameLayer* layer, GDInstructionState* state);

void GDFlash_step(GDFlash* this, GDGameLayer* layer, GDInstructionState* state, int64_t delta);

#define GDFlash_period(...) JAVA_OVERLOADED(GDFlash_period, __VA_ARGS__)
#define GDFlash_new2 GDFlash_new
#define GDFlash_init2 GDFlash_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDFlash_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDFlash_register(void);


#endif // ORG_ALLBINARY_GAME_CANVAS_GDFLASH_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_CANVAS_GDFLASH_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_CANVAS_GDFLASH_H_AFTER_STRUCT

#include "java/lang/Boolean.h"

#if __has_include("org/allbinary/graphics/color/BasicColor.h")
#include "org/allbinary/graphics/color/BasicColor.h"
#endif


#endif // ORG_ALLBINARY_GAME_CANVAS_GDFLASH_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
