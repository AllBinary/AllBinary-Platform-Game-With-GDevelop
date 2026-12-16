#ifndef ORG_ALLBINARY_GAME_LAYOUT_GDOBJECT_H
#define ORG_ALLBINARY_GAME_LAYOUT_GDOBJECT_H
/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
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
// package org.allbinary.game.layout

#include <ctype.h>
#include <math.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <strings.h>
#include "allbinary_java.h"
typedef struct GDInitialVariables GDInitialVariables;
typedef struct BaseOffsetBehavior BaseOffsetBehavior;
typedef struct OffsetBehavior OffsetBehavior;
typedef struct GDConfig GDConfig;
typedef struct GDObjectStrings GDObjectStrings;
typedef struct Graphics Graphics;
typedef struct Features Features;
typedef struct GDGameLayer GDGameLayer;
typedef struct GDBehavior GDBehavior;
typedef struct GDBehaviorUtil GDBehaviorUtil;
typedef struct GPoint GPoint;
typedef struct GraphicsStrings GraphicsStrings;
typedef struct BasicColor BasicColor;
typedef struct BasicColorFactory BasicColorFactory;
typedef struct OpenGLFeatureFactory OpenGLFeatureFactory;
typedef struct CommonSeps CommonSeps;
typedef struct LogUtil LogUtil;
typedef struct StringMaker StringMaker;
typedef struct StringUtil StringUtil;
typedef struct NoDecimalTrigTable NoDecimalTrigTable;
typedef struct PositionStrings PositionStrings;
typedef struct CommonLabels CommonLabels;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
// #include "org/allbinary/AndroidUtil.h"
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDObject GDObject;
struct GDObject {
    LogUtil* logUtil;
    NoDecimalTrigTable* noDecimalTrigTable;
    GDInitialVariables* initialVariables;
    const char* name;
    const char* type;
    GDBehavior** behaviorArray;
    bool* isBehaviorEnabledArray;
    bool* hasBehaviorArray;
    BaseOffsetBehavior* offsetBehavior;
    int32_t xP;
    int32_t yP;
    int32_t zOrder;
    float rotationP;
    float rotationZP;
    int16_t angleP;
    int32_t movement_angle;
    float scaleX;
    float scaleY;
    float initScaleX;
    float initScaleY;
    float customScale;
    int32_t animation;
    float timeScale;
    float opacity;
    BasicColor* basicColor;
    int32_t widthAtInitialScale;
    int32_t heightAtInitialScale;
    int32_t width;
    int32_t height;
    int32_t halfWidth;
    int32_t halfHeight;
    bool updateSinceSetAngle;
    int32_t forceAngle;
    float offsetX;
    float offsetY;
};


GDObject* GDObject_new(int32_t width, int32_t height, const char* name, const char* type);

void GDObject_init(GDObject* this, int32_t width, int32_t height, const char* name, const char* type);

void GDObject_set(GDObject* this, const char* unknown, int32_t x, int32_t y, int32_t zOrder);

void GDObject_updateScale(GDObject* this, float scaleX, float scaleY);

void GDObject_updateSize(GDObject* this, int32_t width, int32_t height);

int32_t GDObject_ForceAngle(GDObject* this);

const char* GDObject_getAnimationFromIndex(GDObject* this, int32_t index);

const char* GDObject_getAnimation(GDObject* this, const char* animationName);

bool GDObject_setAnimation(GDObject* this, const char* animationName);

int32_t GDObject_Width(GDObject* this, Graphics* graphicsCanBeNull);

int32_t GDObject_Height(GDObject* this, Graphics* graphicsCanBeNull);

void GDObject_setX2_1(GDObject* this, double x);

void GDObject_setX2_2(GDObject* this, int32_t x);

void GDObject_setY2_1(GDObject* this, double y);

void GDObject_setY2_2(GDObject* this, int32_t y);

int32_t GDObject_X(GDObject* this);

int32_t GDObject_Y(GDObject* this);

int32_t GDObject_X2(GDObject* this);

int32_t GDObject_Y2(GDObject* this);

int32_t GDObject_PointX(GDObject* this, GPoint* point);

int32_t GDObject_PointY(GDObject* this, GPoint* point);

void GDObject_setAngle2(GDObject* this, int16_t angle);

void GDObject_setAngle3(GDObject* this, int16_t angle, GDGameLayer* gameLayer);

int16_t GDObject_Angle2(GDObject* this, GDGameLayer* gameLayer);

int16_t GDObject_Angle1(GDObject* this);

int32_t GDObject_Variable2_1(GDObject* this, int32_t value);

float GDObject_Variable2_2(GDObject* this, float value);

int32_t GDObject_VariableChildCount2_1(GDObject* this, int32_t* array);

int32_t GDObject_VariableChildCount2_2(GDObject* this, const char** array);

const char* GDObject_ObjectName(GDObject* this);

void GDObject_reset(GDObject* this);

GDBehavior* GDObject_getBehavior(GDObject* this, int32_t index);

const char* GDObject_toShortString(GDObject* this);

const char* GDObject_toString(GDObject* this);
#define GDObject_setX(...) JAVA_OVERLOADED(GDObject_setX, __VA_ARGS__)
#define GDObject_setX2(a1, a2) _Generic((a2), double: GDObject_setX2_1, default: GDObject_setX2_1, int32_t: GDObject_setX2_2)(a1, a2)
#define GDObject_setY(...) JAVA_OVERLOADED(GDObject_setY, __VA_ARGS__)
#define GDObject_setY2(a1, a2) _Generic((a2), double: GDObject_setY2_1, default: GDObject_setY2_1, int32_t: GDObject_setY2_2)(a1, a2)
#define GDObject_setAngle(...) JAVA_OVERLOADED(GDObject_setAngle, __VA_ARGS__)
#define GDObject_Angle(...) JAVA_OVERLOADED(GDObject_Angle, __VA_ARGS__)
#define GDObject_Variable(...) JAVA_OVERLOADED(GDObject_Variable, __VA_ARGS__)
#define GDObject_Variable2(a1, a2) _Generic((a2), int32_t: GDObject_Variable2_1, default: GDObject_Variable2_1, float: GDObject_Variable2_2)(a1, a2)
#define GDObject_VariableChildCount(...) JAVA_OVERLOADED(GDObject_VariableChildCount, __VA_ARGS__)
#define GDObject_VariableChildCount2(a1, a2) _Generic((a2), int32_t*: GDObject_VariableChildCount2_1, nullptr_t: GDObject_VariableChildCount2_1, const char**: GDObject_VariableChildCount2_2, default: GDObject_VariableChildCount2_2)(a1, a2)
#define GDObject_new4 GDObject_new
#define GDObject_init4 GDObject_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDObject_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDObject_register(void);


#endif // ORG_ALLBINARY_GAME_LAYOUT_GDOBJECT_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_LAYOUT_GDOBJECT_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_LAYOUT_GDOBJECT_H_AFTER_STRUCT

// #include "org/allbinary/AndroidUtil.h"

#if __has_include("org/allbinary/game/layer/behavior/GDBehavior.h")
#include "org/allbinary/game/layer/behavior/GDBehavior.h"
#endif
#if __has_include("org/allbinary/graphics/color/BasicColor.h")
#include "org/allbinary/graphics/color/BasicColor.h"
#endif
#if __has_include("org/allbinary/logic/communication/log/LogUtil.h")
#include "org/allbinary/logic/communication/log/LogUtil.h"
#endif
#if __has_include("org/allbinary/math/NoDecimalTrigTable.h")
#include "org/allbinary/math/NoDecimalTrigTable.h"
#endif
#if __has_include("org/allbinary/game/layout/GDInitialVariables.h")
#include "org/allbinary/game/layout/GDInitialVariables.h"
#endif
#if __has_include("org/allbinary/game/layout/BaseOffsetBehavior.h")
#include "org/allbinary/game/layout/BaseOffsetBehavior.h"
#endif

#if __has_include("org/allbinary/game/layer/behavior/GDBehavior.h")
#include "org/allbinary/game/layer/behavior/GDBehavior.h"
#endif

#endif // ORG_ALLBINARY_GAME_LAYOUT_GDOBJECT_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
