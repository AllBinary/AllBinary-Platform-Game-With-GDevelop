#ifndef ORG_ALLBINARY_GAME_CANVAS_GDFLASHTRANSITION_H
#define ORG_ALLBINARY_GAME_CANVAS_GDFLASHTRANSITION_H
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
typedef struct Graphics Graphics;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "java/util/Arrays.h"
#pragma pop_macro("C23_STRUCT_ONLY")

// The FlashTransitionPainter object paints in camera space even if its origin is off screen. 
typedef struct GDFlashTransition GDFlashTransition;
struct GDFlashTransition {
    GDInstructionState* clock;
    int64_t start;
    int64_t duration;
    int32_t color;
    int32_t opacity;
    const char* type;
    const char* direction;
    int32_t* row;
};
extern const JavaRefs GDFlashTransition_refs;

extern GDFlashTransition** GDFlashTransition_NONE;

GDFlashTransition* GDFlashTransition_new(GDInstructionState* clock, int32_t color, double seconds, const char* type, const char* direction, int32_t opacity);

void GDFlashTransition_init(GDFlashTransition* this, GDInstructionState* clock, int32_t color, double seconds, const char* type, const char* direction, int32_t opacity);

bool GDFlashTransition_ended(GDFlashTransition* this);

double GDFlashTransition_progress(GDFlashTransition* this);

void GDFlashTransition_paint(GDFlashTransition* this, Graphics* graphics);
#define GDFlashTransition_new6 GDFlashTransition_new
#define GDFlashTransition_init6 GDFlashTransition_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDFlashTransition_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDFlashTransition_register(void);


#endif // ORG_ALLBINARY_GAME_CANVAS_GDFLASHTRANSITION_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_CANVAS_GDFLASHTRANSITION_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_CANVAS_GDFLASHTRANSITION_H_AFTER_STRUCT

#include "java/util/Arrays.h"

#if __has_include("org/allbinary/game/canvas/GDInstructionState.h")
#include "org/allbinary/game/canvas/GDInstructionState.h"
#endif


#endif // ORG_ALLBINARY_GAME_CANVAS_GDFLASHTRANSITION_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
