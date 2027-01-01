#ifndef ORG_ALLBINARY_GAME_LAYER_GDRENDERVIEW_H
#define ORG_ALLBINARY_GAME_LAYER_GDRENDERVIEW_H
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
typedef struct AllBinaryGameLayerManager AllBinaryGameLayerManager;
typedef struct GDCameraProjection GDCameraProjection;
typedef struct GDGameLayer GDGameLayer;
typedef struct Graphics Graphics;
typedef struct GDProjectEditor GDProjectEditor;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#pragma pop_macro("C23_STRUCT_ONLY")

// Render a camera snapshot into the bounds of an existing sprite at its own draw order. 
typedef struct GDRenderView GDRenderView;
struct GDRenderView {
    AllBinaryGameLayerManager* layers;
    int32_t left;
    int32_t top;
    int32_t width;
    int32_t height;
    const char* excluded;
    const char* projectPart;
};
extern const JavaRefs GDRenderView_refs;

extern GDRenderView* GDRenderView_EMPTY;

GDRenderView* GDRenderView_new(void);
void GDRenderView_init(GDRenderView* this);
#define GDRenderView_new0 GDRenderView_new
#define GDRenderView_init0 GDRenderView_init

void GDRenderView_showProject(GDRenderView* this, const char* part, int32_t width, int32_t height);

void GDRenderView_capture(GDRenderView* this, AllBinaryGameLayerManager* layers, int32_t left, int32_t top, int32_t width, int32_t height, const char* excluded);

bool GDRenderView_paint(GDRenderView* this, Graphics* graphics, int32_t x, int32_t y, int32_t width, int32_t height);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDRenderView_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDRenderView_register(void);


#endif // ORG_ALLBINARY_GAME_LAYER_GDRENDERVIEW_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_LAYER_GDRENDERVIEW_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_LAYER_GDRENDERVIEW_H_AFTER_STRUCT


#if __has_include("org/allbinary/game/layer/AllBinaryGameLayerManager.h")
#include "org/allbinary/game/layer/AllBinaryGameLayerManager.h"
#endif


#endif // ORG_ALLBINARY_GAME_LAYER_GDRENDERVIEW_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
