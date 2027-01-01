#ifndef ORG_ALLBINARY_GAME_LAYER_GDTILEDSCENE_H
#define ORG_ALLBINARY_GAME_LAYER_GDTILEDSCENE_H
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
typedef struct Image Image;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "java/util/HashMap.h"
#include "java/util/Arrays.h"
#include "java/lang/Integer.h"
#pragma pop_macro("C23_STRUCT_ONLY")

// Projects the imported Tiled layers and per-cell animation sequences. 
typedef struct GDTiledScene_MapData GDTiledScene_MapData;
typedef struct GDTiledScene GDTiledScene;
struct GDTiledScene {
    HashMap* maps;
    int32_t* atlas;
    int32_t* frame;
    int32_t stride;
    int32_t width;
    int32_t height;
    double fps;
    double elapsed;
    int32_t lastIndex;
    const char* lastMode;
    const char* lastFile;
    int32_t lastFrame;
    int32_t tick;
    const char* file;
    const char* mode;
    int32_t index;
    double speed;
};
extern const JavaRefs GDTiledScene_refs;

extern GDTiledScene* GDTiledScene_EMPTY;

GDTiledScene* GDTiledScene_new(void);

void GDTiledScene_init(GDTiledScene* this);

GDTiledScene* GDTiledScene_new5(const char* file, const char* mode, int32_t index, double fps, double speed);
void GDTiledScene_init5(GDTiledScene* this, const char* file, const char* mode, int32_t index, double fps, double speed);

void GDTiledScene_add(GDTiledScene* this, const char* file, const char* texture, int32_t w, int32_t h, int32_t tileSize, bool animated, const char** layers);

void GDTiledScene_update(GDTiledScene* this, GDWorldImage* image, int64_t milliseconds);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDTiledScene_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDTiledScene_register(void);


#endif // ORG_ALLBINARY_GAME_LAYER_GDTILEDSCENE_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_LAYER_GDTILEDSCENE_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_LAYER_GDTILEDSCENE_H_AFTER_STRUCT

#include "java/util/HashMap.h"
#include "java/util/Arrays.h"
#include "java/lang/Integer.h"



#endif // ORG_ALLBINARY_GAME_LAYER_GDTILEDSCENE_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
