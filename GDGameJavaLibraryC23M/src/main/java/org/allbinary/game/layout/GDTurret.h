#ifndef ORG_ALLBINARY_GAME_LAYOUT_GDTURRET_H
#define ORG_ALLBINARY_GAME_LAYOUT_GDTURRET_H
// Generated Code Do Not Modify
// package org.allbinary.game.layout

#include <ctype.h>
#include <math.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <strings.h>
#include "allbinary_java.h"
typedef struct GDObject GDObject;
typedef struct GDGameLayer GDGameLayer;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#pragma pop_macro("C23_STRUCT_ONLY")

// Per-instance aiming and post-event movement from the Turret behavior. 
typedef struct GDTurret GDTurret;
struct GDTurret {
    const char* name;
    double minimum;
    double maximum;
    double speedMax;
    double acceleration;
    double deceleration;
    bool rotate;
    double origin;
    double angle;
    double speed;
    bool clockwise;
    bool counterClockwise;
    bool moved;
};
extern const JavaRefs GDTurret_refs;


GDTurret* GDTurret_new(const char* name, double minimum, double maximum, double speedMax, double acceleration, double deceleration, bool rotate);

void GDTurret_init(GDTurret* this, const char* name, double minimum, double maximum, double speedMax, double acceleration, double deceleration, bool rotate);




double GDTurret_angle(GDTurret* this);

bool GDTurret_moving(GDTurret* this);

void GDTurret_moveClockwise(GDTurret* this);

void GDTurret_moveCounterClockwise(GDTurret* this);

void GDTurret_moveToward(GDTurret* this, GDObject* anyType, double x, double y, double margin);

void GDTurret_aimToward(GDTurret* this, GDGameLayer* layer, double x, double y);

void GDTurret_aim(GDTurret* this, GDGameLayer* layer, double value);

void GDTurret_step(GDTurret* this, GDGameLayer* layer, int64_t elapsedMillis);
#define GDTurret_new7 GDTurret_new
#define GDTurret_init7 GDTurret_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDTurret_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDTurret_register(void);


#endif // ORG_ALLBINARY_GAME_LAYOUT_GDTURRET_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_LAYOUT_GDTURRET_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_LAYOUT_GDTURRET_H_AFTER_STRUCT




#endif // ORG_ALLBINARY_GAME_LAYOUT_GDTURRET_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
