#ifndef ORG_ALLBINARY_GAME_LAYER_GDCAMERAPROJECTION_H
#define ORG_ALLBINARY_GAME_LAYER_GDCAMERAPROJECTION_H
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
typedef struct Graphics Graphics;
typedef struct IndexedAnimation IndexedAnimation;
typedef struct BasicArrayList BasicArrayList;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDCameraProjection GDCameraProjection;
struct GDCameraProjection {
    char unused;
};
extern const JavaRefs GDCameraProjection_refs;


GDCameraProjection* GDCameraProjection_new(void);
void GDCameraProjection_init(GDCameraProjection* this);
#define GDCameraProjection_new0 GDCameraProjection_new
#define GDCameraProjection_init0 GDCameraProjection_init

GDCameraProjection* GDCameraProjection_getInstance(void);

void GDCameraProjection_install(GDCameraProjection* projection);

void GDCameraProjection_prepareSprite(GDCameraProjection* this, IndexedAnimation* animation);

float GDCameraProjection_beginOpacity(GDCameraProjection* this, Graphics* graphics, float fraction);

void GDCameraProjection_endOpacity(GDCameraProjection* this, Graphics* graphics, float previous);

void GDCameraProjection_textBackdrop(GDCameraProjection* this, GDGameLayer* layer, const char* resource);

void GDCameraProjection_labelButtons(GDCameraProjection* this, BasicArrayList* buttons);

Graphics* GDCameraProjection_beginLighting(GDCameraProjection* this, Graphics* graphics);

void GDCameraProjection_finishLighting(GDCameraProjection* this, Graphics* screen, Graphics* scene);

void GDCameraProjection_publishFrame(GDCameraProjection* this, Graphics* scene);

bool GDCameraProjection_readFrame(GDCameraProjection* this, Graphics* graphics, int32_t* pixels, int32_t width, int32_t height);

int32_t GDCameraProjection_clipViewport(GDCameraProjection* this, Graphics* graphics, int32_t x, int32_t y, int32_t width, int32_t height);

void GDCameraProjection_restoreViewport(GDCameraProjection* this, Graphics* graphics, int32_t saved, int32_t x, int32_t y, int32_t width, int32_t height);

bool GDCameraProjection_viewport(GDCameraProjection* this, Graphics* graphics, int32_t x, int32_t y, float scaleX, float scaleY);

bool GDCameraProjection_supportsSliderRotation(GDCameraProjection* this);

void GDCameraProjection_rotateSlider(GDCameraProjection* this, Graphics* graphics, double zoom, int32_t angle, int32_t centerX, int32_t centerY);

bool GDCameraProjection_supportsWidthScale(GDCameraProjection* this);

Graphics* GDCameraProjection_scaleWidth(GDCameraProjection* this, Graphics* graphics, float widthScale, int32_t originX);

void GDCameraProjection_reflect(GDCameraProjection* this, Graphics* graphics, double zoom, int32_t y, int32_t height);

void GDCameraProjection_transform(GDCameraProjection* this, Graphics* graphics, double zoom);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDCameraProjection_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDCameraProjection_register(void);


#endif // ORG_ALLBINARY_GAME_LAYER_GDCAMERAPROJECTION_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_LAYER_GDCAMERAPROJECTION_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_LAYER_GDCAMERAPROJECTION_H_AFTER_STRUCT



#if __has_include("javax/microedition/lcdui/Graphics.h")
#include "javax/microedition/lcdui/Graphics.h"
#endif

#endif // ORG_ALLBINARY_GAME_LAYER_GDCAMERAPROJECTION_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
