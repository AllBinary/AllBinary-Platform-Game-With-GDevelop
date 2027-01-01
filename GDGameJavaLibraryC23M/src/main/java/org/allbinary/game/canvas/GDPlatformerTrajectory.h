#ifndef ORG_ALLBINARY_GAME_CANVAS_GDPLATFORMERTRAJECTORY_H
#define ORG_ALLBINARY_GAME_CANVAS_GDPLATFORMERTRAJECTORY_H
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
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#pragma pop_macro("C23_STRUCT_ONLY")

// PlatformerTrajectory uses independent falling and jumping velocities. Positive Y points down. 
typedef struct GDPlatformerTrajectory GDPlatformerTrajectory;
struct GDPlatformerTrajectory {
    char unused;
};
extern const JavaRefs GDPlatformerTrajectory_refs;


GDPlatformerTrajectory* GDPlatformerTrajectory_new(void);

void GDPlatformerTrajectory_init(GDPlatformerTrajectory* this);

double GDPlatformerTrajectory_jumpY(double time, double sustain, double speed, double gravity, double maxFall);

double GDPlatformerTrajectory_peakTime(double sustain, double speed, double gravity, double maxFall);

double GDPlatformerTrajectory_speedForHeight(double height, double sustain, double gravity, double maxFall);

double GDPlatformerTrajectory_crossingTime(double y, bool descending, double sustain, double speed, double gravity, double maxFall);
#define GDPlatformerTrajectory_new0 GDPlatformerTrajectory_new
#define GDPlatformerTrajectory_init0 GDPlatformerTrajectory_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDPlatformerTrajectory_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDPlatformerTrajectory_register(void);


#endif // ORG_ALLBINARY_GAME_CANVAS_GDPLATFORMERTRAJECTORY_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_CANVAS_GDPLATFORMERTRAJECTORY_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_CANVAS_GDPLATFORMERTRAJECTORY_H_AFTER_STRUCT




#endif // ORG_ALLBINARY_GAME_CANVAS_GDPLATFORMERTRAJECTORY_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
