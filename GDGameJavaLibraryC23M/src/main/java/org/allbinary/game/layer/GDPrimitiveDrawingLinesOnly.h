#ifndef ORG_ALLBINARY_GAME_LAYER_GDPRIMITIVEDRAWINGLINESONLY_H
#define ORG_ALLBINARY_GAME_LAYER_GDPRIMITIVEDRAWINGLINESONLY_H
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
typedef struct LinePathAnimation LinePathAnimation;
typedef struct Graphics Graphics;
typedef struct Animation Animation;
typedef struct GPoint GPoint;
typedef struct PointFactory PointFactory;
typedef struct BasicColor BasicColor;
typedef struct AllBinaryLayer AllBinaryLayer;
typedef struct LogUtil LogUtil;
typedef struct BasicArrayList BasicArrayList;
typedef struct BasicArrayListD BasicArrayListD;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "org/allbinary/animation/Animation.h"
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDPrimitiveDrawingLinesOnly GDPrimitiveDrawingLinesOnly;
struct GDPrimitiveDrawingLinesOnly {
    Animation base;
    LogUtil* logUtil;
    PointFactory* pointFactory;
    AllBinaryLayer* NULL_ALLBINARY_LAYER;
    Animation* colorAnimation;
    LinePathAnimation* linePathAnimation;
    BasicArrayList* pointList;
};
extern const JavaRefs GDPrimitiveDrawingLinesOnly_refs;


GDPrimitiveDrawingLinesOnly* GDPrimitiveDrawingLinesOnly_new(void);
void GDPrimitiveDrawingLinesOnly_init(GDPrimitiveDrawingLinesOnly* this);
#define GDPrimitiveDrawingLinesOnly_new0 GDPrimitiveDrawingLinesOnly_new
#define GDPrimitiveDrawingLinesOnly_init0 GDPrimitiveDrawingLinesOnly_init

void GDPrimitiveDrawingLinesOnly_nextFrame(GDPrimitiveDrawingLinesOnly* this);

void GDPrimitiveDrawingLinesOnly_clear(GDPrimitiveDrawingLinesOnly* this);

void GDPrimitiveDrawingLinesOnly_addFillColor(GDPrimitiveDrawingLinesOnly* this, BasicColor* basicColor);

void GDPrimitiveDrawingLinesOnly_addLineV2(GDPrimitiveDrawingLinesOnly* this, int32_t x, int32_t y, int32_t x2, int32_t y2, int32_t thickness);

void GDPrimitiveDrawingLinesOnly_paintXY(GDPrimitiveDrawingLinesOnly* this, Graphics* graphics, int32_t x, int32_t y);

void GDPrimitiveDrawingLinesOnly_paintThreedXYZ(GDPrimitiveDrawingLinesOnly* this, Graphics* graphics, int32_t x, int32_t y, int32_t z);
#ifndef GDPrimitiveDrawingLinesOnly_setAlpha
#define GDPrimitiveDrawingLinesOnly_setAlpha Animation_setAlpha
#endif
#ifndef GDPrimitiveDrawingLinesOnly_isThreed
#define GDPrimitiveDrawingLinesOnly_isThreed Animation_isThreed
#endif
#ifndef GDPrimitiveDrawingLinesOnly_getBasicColorP
#define GDPrimitiveDrawingLinesOnly_getBasicColorP Animation_getBasicColorP
#endif
#ifndef GDPrimitiveDrawingLinesOnly_setBasicColorP
#define GDPrimitiveDrawingLinesOnly_setBasicColorP Animation_setBasicColorP
#endif
#ifndef GDPrimitiveDrawingLinesOnly_setBackgroundBasicColorP
#define GDPrimitiveDrawingLinesOnly_setBackgroundBasicColorP Animation_setBackgroundBasicColorP
#endif
#ifndef GDPrimitiveDrawingLinesOnly_getChangeBasicColor
#define GDPrimitiveDrawingLinesOnly_getChangeBasicColor Animation_getChangeBasicColor
#endif
#ifndef GDPrimitiveDrawingLinesOnly_changeBasicColor
#define GDPrimitiveDrawingLinesOnly_changeBasicColor Animation_changeBasicColor
#endif
#ifndef GDPrimitiveDrawingLinesOnly_getChangeColor
#define GDPrimitiveDrawingLinesOnly_getChangeColor Animation_getChangeColor
#endif
#ifndef GDPrimitiveDrawingLinesOnly_getColor
#define GDPrimitiveDrawingLinesOnly_getColor Animation_getColor
#endif
#ifndef GDPrimitiveDrawingLinesOnly_setScale
#define GDPrimitiveDrawingLinesOnly_setScale Animation_setScale
#endif
#ifndef GDPrimitiveDrawingLinesOnly_setMaxScale
#define GDPrimitiveDrawingLinesOnly_setMaxScale Animation_setMaxScale
#endif
#ifndef GDPrimitiveDrawingLinesOnly_set
#define GDPrimitiveDrawingLinesOnly_set Animation_set
#endif
#ifndef GDPrimitiveDrawingLinesOnly_setDx
#define GDPrimitiveDrawingLinesOnly_setDx Animation_setDx
#endif
#ifndef GDPrimitiveDrawingLinesOnly_getDx
#define GDPrimitiveDrawingLinesOnly_getDx Animation_getDx
#endif
#ifndef GDPrimitiveDrawingLinesOnly_setDy
#define GDPrimitiveDrawingLinesOnly_setDy Animation_setDy
#endif
#ifndef GDPrimitiveDrawingLinesOnly_getDy
#define GDPrimitiveDrawingLinesOnly_getDy Animation_getDy
#endif
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDPrimitiveDrawingLinesOnly_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDPrimitiveDrawingLinesOnly_register(void);


#endif // ORG_ALLBINARY_GAME_LAYER_GDPRIMITIVEDRAWINGLINESONLY_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_LAYER_GDPRIMITIVEDRAWINGLINESONLY_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_LAYER_GDPRIMITIVEDRAWINGLINESONLY_H_AFTER_STRUCT

#include "org/allbinary/animation/Animation.h"

#if __has_include("org/allbinary/graphics/PointFactory.h")
#include "org/allbinary/graphics/PointFactory.h"
#endif
#if __has_include("org/allbinary/layer/AllBinaryLayer.h")
#include "org/allbinary/layer/AllBinaryLayer.h"
#endif
#if __has_include("org/allbinary/logic/communication/log/LogUtil.h")
#include "org/allbinary/logic/communication/log/LogUtil.h"
#endif
#if __has_include("org/allbinary/util/BasicArrayList.h")
#include "org/allbinary/util/BasicArrayList.h"
#endif
#if __has_include("org/allbinary/game/layer/LinePathAnimation.h")
#include "org/allbinary/game/layer/LinePathAnimation.h"
#endif


#endif // ORG_ALLBINARY_GAME_LAYER_GDPRIMITIVEDRAWINGLINESONLY_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
