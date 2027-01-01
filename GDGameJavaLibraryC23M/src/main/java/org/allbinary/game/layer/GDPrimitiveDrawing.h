#ifndef ORG_ALLBINARY_GAME_LAYER_GDPRIMITIVEDRAWING_H
#define ORG_ALLBINARY_GAME_LAYER_GDPRIMITIVEDRAWING_H
/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
 *  
 * By agreeing to this license you and any business entity you represent are 
 * legally bound to the AllBinary Open License Version 1 legal agreement. 
 *  
 * You may obtain the AllBinary Open License Version 1 legal agreement from 
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
 *  
 * Created By: Travis Berthelot 
 *   
 */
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
typedef struct Graphics Graphics;
typedef struct Animation Animation;
typedef struct ARectangleFilledAnimation ARectangleFilledAnimation;
typedef struct BasicColor BasicColor;
typedef struct LogUtil LogUtil;
typedef struct BasicArrayList BasicArrayList;
typedef struct BasicArrayListD BasicArrayListD;
typedef struct CircularIndexUtil CircularIndexUtil;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "java/util/ArrayList.h"
#include "java/util/Arrays.h"
#include "org/allbinary/animation/Animation.h"
// #include "org/allbinary/graphics/color/BasicColorFactory.h"
#include "java/lang/Integer.h"
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDPrimitiveDrawing_Stroke GDPrimitiveDrawing_Stroke;
typedef struct GDPrimitiveDrawing_Band GDPrimitiveDrawing_Band;
typedef struct GDPrimitiveDrawing GDPrimitiveDrawing;
struct GDPrimitiveDrawing {
    Animation base;
    LogUtil* logUtil;
    BasicArrayList** animationListArray;
    CircularIndexUtil* circularIndexUtil;
    BasicArrayList* colorAnimationInUseList;
    BasicArrayList* colorAnimationCacheList;
    BasicArrayList* aRetangleFilledAnimationInUseList;
    BasicArrayList* aRetangleFilledAnimationCacheList;
    BasicArrayList* animationList;
    int32_t* composite;
    int32_t fill;
    int32_t outline;
    bool clearBetweenFrames;
    ArrayList* strokes;
    int32_t strokeIndex;
    int32_t nextStroke;
    bool absolute;
    bool filled;
    int32_t fillOpacity;
    int32_t outlineSize;
    int32_t outlineOpacity;
};
extern const JavaRefs GDPrimitiveDrawing_refs;


GDPrimitiveDrawing* GDPrimitiveDrawing_new(void);
void GDPrimitiveDrawing_init(GDPrimitiveDrawing* this);
#define GDPrimitiveDrawing_new0 GDPrimitiveDrawing_new
#define GDPrimitiveDrawing_init0 GDPrimitiveDrawing_init



void GDPrimitiveDrawing_drawBand(GDPrimitiveDrawing* this, int32_t* x, int32_t* upper, int32_t* lower);

void GDPrimitiveDrawing_clearShapes(GDPrimitiveDrawing* this);

void GDPrimitiveDrawing_rectangle(GDPrimitiveDrawing* this, int32_t x, int32_t y, int32_t x2, int32_t y2);

void GDPrimitiveDrawing_color(GDPrimitiveDrawing* this, bool changeFill, int32_t value);

void GDPrimitiveDrawing_draw(GDPrimitiveDrawing* this, bool circle, int32_t x, int32_t y, int32_t endX, int32_t endY, int32_t size);

void GDPrimitiveDrawing_nextFrame(GDPrimitiveDrawing* this);

void GDPrimitiveDrawing_addFillColor(GDPrimitiveDrawing* this, BasicColor* basicColor);

void GDPrimitiveDrawing_addFillRectangle(GDPrimitiveDrawing* this, int32_t x, int32_t y, int32_t x2, int32_t y2);

void GDPrimitiveDrawing_paintXY(GDPrimitiveDrawing* this, Graphics* graphics, int32_t x, int32_t y);

void GDPrimitiveDrawing_paintThreedXYZ(GDPrimitiveDrawing* this, Graphics* graphics, int32_t x, int32_t y, int32_t z);
#ifndef GDPrimitiveDrawing_setAlpha
#define GDPrimitiveDrawing_setAlpha Animation_setAlpha
#endif
#ifndef GDPrimitiveDrawing_isThreed
#define GDPrimitiveDrawing_isThreed Animation_isThreed
#endif
#ifndef GDPrimitiveDrawing_getBasicColorP
#define GDPrimitiveDrawing_getBasicColorP Animation_getBasicColorP
#endif
#ifndef GDPrimitiveDrawing_setBasicColorP
#define GDPrimitiveDrawing_setBasicColorP Animation_setBasicColorP
#endif
#ifndef GDPrimitiveDrawing_setBackgroundBasicColorP
#define GDPrimitiveDrawing_setBackgroundBasicColorP Animation_setBackgroundBasicColorP
#endif
#ifndef GDPrimitiveDrawing_getChangeBasicColor
#define GDPrimitiveDrawing_getChangeBasicColor Animation_getChangeBasicColor
#endif
#ifndef GDPrimitiveDrawing_changeBasicColor
#define GDPrimitiveDrawing_changeBasicColor Animation_changeBasicColor
#endif
#ifndef GDPrimitiveDrawing_getChangeColor
#define GDPrimitiveDrawing_getChangeColor Animation_getChangeColor
#endif
#ifndef GDPrimitiveDrawing_getColor
#define GDPrimitiveDrawing_getColor Animation_getColor
#endif
#ifndef GDPrimitiveDrawing_setScale
#define GDPrimitiveDrawing_setScale Animation_setScale
#endif
#ifndef GDPrimitiveDrawing_setMaxScale
#define GDPrimitiveDrawing_setMaxScale Animation_setMaxScale
#endif
#ifndef GDPrimitiveDrawing_set
#define GDPrimitiveDrawing_set Animation_set
#endif
#ifndef GDPrimitiveDrawing_setDx
#define GDPrimitiveDrawing_setDx Animation_setDx
#endif
#ifndef GDPrimitiveDrawing_getDx
#define GDPrimitiveDrawing_getDx Animation_getDx
#endif
#ifndef GDPrimitiveDrawing_setDy
#define GDPrimitiveDrawing_setDy Animation_setDy
#endif
#ifndef GDPrimitiveDrawing_getDy
#define GDPrimitiveDrawing_getDy Animation_getDy
#endif
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDPrimitiveDrawing_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDPrimitiveDrawing_register(void);


#endif // ORG_ALLBINARY_GAME_LAYER_GDPRIMITIVEDRAWING_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_LAYER_GDPRIMITIVEDRAWING_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_LAYER_GDPRIMITIVEDRAWING_H_AFTER_STRUCT

#include "java/util/ArrayList.h"
#include "java/util/Arrays.h"
#include "org/allbinary/animation/Animation.h"
// #include "org/allbinary/graphics/color/BasicColorFactory.h"
#include "java/lang/Integer.h"

#if __has_include("org/allbinary/logic/communication/log/LogUtil.h")
#include "org/allbinary/logic/communication/log/LogUtil.h"
#endif
#if __has_include("org/allbinary/util/BasicArrayList.h")
#include "org/allbinary/util/BasicArrayList.h"
#endif
#if __has_include("org/allbinary/util/CircularIndexUtil.h")
#include "org/allbinary/util/CircularIndexUtil.h"
#endif


#endif // ORG_ALLBINARY_GAME_LAYER_GDPRIMITIVEDRAWING_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
