#ifndef ORG_ALLBINARY_GAME_CANVAS_GDNOISE2D_H
#define ORG_ALLBINARY_GAME_CANVAS_GDNOISE2D_H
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
#include "java/util/Random.h"
#pragma pop_macro("C23_STRUCT_ONLY")

// Scene-local 2D simplex noise for procedural terrain expressions. 
typedef struct GDNoise2D GDNoise2D;
struct GDNoise2D {
    int32_t* permutation;
    int32_t seed;
};
extern const JavaRefs GDNoise2D_refs;


GDNoise2D* GDNoise2D_new(void);

void GDNoise2D_init(GDNoise2D* this);

int32_t GDNoise2D_seed(GDNoise2D* this);

void GDNoise2D_setSeed(GDNoise2D* this, int32_t seed);


double GDNoise2D_value(GDNoise2D* this, double x, double y);
#define GDNoise2D_new0 GDNoise2D_new
#define GDNoise2D_init0 GDNoise2D_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDNoise2D_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDNoise2D_register(void);


#endif // ORG_ALLBINARY_GAME_CANVAS_GDNOISE2D_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_CANVAS_GDNOISE2D_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_CANVAS_GDNOISE2D_H_AFTER_STRUCT

#include "java/util/Random.h"



#endif // ORG_ALLBINARY_GAME_CANVAS_GDNOISE2D_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
