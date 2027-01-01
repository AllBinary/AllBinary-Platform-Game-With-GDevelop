#ifndef ORG_ALLBINARY_GAME_LAYER_GDBUTTONEFFECT_H
#define ORG_ALLBINARY_GAME_LAYER_GDBUTTONEFFECT_H
// Generated Code Do Not Modify
// package org.allbinary.game.layer

#include <ctype.h>
#include <math.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <strings.h>
#include "allbinary_java.h"
typedef struct GDRichText GDRichText;
typedef struct GDWorldImage GDWorldImage;
typedef struct GDGameLayer GDGameLayer;
typedef struct Graphics Graphics;
typedef struct Image Image;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "java/lang/Double.h"
#pragma pop_macro("C23_STRUCT_ONLY")

// State transitions for built-in sprite button effects with a single idle frame. 
typedef struct GDButtonEffect GDButtonEffect;
struct GDButtonEffect {
    const char* mode;
    const char* state;
    const char* target;
    const char* easing;
    int64_t start;
    int64_t duration;
    double from;
    double to;
    double value;
    int32_t color;
    int32_t fromColor;
    int32_t toColor;
    int32_t* source;
    int32_t* output;
    int32_t width;
    int32_t height;
    int32_t drawWidth;
    int32_t drawHeight;
    int32_t thickness;
    int32_t edge;
    bool outlined;
    int32_t* outline;
};
extern const JavaRefs GDButtonEffect_refs;

extern GDButtonEffect* GDButtonEffect_EMPTY;

GDButtonEffect* GDButtonEffect_new(void);

void GDButtonEffect_init(GDButtonEffect* this);

GDButtonEffect* GDButtonEffect_new4(const char* mode, const char* asset, int32_t thickness, const char* outline);
void GDButtonEffect_init4(GDButtonEffect* this, const char* mode, const char* asset, int32_t thickness, const char* outline);

const char* GDButtonEffect_target(GDButtonEffect* this);

double GDButtonEffect_value(GDButtonEffect* this);

int32_t GDButtonEffect_color(GDButtonEffect* this);


void GDButtonEffect_update(GDButtonEffect* this, GDGameLayer* layer, const char* next, const char* requested, int64_t now, const char* easing, int64_t millis);


bool GDButtonEffect_paint(GDButtonEffect* this, Graphics* graphics, int32_t x, int32_t y);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDButtonEffect_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDButtonEffect_register(void);


#endif // ORG_ALLBINARY_GAME_LAYER_GDBUTTONEFFECT_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_LAYER_GDBUTTONEFFECT_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_LAYER_GDBUTTONEFFECT_H_AFTER_STRUCT

#include "java/lang/Double.h"



#endif // ORG_ALLBINARY_GAME_LAYER_GDBUTTONEFFECT_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
