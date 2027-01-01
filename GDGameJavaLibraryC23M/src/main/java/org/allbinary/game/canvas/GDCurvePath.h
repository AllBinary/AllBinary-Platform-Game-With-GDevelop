#ifndef ORG_ALLBINARY_GAME_CANVAS_GDCURVEPATH_H
#define ORG_ALLBINARY_GAME_CANVAS_GDCURVEPATH_H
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
typedef struct GDGameLayer GDGameLayer;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "java/util/ArrayList.h"
#include "java/util/HashMap.h"
#include "java/util/WeakHashMap.h"
#include "java/lang/Character.h"
#include "java/lang/Double.h"
#pragma pop_macro("C23_STRUCT_ONLY")

// Local cubic SVG tracks sampled by arc length for the SpeedPathMovement behavior. 
typedef struct GDCurvePath_Track GDCurvePath_Track;
typedef struct GDCurvePath_Motion GDCurvePath_Motion;
typedef struct GDCurvePath GDCurvePath;
struct GDCurvePath {
    HashMap* paths;
    WeakHashMap* motions;
};
extern const JavaRefs GDCurvePath_refs;


GDCurvePath* GDCurvePath_new(void);
void GDCurvePath_init(GDCurvePath* this);
#define GDCurvePath_new0 GDCurvePath_new
#define GDCurvePath_init0 GDCurvePath_init

void GDCurvePath_create(GDCurvePath* this, const char* name, const char* svg);

double GDCurvePath_endpoint(GDCurvePath* this, const char* name, bool horizontal);

void GDCurvePath_scale(GDCurvePath* this, const char* name, double x, double y);

void GDCurvePath_assign(GDCurvePath* this, GDGameLayer* owner, const char* name, bool repeat);

void GDCurvePath_position(GDCurvePath* this, GDGameLayer* owner, double offset);

void GDCurvePath_accelerate(GDCurvePath* this, GDGameLayer* owner, double target, double amount);

double GDCurvePath_speed(GDCurvePath* this, GDGameLayer* owner);

double GDCurvePath_angle(GDCurvePath* this, GDGameLayer* owner);

void GDCurvePath_step(GDCurvePath* this, GDGameLayer* layer, int64_t delta);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDCurvePath_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDCurvePath_register(void);


#endif // ORG_ALLBINARY_GAME_CANVAS_GDCURVEPATH_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_CANVAS_GDCURVEPATH_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_CANVAS_GDCURVEPATH_H_AFTER_STRUCT

#include "java/util/ArrayList.h"
#include "java/util/HashMap.h"
#include "java/util/WeakHashMap.h"
#include "java/lang/Character.h"
#include "java/lang/Double.h"

#if __has_include("org/allbinary/game/layer/GDGameLayer.h")
#include "org/allbinary/game/layer/GDGameLayer.h"
#endif


#endif // ORG_ALLBINARY_GAME_CANVAS_GDCURVEPATH_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
