#ifndef ORG_ALLBINARY_GAME_CANVAS_GDEVENTFORCES_H
#define ORG_ALLBINARY_GAME_CANVAS_GDEVENTFORCES_H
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
typedef struct GDObject GDObject;
typedef struct BasicArrayList BasicArrayList;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "java/util/WeakHashMap.h"
#pragma pop_macro("C23_STRUCT_ONLY")

// Permanent polar forces applied from event-defined projectile behaviors, in scene pixels/second. 
typedef struct GDEventForces_Motion GDEventForces_Motion;
typedef struct GDEventForces GDEventForces;
struct GDEventForces {
    WeakHashMap* motions;
};
extern const JavaRefs GDEventForces_refs;


GDEventForces* GDEventForces_new(void);
void GDEventForces_init(GDEventForces* this);
#define GDEventForces_new0 GDEventForces_new
#define GDEventForces_init0 GDEventForces_init

void GDEventForces_setVelocity(GDEventForces* this, GDGameLayer* layer, double x, double y);

void GDEventForces_add(GDEventForces* this, GDGameLayer* layer, double degrees, double speed);

double GDEventForces_speed(GDEventForces* this, GDGameLayer* layer);

double GDEventForces_angle(GDEventForces* this, GDGameLayer* layer);

void GDEventForces_reflectNormal(GDEventForces* this, GDGameLayer* layer, double nx, double ny);

void GDEventForces_reflect(GDEventForces* this, GDGameLayer* layer, bool horizontal, int32_t sign);

void GDEventForces_stop(GDEventForces* this, GDGameLayer* layer);

void GDEventForces_impulse(GDEventForces* this, GDGameLayer* layer, double degrees, double speed, int64_t elapsed);

double GDEventForces_component(GDEventForces* this, GDGameLayer* layer, bool horizontal, int64_t frame);

void GDEventForces_impulseXY5(GDEventForces* this, GDGameLayer* layer, double vx, double vy, int64_t elapsed);

void GDEventForces_impulseXY6(GDEventForces* this, GDGameLayer* layer, double vx, double vy, int64_t elapsed, int64_t frame);

void GDEventForces_moveBy(GDEventForces* this, GDGameLayer* layer, double dx, double dy, int64_t elapsed);

void GDEventForces_rotate(GDEventForces* this, GDGameLayer* layer, double degrees);


void GDEventForces_step(GDEventForces* this, BasicArrayList* layers, int64_t elapsed);

void GDEventForces_reset(GDEventForces* this);
#define GDEventForces_impulseXY(...) JAVA_OVERLOADED(GDEventForces_impulseXY, __VA_ARGS__)
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDEventForces_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDEventForces_register(void);


#endif // ORG_ALLBINARY_GAME_CANVAS_GDEVENTFORCES_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_CANVAS_GDEVENTFORCES_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_CANVAS_GDEVENTFORCES_H_AFTER_STRUCT

#include "java/util/WeakHashMap.h"

#if __has_include("org/allbinary/game/layout/GDObject.h")
#include "org/allbinary/game/layout/GDObject.h"
#endif


#endif // ORG_ALLBINARY_GAME_CANVAS_GDEVENTFORCES_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
