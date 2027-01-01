#ifndef ORG_ALLBINARY_GAME_CANVAS_GDTOPDOWNMOTION_H
#define ORG_ALLBINARY_GAME_CANVAS_GDTOPDOWNMOTION_H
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
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "java/util/ArrayList.h"
#include "java/util/HashMap.h"
#include "java/util/WeakHashMap.h"
#pragma pop_macro("C23_STRUCT_ONLY")

// Top-down controls integrated in seconds, retaining subpixel motion between frames. 
typedef struct GDTopDownMotion_Motion GDTopDownMotion_Motion;
typedef struct GDTopDownMotion GDTopDownMotion;
struct GDTopDownMotion {
    WeakHashMap* motions;
    HashMap* bounds;
};
extern const JavaRefs GDTopDownMotion_refs;


GDTopDownMotion* GDTopDownMotion_new(void);
void GDTopDownMotion_init(GDTopDownMotion* this);
#define GDTopDownMotion_new0 GDTopDownMotion_new
#define GDTopDownMotion_init0 GDTopDownMotion_init

void GDTopDownMotion_reset(GDTopDownMotion* this);

void GDTopDownMotion_grid(GDTopDownMotion* this, GDGameLayer* layer, int32_t cellSize, int32_t offsetX, int32_t offsetY);

bool GDTopDownMotion_usesGrid(GDTopDownMotion* this, GDGameLayer* layer);

double GDTopDownMotion_velocity(GDTopDownMotion* this, GDGameLayer* layer, bool horizontal);

double GDTopDownMotion_angle(GDTopDownMotion* this, GDGameLayer* layer);



void GDTopDownMotion_animateDirection(GDTopDownMotion* this, GDGameLayer* layer, const char* prefix, int32_t directions, double offset);

bool GDTopDownMotion_active(GDTopDownMotion* this, GDGameLayer* layer, GDInstructionState* state, const char* behavior);

void GDTopDownMotion_usePixelIsometry(GDTopDownMotion* this, GDGameLayer* layer);

bool GDTopDownMotion_needsBounds(GDTopDownMotion* this);

void GDTopDownMotion_registerBounds(GDTopDownMotion* this, const char* name, int32_t animation, double originX, double originY, double** polygons);


bool GDTopDownMotion_movingAround(GDTopDownMotion* this, GDGameLayer* layer, double center, double tolerance);

bool GDTopDownMotion_moving(GDTopDownMotion* this, GDGameLayer* layer);

void GDTopDownMotion_remappedControls(GDTopDownMotion* this, GDGameLayer* layer, GDInstructionState* state, const char* behavior, const char* up, const char* left, const char* down, const char* right);

void GDTopDownMotion_control(GDTopDownMotion* this, GDGameLayer* layer, const char* name);

void GDTopDownMotion_useNavigationCollision(GDTopDownMotion* this, GDGameLayer* layer);

void GDTopDownMotion_separate(GDTopDownMotion* this, GDGameLayer* layer, GDGameLayer* obstacle);




void GDTopDownMotion_ignoreDefaultControls(GDTopDownMotion* this, GDGameLayer* layer, bool ignore);

double GDTopDownMotion_setting(GDTopDownMotion* this, GDGameLayer* layer, bool speed, double initial);

void GDTopDownMotion_configure(GDTopDownMotion* this, GDGameLayer* layer, bool speed, double value);

void GDTopDownMotion_step(GDTopDownMotion* this, GDGameLayer* layer, GDInstructionState* state, int64_t elapsed, bool initialControls, bool diagonals, double defaultSpeed, double acceleration, double defaultDeceleration, bool rotate, double turnRate, double offset, double movementOffset);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDTopDownMotion_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDTopDownMotion_register(void);


#endif // ORG_ALLBINARY_GAME_CANVAS_GDTOPDOWNMOTION_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_CANVAS_GDTOPDOWNMOTION_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_CANVAS_GDTOPDOWNMOTION_H_AFTER_STRUCT

#include "java/util/ArrayList.h"
#include "java/util/HashMap.h"
#include "java/util/WeakHashMap.h"

#if __has_include("org/allbinary/game/layer/GDGameLayer.h")
#include "org/allbinary/game/layer/GDGameLayer.h"
#endif


#endif // ORG_ALLBINARY_GAME_CANVAS_GDTOPDOWNMOTION_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
