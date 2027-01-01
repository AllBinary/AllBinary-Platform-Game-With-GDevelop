#ifndef ORG_ALLBINARY_GAME_LAYER_GDPARTICLEEMITTER_H
#define ORG_ALLBINARY_GAME_LAYER_GDPARTICLEEMITTER_H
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
typedef struct GDWorldImage GDWorldImage;
typedef struct Graphics Graphics;
typedef struct Image Image;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "java/util/Arrays.h"
#include "java/util/Random.h"
#include "java/lang/Integer.h"
#pragma pop_macro("C23_STRUCT_ONLY")

// Software particles in scene coordinates. Active particles occupy the start of the array. 
typedef struct GDParticleEmitter_Particle GDParticleEmitter_Particle;
typedef struct GDParticleEmitter GDParticleEmitter;
struct GDParticleEmitter {
    GDParticleEmitter_Particle** particles;
    Random* random;
    int32_t count;
    int32_t remaining;
    double credit;
    double flow;
    bool autoDestroy;
    double radius;
    double angle;
    double arc;
    double force;
    double forceRange;
    double lifetime;
    double lifeRange;
    double gravityX;
    double gravityY;
    int32_t* start;
    int32_t* end;
    bool additive;
    bool line;
    double width;
    double height;
    double initialSize;
    double sizeChange;
    int32_t* texture;
    int32_t textureWidth;
    int32_t textureHeight;
    int32_t* pixels;
    bool disk;
    double minSpin;
    double spinRange;
};
extern const JavaRefs GDParticleEmitter_refs;


GDParticleEmitter* GDParticleEmitter_new(int32_t capacity, int32_t tank, double flow, bool autoDestroy, double radius, double fromAngle, double toAngle, double minForce, double maxForce, double minLife, double maxLife, double gravityX, double gravityY, int32_t* start, int32_t* end, bool additive, bool line, double width, double height, double initialSize, double finalSize, const char* resource);

void GDParticleEmitter_init(GDParticleEmitter* this, int32_t capacity, int32_t tank, double flow, bool autoDestroy, double radius, double fromAngle, double toAngle, double minForce, double maxForce, double minLife, double maxLife, double gravityX, double gravityY, int32_t* start, int32_t* end, bool additive, bool line, double width, double height, double initialSize, double finalSize, const char* resource);

void GDParticleEmitter_configureRendering(GDParticleEmitter* this, bool disk, double minSpin, double maxSpin);

int32_t GDParticleEmitter_size(GDParticleEmitter* this);


bool GDParticleEmitter_step(GDParticleEmitter* this, int64_t elapsed);



void GDParticleEmitter_paint(GDParticleEmitter* this, Graphics* graphics, int32_t x, int32_t y);
#define GDParticleEmitter_new22 GDParticleEmitter_new
#define GDParticleEmitter_init22 GDParticleEmitter_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDParticleEmitter_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDParticleEmitter_register(void);


#endif // ORG_ALLBINARY_GAME_LAYER_GDPARTICLEEMITTER_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_LAYER_GDPARTICLEEMITTER_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_LAYER_GDPARTICLEEMITTER_H_AFTER_STRUCT

#include "java/util/Arrays.h"
#include "java/util/Random.h"
#include "java/lang/Integer.h"



#endif // ORG_ALLBINARY_GAME_LAYER_GDPARTICLEEMITTER_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
