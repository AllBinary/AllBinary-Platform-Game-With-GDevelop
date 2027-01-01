#ifndef ORG_ALLBINARY_GAME_LAYER_GDRECTANGLEPATH_H
#define ORG_ALLBINARY_GAME_LAYER_GDRECTANGLEPATH_H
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
typedef struct GDGameLayer GDGameLayer;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#pragma pop_macro("C23_STRUCT_ONLY")

// Clockwise phase follows the four edge durations, with a movable origin. 
typedef struct GDRectanglePath GDRectanglePath;
struct GDRectanglePath {
    double left;
    double right;
    double top;
    double bottom;
    double horizontal;
    double vertical;
    double progress;
    const char* easing;
    int32_t previousX;
    int32_t previousY;
    bool clockwise;
};
extern const JavaRefs GDRectanglePath_refs;

extern GDRectanglePath* GDRectanglePath_EMPTY;

GDRectanglePath* GDRectanglePath_new(void);

void GDRectanglePath_init(GDRectanglePath* this);

GDRectanglePath* GDRectanglePath_new8(GDGameLayer* layer, double width, double height, double horizontal, double vertical, bool clockwise, const char* corner, const char* easing);
void GDRectanglePath_init8(GDRectanglePath* this, GDGameLayer* layer, double width, double height, double horizontal, double vertical, bool clockwise, const char* corner, const char* easing);


void GDRectanglePath_nearestCorner(GDRectanglePath* this, double x, double y);

void GDRectanglePath_corner(GDRectanglePath* this, const char* corner);


bool GDRectanglePath_matches(GDRectanglePath* this, const char* condition);

double GDRectanglePath_value(GDRectanglePath* this, const char* property);

void GDRectanglePath_toggle(GDRectanglePath* this);

void GDRectanglePath_set(GDRectanglePath* this, const char* property, double value);


void GDRectanglePath_step(GDRectanglePath* this, GDGameLayer* layer, int64_t millis);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDRectanglePath_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDRectanglePath_register(void);


#endif // ORG_ALLBINARY_GAME_LAYER_GDRECTANGLEPATH_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_LAYER_GDRECTANGLEPATH_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_LAYER_GDRECTANGLEPATH_H_AFTER_STRUCT




#endif // ORG_ALLBINARY_GAME_LAYER_GDRECTANGLEPATH_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
