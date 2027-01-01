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
typedef struct GDVideoTimeline GDVideoTimeline;
typedef struct GDTurret GDTurret;
typedef struct OffsetBehavior OffsetBehavior;
typedef struct GDConfig GDConfig;
typedef struct GDObjectStrings GDObjectStrings;
typedef struct Graphics Graphics;
typedef struct Features Features;
typedef struct GDGameLayer GDGameLayer;
typedef struct GDWorldImage GDWorldImage;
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
#include "java/lang/System.h"
#include "java/lang/Double.h"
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
    int32_t placementDepthBase;
    const char* gdLayerName;
    GDWorldImage** sharedFrame;
    float rotationP;
    float rotationZP;
    int16_t angleP;
    int32_t movement_angle;
    float scaleX;
    float scaleY;
    float initScaleX;
    float initScaleY;
    float customScale;
    double maskAnchorX;
    double maskAnchorY;
    int32_t animation;
    GDVideoTimeline* video;
    GDTurret** turrets;
    float timeScale;
    float animationMixingDuration;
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
    double remainderX;
    double remainderY;
    double** centeredParts;
    double*** animationParts;
    bool orbitSurface;
    double boxOriginX;
    double boxOriginY;
    bool centerAtOrigin;
    float offsetX;
    float offsetY;
};
extern const JavaRefs GDObject_refs;

extern GDWorldImage** GDObject_NO_SHARED_FRAME;

GDObject* GDObject_new(int32_t width, int32_t height, const char* name, const char* type);

void GDObject_configureTurret(GDObject* this, const char* name, double minimum, double maximum, double speedMax, double acceleration, double deceleration, bool rotate);

GDTurret* GDObject_turret(GDObject* this, const char* name);

void GDObject_configureClip(GDObject* this, int32_t frames, int32_t strip, double rate, bool loop, double volume);

void GDObject_init(GDObject* this, int32_t width, int32_t height, const char* name, const char* type);

void GDObject_set5_1(GDObject* this, const char* unknown, double x, double y, int32_t zOrder);

void GDObject_set5_2(GDObject* this, const char* unknown, int32_t x, int32_t y, int32_t zOrder);

void GDObject_updateScale(GDObject* this, float scaleX, float scaleY);

void GDObject_updateSize(GDObject* this, int32_t width, int32_t height);

bool GDObject_hasEffect(GDObject* this, const char* name);

bool GDObject_usesMultipleDirections(GDObject* this);

int32_t GDObject_Direction(GDObject* this);

int32_t GDObject_Animation(GDObject* this);

int32_t GDObject_directionOrAngle(GDObject* this);

int32_t GDObject_ForceAngle(GDObject* this);

int32_t GDObject_animationFrameCount(GDObject* this);

bool GDObject_setAnimationByIndex(GDObject* this, int32_t index);

const char* GDObject_getAnimationFromIndex(GDObject* this, int32_t index);

const char* GDObject_getAnimation(GDObject* this, const char* animationName);

bool GDObject_setAnimation(GDObject* this, const char* animationName);

int32_t GDObject_Width(GDObject* this, Graphics* graphicsCanBeNull);

int32_t GDObject_Height(GDObject* this, Graphics* graphicsCanBeNull);

void GDObject_addX(GDObject* this, double change);

void GDObject_setX2_1(GDObject* this, double x);

void GDObject_setX2_2(GDObject* this, int32_t x);

void GDObject_addY(GDObject* this, double change);

void GDObject_setY2_1(GDObject* this, double y);

void GDObject_setY2_2(GDObject* this, int32_t y);

int32_t GDObject_X(GDObject* this);

int32_t GDObject_Y(GDObject* this);

int32_t GDObject_AngleToObject(GDObject* this, GDObject* other);

int32_t GDObject_AngleToPosition(GDObject* this, int32_t x, int32_t y);

int32_t GDObject_BoundingBoxLeft(GDObject* this);

int32_t GDObject_BoundingBoxBottom(GDObject* this);

int32_t GDObject_BoundingBoxTop(GDObject* this);

double GDObject_XFromAngleAndDistance(GDObject* this, double degrees, double distance);

double GDObject_YFromAngleAndDistance(GDObject* this, double degrees, double distance);

int32_t GDObject_BoundingBoxCenterX(GDObject* this);

int32_t GDObject_BoundingBoxCenterY(GDObject* this);

int32_t GDObject_BoundingBoxRight(GDObject* this);

float GDObject_ScaleX(GDObject* this);

float GDObject_ScaleY(GDObject* this);

double** GDObject_collisionParts(GDObject* this);

bool GDObject_intersectsCenteredParts(GDObject* this, GDObject* box);

void GDObject_rotateAboutOrigin(GDObject* this, double originX, double originY);

int32_t GDObject_CenterX(GDObject* this);

int32_t GDObject_CenterY(GDObject* this);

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
#define GDObject_set(...) JAVA_OVERLOADED(GDObject_set, __VA_ARGS__)
#define GDObject_set5(a1, a2, a3, a4, a5) _Generic((a3), double: GDObject_set5_1, default: GDObject_set5_1, int32_t: _Generic((a4), double: GDObject_set5_1, default: GDObject_set5_1, int32_t: GDObject_set5_2, int8_t: GDObject_set5_2, int16_t: GDObject_set5_2, uint16_t: GDObject_set5_2), int8_t: _Generic((a4), double: GDObject_set5_1, default: GDObject_set5_1, int32_t: GDObject_set5_2, int8_t: GDObject_set5_2, int16_t: GDObject_set5_2, uint16_t: GDObject_set5_2), int16_t: _Generic((a4), double: GDObject_set5_1, default: GDObject_set5_1, int32_t: GDObject_set5_2, int8_t: GDObject_set5_2, int16_t: GDObject_set5_2, uint16_t: GDObject_set5_2), uint16_t: _Generic((a4), double: GDObject_set5_1, default: GDObject_set5_1, int32_t: GDObject_set5_2, int8_t: GDObject_set5_2, int16_t: GDObject_set5_2, uint16_t: GDObject_set5_2))(a1, a2, a3, a4, a5)
#define GDObject_setX(...) JAVA_OVERLOADED(GDObject_setX, __VA_ARGS__)
#define GDObject_setX2(a1, a2) _Generic((a2), double: GDObject_setX2_1, default: GDObject_setX2_1, int32_t: GDObject_setX2_2, int8_t: GDObject_setX2_2, int16_t: GDObject_setX2_2, uint16_t: GDObject_setX2_2)(a1, a2)
#define GDObject_setY(...) JAVA_OVERLOADED(GDObject_setY, __VA_ARGS__)
#define GDObject_setY2(a1, a2) _Generic((a2), double: GDObject_setY2_1, default: GDObject_setY2_1, int32_t: GDObject_setY2_2, int8_t: GDObject_setY2_2, int16_t: GDObject_setY2_2, uint16_t: GDObject_setY2_2)(a1, a2)
#define GDObject_setAngle(...) JAVA_OVERLOADED(GDObject_setAngle, __VA_ARGS__)
#define GDObject_Angle(...) JAVA_OVERLOADED(GDObject_Angle, __VA_ARGS__)
#define GDObject_Variable(...) JAVA_OVERLOADED(GDObject_Variable, __VA_ARGS__)
#define GDObject_Variable2(a1, a2) _Generic((a2), int32_t: GDObject_Variable2_1, default: GDObject_Variable2_1, float: GDObject_Variable2_2, long: GDObject_Variable2_2, long long: GDObject_Variable2_2)(a1, a2)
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
#include "java/lang/System.h"
#include "java/lang/Double.h"

#if __has_include("org/allbinary/game/layer/GDWorldImage.h")
#include "org/allbinary/game/layer/GDWorldImage.h"
#endif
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
#if __has_include("org/allbinary/game/layout/GDVideoTimeline.h")
#include "org/allbinary/game/layout/GDVideoTimeline.h"
#endif
#if __has_include("org/allbinary/game/layout/GDTurret.h")
#include "org/allbinary/game/layout/GDTurret.h"
#endif

#if __has_include("org/allbinary/game/layer/behavior/GDBehavior.h")
#include "org/allbinary/game/layer/behavior/GDBehavior.h"
#endif

#endif // ORG_ALLBINARY_GAME_LAYOUT_GDOBJECT_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
