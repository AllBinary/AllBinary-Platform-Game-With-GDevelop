#ifndef ORG_ALLBINARY_GAME_LAYER_GDRECTONLYPRIMITIVEDRAWING_H
#define ORG_ALLBINARY_GAME_LAYER_GDRECTONLYPRIMITIVEDRAWING_H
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
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "org/allbinary/animation/Animation.h"
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDRectOnlyPrimitiveDrawing GDRectOnlyPrimitiveDrawing;
struct GDRectOnlyPrimitiveDrawing {
    Animation base;
    LogUtil* logUtil;
    ARectangleFilledAnimation* rectangleFilledAnimation;
    int32_t x;
    int32_t y;
};
extern const JavaRefs GDRectOnlyPrimitiveDrawing_refs;


GDRectOnlyPrimitiveDrawing* GDRectOnlyPrimitiveDrawing_new(void);
void GDRectOnlyPrimitiveDrawing_init(GDRectOnlyPrimitiveDrawing* this);
#define GDRectOnlyPrimitiveDrawing_new0 GDRectOnlyPrimitiveDrawing_new
#define GDRectOnlyPrimitiveDrawing_init0 GDRectOnlyPrimitiveDrawing_init

void GDRectOnlyPrimitiveDrawing_nextFrame(GDRectOnlyPrimitiveDrawing* this);

void GDRectOnlyPrimitiveDrawing_addFillColor(GDRectOnlyPrimitiveDrawing* this, BasicColor* basicColor);

void GDRectOnlyPrimitiveDrawing_addFillRectangle(GDRectOnlyPrimitiveDrawing* this, int32_t x, int32_t y, int32_t x2, int32_t y2);

void GDRectOnlyPrimitiveDrawing_paintXY(GDRectOnlyPrimitiveDrawing* this, Graphics* graphics, int32_t x, int32_t y);

void GDRectOnlyPrimitiveDrawing_paintThreedXYZ(GDRectOnlyPrimitiveDrawing* this, Graphics* graphics, int32_t x, int32_t y, int32_t z);
#ifndef GDRectOnlyPrimitiveDrawing_setAlpha
#define GDRectOnlyPrimitiveDrawing_setAlpha Animation_setAlpha
#endif
#ifndef GDRectOnlyPrimitiveDrawing_isThreed
#define GDRectOnlyPrimitiveDrawing_isThreed Animation_isThreed
#endif
#ifndef GDRectOnlyPrimitiveDrawing_getBasicColorP
#define GDRectOnlyPrimitiveDrawing_getBasicColorP Animation_getBasicColorP
#endif
#ifndef GDRectOnlyPrimitiveDrawing_setBasicColorP
#define GDRectOnlyPrimitiveDrawing_setBasicColorP Animation_setBasicColorP
#endif
#ifndef GDRectOnlyPrimitiveDrawing_setBackgroundBasicColorP
#define GDRectOnlyPrimitiveDrawing_setBackgroundBasicColorP Animation_setBackgroundBasicColorP
#endif
#ifndef GDRectOnlyPrimitiveDrawing_getChangeBasicColor
#define GDRectOnlyPrimitiveDrawing_getChangeBasicColor Animation_getChangeBasicColor
#endif
#ifndef GDRectOnlyPrimitiveDrawing_changeBasicColor
#define GDRectOnlyPrimitiveDrawing_changeBasicColor Animation_changeBasicColor
#endif
#ifndef GDRectOnlyPrimitiveDrawing_getChangeColor
#define GDRectOnlyPrimitiveDrawing_getChangeColor Animation_getChangeColor
#endif
#ifndef GDRectOnlyPrimitiveDrawing_getColor
#define GDRectOnlyPrimitiveDrawing_getColor Animation_getColor
#endif
#ifndef GDRectOnlyPrimitiveDrawing_setScale
#define GDRectOnlyPrimitiveDrawing_setScale Animation_setScale
#endif
#ifndef GDRectOnlyPrimitiveDrawing_setMaxScale
#define GDRectOnlyPrimitiveDrawing_setMaxScale Animation_setMaxScale
#endif
#ifndef GDRectOnlyPrimitiveDrawing_set
#define GDRectOnlyPrimitiveDrawing_set Animation_set
#endif
#ifndef GDRectOnlyPrimitiveDrawing_setDx
#define GDRectOnlyPrimitiveDrawing_setDx Animation_setDx
#endif
#ifndef GDRectOnlyPrimitiveDrawing_getDx
#define GDRectOnlyPrimitiveDrawing_getDx Animation_getDx
#endif
#ifndef GDRectOnlyPrimitiveDrawing_setDy
#define GDRectOnlyPrimitiveDrawing_setDy Animation_setDy
#endif
#ifndef GDRectOnlyPrimitiveDrawing_getDy
#define GDRectOnlyPrimitiveDrawing_getDy Animation_getDy
#endif
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDRectOnlyPrimitiveDrawing_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDRectOnlyPrimitiveDrawing_register(void);


#endif // ORG_ALLBINARY_GAME_LAYER_GDRECTONLYPRIMITIVEDRAWING_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_LAYER_GDRECTONLYPRIMITIVEDRAWING_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_LAYER_GDRECTONLYPRIMITIVEDRAWING_H_AFTER_STRUCT

#include "org/allbinary/animation/Animation.h"

#if __has_include("org/allbinary/animation/vector/ARectangleFilledAnimation.h")
#include "org/allbinary/animation/vector/ARectangleFilledAnimation.h"
#endif
#if __has_include("org/allbinary/logic/communication/log/LogUtil.h")
#include "org/allbinary/logic/communication/log/LogUtil.h"
#endif


#endif // ORG_ALLBINARY_GAME_LAYER_GDRECTONLYPRIMITIVEDRAWING_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
