#ifndef ORG_ALLBINARY_GAME_CANVAS_GDPOSITIONTWEENS_H
#define ORG_ALLBINARY_GAME_CANVAS_GDPOSITIONTWEENS_H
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
typedef struct GDSceneGlobals GDSceneGlobals;
typedef struct GDInstructionVariables GDInstructionVariables;
typedef struct GDGameLayer GDGameLayer;
typedef struct GDObject GDObject;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "java/util/ArrayList.h"
#include "java/util/HashSet.h"
#include "java/util/WeakHashMap.h"
#include "java/lang/Number.h"
#pragma pop_macro("C23_STRUCT_ONLY")

// Updates position relative to the layer's current position, including camera scrolling. 
typedef struct GDPositionTweens_CameraTransition GDPositionTweens_CameraTransition;
typedef struct GDPositionTweens_SceneTransition GDPositionTweens_SceneTransition;
typedef struct GDPositionTweens_Transition GDPositionTweens_Transition;
typedef struct GDPositionTweens_VariableTransition GDPositionTweens_VariableTransition;
typedef struct GDPositionTweens GDPositionTweens;
struct GDPositionTweens {
    void* lockObject;
    ArrayList* active;
    ArrayList* sceneTransitions;
    ArrayList* cameraTransitions;
    WeakHashMap* completed;
};
extern const JavaRefs GDPositionTweens_refs;


GDPositionTweens* GDPositionTweens_new(void);
void GDPositionTweens_init(GDPositionTweens* this);
#define GDPositionTweens_new0 GDPositionTweens_new
#define GDPositionTweens_init0 GDPositionTweens_init


void GDPositionTweens_startCamera(GDPositionTweens* this, GDInstructionState* state, const char* name, const char* layer, double x, double y, const char* easing, int64_t duration);

void GDPositionTweens_startSceneVariable(GDPositionTweens* this, GDSceneGlobals* scene, GDInstructionVariables* variables, const char* name, const char* path, double target, const char* easing, int64_t start, int64_t duration);

void GDPositionTweens_startVariable(GDPositionTweens* this, GDGameLayer* layer, const char* name, const char* path, GDInstructionVariables* variables, double target, const char* easing, int64_t start, int64_t duration, bool destroy);

void GDPositionTweens_stop(GDPositionTweens* this, GDGameLayer* layer, const char* name, bool finish);

void GDPositionTweens_clear(GDPositionTweens* this);

bool GDPositionTweens_finished(GDPositionTweens* this, GDGameLayer* layer, const char* name);


double GDPositionTweens_progress(GDPositionTweens* this, GDGameLayer* layer, const char* name, int64_t now);

bool GDPositionTweens_playing(GDPositionTweens* this, GDGameLayer* layer, const char* name);

void GDPositionTweens_start(GDPositionTweens* this, GDGameLayer* layer, const char* name, bool horizontal, double target, const char* easing, int64_t now, int64_t duration, bool destroy);

void GDPositionTweens_startSize(GDPositionTweens* this, GDGameLayer* layer, const char* name, bool width, double target, const char* easing, int64_t now, int64_t duration, bool destroy);

void GDPositionTweens_startOpacity(GDPositionTweens* this, GDGameLayer* layer, const char* name, double target, const char* easing, int64_t now, int64_t duration, bool destroy);

void GDPositionTweens_startScale(GDPositionTweens* this, GDGameLayer* layer, const char* name, double x, double y, const char* easing, int64_t now, int64_t duration, bool destroy);

void GDPositionTweens_startAngle(GDPositionTweens* this, GDGameLayer* layer, const char* name, double target, const char* easing, int64_t now, int64_t duration, bool destroy);

void GDPositionTweens_startPosition(GDPositionTweens* this, GDGameLayer* layer, const char* name, double x, double y, const char* easing, int64_t now, int64_t duration, bool destroy);


void GDPositionTweens_update(GDPositionTweens* this, int64_t now);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDPositionTweens_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDPositionTweens_register(void);


#endif // ORG_ALLBINARY_GAME_CANVAS_GDPOSITIONTWEENS_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_CANVAS_GDPOSITIONTWEENS_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_CANVAS_GDPOSITIONTWEENS_H_AFTER_STRUCT

#include "java/util/ArrayList.h"
#include "java/util/HashSet.h"
#include "java/util/WeakHashMap.h"
#include "java/lang/Number.h"

#if __has_include("org/allbinary/game/layout/GDObject.h")
#include "org/allbinary/game/layout/GDObject.h"
#endif


#endif // ORG_ALLBINARY_GAME_CANVAS_GDPOSITIONTWEENS_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
