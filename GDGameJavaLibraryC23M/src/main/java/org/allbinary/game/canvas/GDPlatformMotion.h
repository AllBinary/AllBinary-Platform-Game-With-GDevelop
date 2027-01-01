#ifndef ORG_ALLBINARY_GAME_CANVAS_GDPLATFORMMOTION_H
#define ORG_ALLBINARY_GAME_CANVAS_GDPLATFORMMOTION_H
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
typedef struct GDPlatformerTrajectory GDPlatformerTrajectory;
typedef struct GDInstructionState GDInstructionState;
typedef struct GDGameLayer GDGameLayer;
typedef struct GDMutableGrid GDMutableGrid;
typedef struct GDPrimitiveDrawing GDPrimitiveDrawing;
typedef struct GDMarchingField GDMarchingField;
typedef struct BasicArrayList BasicArrayList;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "java/util/ArrayList.h"
#include "java/util/IdentityHashMap.h"
#include "java/util/WeakHashMap.h"
#pragma pop_macro("C23_STRUCT_ONLY")

// Rectangular GDevelop platforms and per-instance motion in scene coordinates. 
typedef struct GDPlatformMotion_Body GDPlatformMotion_Body;
typedef struct GDPlatformMotion GDPlatformMotion;
struct GDPlatformMotion {
    WeakHashMap* bodies;
    IdentityHashMap* bounds;
    ArrayList* surfaces;
    ArrayList* ladders;
};
extern const JavaRefs GDPlatformMotion_refs;


GDPlatformMotion* GDPlatformMotion_new(void);
void GDPlatformMotion_init(GDPlatformMotion* this);
#define GDPlatformMotion_new0 GDPlatformMotion_new
#define GDPlatformMotion_init0 GDPlatformMotion_init


void GDPlatformMotion_reset(GDPlatformMotion* this);

void GDPlatformMotion_beginFrame(GDPlatformMotion* this);

void GDPlatformMotion_addLadders2(GDPlatformMotion* this, BasicArrayList* platforms);

void GDPlatformMotion_addLadders3(GDPlatformMotion* this, BasicArrayList* platforms, int32_t* rectangles);

void GDPlatformMotion_addJumpThroughTiles(GDPlatformMotion* this, BasicArrayList* platforms, int32_t* rectangles);

bool GDPlatformMotion_onLadder(GDPlatformMotion* this, GDGameLayer* layer);


void GDPlatformMotion_addSurfaces2(GDPlatformMotion* this, BasicArrayList* platforms);

bool GDPlatformMotion_contains(GDPlatformMotion* this, GDGameLayer* target, int32_t x, int32_t y);

void GDPlatformMotion_addSurfaces3(GDPlatformMotion* this, BasicArrayList* platforms, int32_t* rectangles);

bool GDPlatformMotion_falling(GDPlatformMotion* this, GDGameLayer* layer);

bool GDPlatformMotion_grounded(GDPlatformMotion* this, GDGameLayer* layer);

void GDPlatformMotion_markFootOrigin(GDPlatformMotion* this, GDGameLayer* layer);

bool GDPlatformMotion_canJump(GDPlatformMotion* this, GDGameLayer* layer);

void GDPlatformMotion_allowJump(GDPlatformMotion* this, GDGameLayer* layer);

double GDPlatformMotion_jumpSpeed2(GDPlatformMotion* this, GDGameLayer* layer);

void GDPlatformMotion_configureEvaluator(GDPlatformMotion* this, BasicArrayList* characters, double gravity, double maxFall, double maxSpeed, double sustain, double height);

double GDPlatformMotion_gravity2(GDPlatformMotion* this, GDGameLayer* layer);

double GDPlatformMotion_maxFall2(GDPlatformMotion* this, GDGameLayer* layer);

double GDPlatformMotion_sustain2(GDPlatformMotion* this, GDGameLayer* layer);

void GDPlatformMotion_gravity3(GDPlatformMotion* this, GDGameLayer* layer, double value);

void GDPlatformMotion_maxFall3(GDPlatformMotion* this, GDGameLayer* layer, double value);

void GDPlatformMotion_sustain3(GDPlatformMotion* this, GDGameLayer* layer, double value);

void GDPlatformMotion_jumpHeight(GDPlatformMotion* this, GDGameLayer* layer, double height);

void GDPlatformMotion_drawJump(GDPlatformMotion* this, GDGameLayer* layer, GDPrimitiveDrawing* painter);

double GDPlatformMotion_evaluateJump(GDPlatformMotion* this, GDGameLayer* layer, const char* property, double value, double sustain);

void GDPlatformMotion_jumpSpeed3(GDPlatformMotion* this, GDGameLayer* layer, double value);

void GDPlatformMotion_coyoteTime(GDPlatformMotion* this, GDGameLayer* layer, double seconds);

bool GDPlatformMotion_canCoyoteJump(GDPlatformMotion* this, GDGameLayer* layer);

bool GDPlatformMotion_jumping(GDPlatformMotion* this, GDGameLayer* layer);

bool GDPlatformMotion_hasBodies(GDPlatformMotion* this);

bool GDPlatformMotion_usesLayerBounds(GDPlatformMotion* this, GDGameLayer* layer);

double GDPlatformMotion_horizontalSpeed(GDPlatformMotion* this, GDGameLayer* layer);

bool GDPlatformMotion_moving(GDPlatformMotion* this, GDGameLayer* layer);

bool GDPlatformMotion_movingEvenALittle(GDPlatformMotion* this, GDGameLayer* layer);

void GDPlatformMotion_setMaximumSpeed(GDPlatformMotion* this, GDGameLayer* layer, double value);

double GDPlatformMotion_maximumSpeed(GDPlatformMotion* this, GDGameLayer* layer);

void GDPlatformMotion_ignoreControls(GDPlatformMotion* this, GDGameLayer* layer, bool ignore);

void GDPlatformMotion_jumpThrough(GDPlatformMotion* this, GDGameLayer* layer, bool jumpThrough);

void GDPlatformMotion_active(GDPlatformMotion* this, GDGameLayer* layer, bool active);

void GDPlatformMotion_configureDive(GDPlatformMotion* this, GDGameLayer* layer, double speed, double gravity, double limit);

void GDPlatformMotion_configureDash(GDPlatformMotion* this, GDGameLayer* layer, double initial, double acceleration, double maximum, double gravity, double minimumTime, double maximumTime);

void GDPlatformMotion_dash(GDPlatformMotion* this, GDGameLayer* layer);

void GDPlatformMotion_dive(GDPlatformMotion* this, GDGameLayer* layer);

void GDPlatformMotion_setJumpSustain(GDPlatformMotion* this, GDGameLayer* layer, double seconds);

void GDPlatformMotion_mapControls(GDPlatformMotion* this, GDGameLayer* layer, const char* up, const char* left, const char* down, const char* right, const char* jump);

void GDPlatformMotion_remappedControls(GDPlatformMotion* this, GDGameLayer* layer, GDInstructionState* state, bool defaults);

void GDPlatformMotion_defaultControls(GDPlatformMotion* this, GDGameLayer* layer, GDInstructionState* state);

void GDPlatformMotion_touchControls(GDPlatformMotion* this, GDGameLayer* layer, GDInstructionState* state, const char* mapper, BasicArrayList* sticks, BasicArrayList* buttons);

void GDPlatformMotion_control(GDPlatformMotion* this, GDGameLayer* layer, const char* command);

void GDPlatformMotion_step(GDPlatformMotion* this, GDGameLayer* layer, int64_t elapsed, double gravity, double maxFall, double jump, double maxSpeed, double acceleration, double deceleration);
#define GDPlatformMotion_addLadders(...) JAVA_OVERLOADED(GDPlatformMotion_addLadders, __VA_ARGS__)
#define GDPlatformMotion_addSurfaces(...) JAVA_OVERLOADED(GDPlatformMotion_addSurfaces, __VA_ARGS__)
#define GDPlatformMotion_jumpSpeed(...) JAVA_OVERLOADED(GDPlatformMotion_jumpSpeed, __VA_ARGS__)
#define GDPlatformMotion_gravity(...) JAVA_OVERLOADED(GDPlatformMotion_gravity, __VA_ARGS__)
#define GDPlatformMotion_maxFall(...) JAVA_OVERLOADED(GDPlatformMotion_maxFall, __VA_ARGS__)
#define GDPlatformMotion_sustain(...) JAVA_OVERLOADED(GDPlatformMotion_sustain, __VA_ARGS__)
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDPlatformMotion_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDPlatformMotion_register(void);


#endif // ORG_ALLBINARY_GAME_CANVAS_GDPLATFORMMOTION_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_CANVAS_GDPLATFORMMOTION_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_CANVAS_GDPLATFORMMOTION_H_AFTER_STRUCT

#include "java/util/ArrayList.h"
#include "java/util/IdentityHashMap.h"
#include "java/util/WeakHashMap.h"

#if __has_include("org/allbinary/game/layer/GDGameLayer.h")
#include "org/allbinary/game/layer/GDGameLayer.h"
#endif
#if __has_include("org/allbinary/util/BasicArrayList.h")
#include "org/allbinary/util/BasicArrayList.h"
#endif


#endif // ORG_ALLBINARY_GAME_CANVAS_GDPLATFORMMOTION_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
