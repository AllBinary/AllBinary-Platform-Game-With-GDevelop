#ifndef ORG_ALLBINARY_GAME_INIT_GDSWTCAMERAPROJECTION_H
#define ORG_ALLBINARY_GAME_INIT_GDSWTCAMERAPROJECTION_H
// Generated Code Do Not Modify
// package org.allbinary.game.init

#include <ctype.h>
#include <math.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <strings.h>
#include "allbinary_java.h"
typedef struct Graphics Graphics;
typedef struct Image Image;
typedef struct GDCameraProjection GDCameraProjection;
typedef struct GDUtil GDUtil;
typedef struct Transform Transform;
typedef struct ImageData ImageData;
typedef struct SwtMutableImage SwtMutableImage;
typedef struct EclipseDisplay EclipseDisplay;
typedef struct SwtDisplayGraphics SwtDisplayGraphics;
typedef struct org org;
typedef struct org org;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "org/allbinary/game/layer/GDCameraProjection.h"
#include "java/lang/Integer.h"
#pragma pop_macro("C23_STRUCT_ONLY")
typedef struct EclipseImage EclipseImage;
typedef struct EclipseImage EclipseImage;

typedef struct GDSwtCameraProjection_WidthGraphics GDSwtCameraProjection_WidthGraphics;
typedef struct GDSwtCameraProjection GDSwtCameraProjection;
struct GDSwtCameraProjection {
    GDCameraProjection base;
};
extern const JavaRefs GDSwtCameraProjection_refs;


GDSwtCameraProjection* GDSwtCameraProjection_new(void);
void GDSwtCameraProjection_init(GDSwtCameraProjection* this);
#define GDSwtCameraProjection_new0 GDSwtCameraProjection_new
#define GDSwtCameraProjection_init0 GDSwtCameraProjection_init

bool GDSwtCameraProjection_readFrame(GDSwtCameraProjection* this, Graphics* graphics, int32_t* pixels, int32_t width, int32_t height);

bool GDSwtCameraProjection_viewport(GDSwtCameraProjection* this, Graphics* graphics, int32_t x, int32_t y, float scaleX, float scaleY);

bool GDSwtCameraProjection_supportsSliderRotation(GDSwtCameraProjection* this);

void GDSwtCameraProjection_rotateSlider(GDSwtCameraProjection* this, Graphics* graphics, double zoom, int32_t angle, int32_t centerX, int32_t centerY);

bool GDSwtCameraProjection_supportsWidthScale(GDSwtCameraProjection* this);

Graphics* GDSwtCameraProjection_scaleWidth(GDSwtCameraProjection* this, Graphics* graphics, float widthScale, int32_t originX);

void GDSwtCameraProjection_reflect(GDSwtCameraProjection* this, Graphics* graphics, double zoom, int32_t y, int32_t height);

void GDSwtCameraProjection_transform(GDSwtCameraProjection* this, Graphics* graphics, double zoom);
#ifndef GDSwtCameraProjection_getInstance
#define GDSwtCameraProjection_getInstance GDCameraProjection_getInstance
#endif
#ifndef GDSwtCameraProjection_install
#define GDSwtCameraProjection_install GDCameraProjection_install
#endif
#ifndef GDSwtCameraProjection_prepareSprite
#define GDSwtCameraProjection_prepareSprite GDCameraProjection_prepareSprite
#endif
#ifndef GDSwtCameraProjection_beginOpacity
#define GDSwtCameraProjection_beginOpacity GDCameraProjection_beginOpacity
#endif
#ifndef GDSwtCameraProjection_endOpacity
#define GDSwtCameraProjection_endOpacity GDCameraProjection_endOpacity
#endif
#ifndef GDSwtCameraProjection_textBackdrop
#define GDSwtCameraProjection_textBackdrop GDCameraProjection_textBackdrop
#endif
#ifndef GDSwtCameraProjection_labelButtons
#define GDSwtCameraProjection_labelButtons GDCameraProjection_labelButtons
#endif
#ifndef GDSwtCameraProjection_beginLighting
#define GDSwtCameraProjection_beginLighting GDCameraProjection_beginLighting
#endif
#ifndef GDSwtCameraProjection_finishLighting
#define GDSwtCameraProjection_finishLighting GDCameraProjection_finishLighting
#endif
#ifndef GDSwtCameraProjection_publishFrame
#define GDSwtCameraProjection_publishFrame GDCameraProjection_publishFrame
#endif
#ifndef GDSwtCameraProjection_clipViewport
#define GDSwtCameraProjection_clipViewport GDCameraProjection_clipViewport
#endif
#ifndef GDSwtCameraProjection_restoreViewport
#define GDSwtCameraProjection_restoreViewport GDCameraProjection_restoreViewport
#endif
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDSwtCameraProjection_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDSwtCameraProjection_register(void);


#endif // ORG_ALLBINARY_GAME_INIT_GDSWTCAMERAPROJECTION_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_INIT_GDSWTCAMERAPROJECTION_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_INIT_GDSWTCAMERAPROJECTION_H_AFTER_STRUCT

#include "org/allbinary/game/layer/GDCameraProjection.h"
#include "java/lang/Integer.h"


#if __has_include("javax/microedition/lcdui/Graphics.h")
#include "javax/microedition/lcdui/Graphics.h"
#endif

#endif // ORG_ALLBINARY_GAME_INIT_GDSWTCAMERAPROJECTION_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
