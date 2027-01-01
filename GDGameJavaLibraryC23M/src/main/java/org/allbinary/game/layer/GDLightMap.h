#ifndef ORG_ALLBINARY_GAME_LAYER_GDLIGHTMAP_H
#define ORG_ALLBINARY_GAME_LAYER_GDLIGHTMAP_H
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
typedef struct GDCameraProjection GDCameraProjection;
typedef struct GDWorldImage GDWorldImage;
typedef struct Graphics Graphics;
typedef struct Image Image;
typedef struct BasicArrayList BasicArrayList;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "java/util/ArrayList.h"
#include "java/util/Arrays.h"
#pragma pop_macro("C23_STRUCT_ONLY")

// Additive colored lights with a polar depth buffer for polygon shadows. 
typedef struct GDLightMap_Light GDLightMap_Light;
typedef struct GDLightMap_Obstacle GDLightMap_Obstacle;
typedef struct GDLightMap GDLightMap;
struct GDLightMap {
    ArrayList* lights;
    ArrayList* obstacles;
    int32_t* pixels;
    int32_t* colors;
    int32_t width;
    int32_t height;
    int32_t ambient;
    bool ready;
};
extern const JavaRefs GDLightMap_refs;

extern GDLightMap* GDLightMap_NONE;

GDLightMap* GDLightMap_new(void);
void GDLightMap_init(GDLightMap* this);
#define GDLightMap_new0 GDLightMap_new
#define GDLightMap_init0 GDLightMap_init

void GDLightMap_reset(GDLightMap* this);

bool GDLightMap_initialized(GDLightMap* this);

void GDLightMap_begin(GDLightMap* this, int32_t width, int32_t height, int32_t red, int32_t green, int32_t blue);

void GDLightMap_addLight(GDLightMap* this, BasicArrayList* layers, int32_t radius, int32_t red, int32_t green, int32_t blue, const char* texture);

void GDLightMap_addObstacle(GDLightMap* this, BasicArrayList* layers, double width, double height, double* points);

void GDLightMap_finish(GDLightMap* this);

void GDLightMap_paint(GDLightMap* this, Graphics* graphics);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDLightMap_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDLightMap_register(void);


#endif // ORG_ALLBINARY_GAME_LAYER_GDLIGHTMAP_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_LAYER_GDLIGHTMAP_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_LAYER_GDLIGHTMAP_H_AFTER_STRUCT

#include "java/util/ArrayList.h"
#include "java/util/Arrays.h"



#endif // ORG_ALLBINARY_GAME_LAYER_GDLIGHTMAP_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
