#ifndef ORG_ALLBINARY_GAME_LAYOUT_GDUTIL_H
#define ORG_ALLBINARY_GAME_LAYOUT_GDUTIL_H
/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2026 AllBinary 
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
typedef struct GDSceneGlobals GDSceneGlobals;
typedef struct BasicColor BasicColor;
typedef struct BasicColorFactory BasicColorFactory;
typedef struct GameGlobalsFactory GameGlobalsFactory;
typedef struct GDStructure GDStructure;
typedef struct MyRandomFactory MyRandomFactory;
typedef struct GameTickDisplayInfoSingleton GameTickDisplayInfoSingleton;
typedef struct SmallIntegerSingletonFactory SmallIntegerSingletonFactory;
typedef struct StringMaker StringMaker;
typedef struct CommonSeps CommonSeps;
typedef struct GameTickTimeDelayHelper GameTickTimeDelayHelper;
typedef struct TimeDelayHelper TimeDelayHelper;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "java/util/Date.h"
#include "java/lang/System.h"
#include "java/lang/Integer.h"
#include "java/lang/Long.h"
#include "java/lang/Float.h"
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDUtil GDUtil;
struct GDUtil {
    CommonSeps* commonSeps;
    SmallIntegerSingletonFactory* smallIntegerSingletonFactory;
    MyRandomFactory* randomFactory;
    GameGlobalsFactory* gameGlobalsFactory;
    GameTickDisplayInfoSingleton* gameTickDisplayInfoSingleton;
    GameTickTimeDelayHelper* globalsGameTickTimeDelayHelper;
    bool adaptResolution;
    const char* resizeMode;
    int32_t resolutionWidth;
    int32_t resolutionHeight;
    const char* currentSceneName;
    StringMaker* fStringMaker;
};
extern const JavaRefs GDUtil_refs;


GDUtil* GDUtil_new(void);
void GDUtil_init(GDUtil* this);
#define GDUtil_new0 GDUtil_new
#define GDUtil_init0 GDUtil_init

GDUtil* GDUtil_getInstance(void);

double GDUtil_TimeDelta(GDUtil* this);

void GDUtil_setAdaptResolution(GDUtil* this, bool enabled, int32_t projectWidth, int32_t projectHeight);

void GDUtil_setResizeMode(GDUtil* this, const char* mode);

bool GDUtil_mouseInsideCanvas(GDUtil* this);

void GDUtil_setResolution(GDUtil* this, int32_t width, int32_t height);

void GDUtil_resetResolution(GDUtil* this);

int32_t GDUtil_ScreenWidth(GDUtil* this);

void GDUtil_setCurrentSceneName(GDUtil* this, const char* name);

const char* GDUtil_CurrentSceneName(GDUtil* this);

int32_t GDUtil_SceneWindowWidth(GDUtil* this);

float GDUtil_getWindowHeightScale(GDUtil* this, int32_t designHeight);

int32_t GDUtil_SceneWindowHeight(GDUtil* this);

BasicColor* GDUtil_createTint(GDUtil* this, int32_t argb);

int32_t GDUtil_RandomInRange(GDUtil* this, int32_t a, int32_t b);

int32_t GDUtil_CameraBorderLeft1(GDUtil* this);

int32_t GDUtil_CameraBorderLeft2(GDUtil* this, const char* layer);

int32_t GDUtil_CameraBorderTop2(GDUtil* this, const char* layer);

int32_t GDUtil_CameraBorderBottom2(GDUtil* this, const char* layer);

double GDUtil_CameraZoom(GDUtil* this, const char* layer, int32_t camera);

int32_t GDUtil_CameraBorderLeft3(GDUtil* this, const char* layer, int32_t camera);

int32_t GDUtil_CameraBorderTop3(GDUtil* this, const char* layer, int32_t camera);

int32_t GDUtil_CameraBorderRight3(GDUtil* this, const char* layer, int32_t camera);

int32_t GDUtil_CameraBorderBottom3(GDUtil* this, const char* layer, int32_t camera);

int32_t GDUtil_CameraBorderTop1(GDUtil* this);

int32_t GDUtil_CameraBorderRight1(GDUtil* this);

int32_t GDUtil_CameraBorderRight2(GDUtil* this, const char* layer);

int32_t GDUtil_CameraBorderBottom1(GDUtil* this);

int32_t GDUtil_CursorX1(GDUtil* this);

int32_t GDUtil_CursorY1(GDUtil* this);

int32_t GDUtil_CursorX3(GDUtil* this, const char* layer, int32_t camera);

int32_t GDUtil_CursorY3(GDUtil* this, const char* layer, int32_t camera);

int32_t GDUtil_Random2_1(GDUtil* this, int32_t range);

double GDUtil_DistanceBetweenPositions(GDUtil* this, double x, double y, double otherX, double otherY);

int32_t GDUtil_lerp(GDUtil* this, int32_t start, int32_t end, double fraction);

double GDUtil_RandomWithStep4_1(GDUtil* this, double min, double max, double step);

int32_t GDUtil_RandomWithStep4_2(GDUtil* this, int32_t min, int32_t max, int32_t step);

float GDUtil_RandomFloat(GDUtil* this, double range);

float GDUtil_Random2_2(GDUtil* this, double range);

float GDUtil_RandomFloatInRange3_1(GDUtil* this, double min, double max);

float GDUtil_RandomFloatInRange3_2(GDUtil* this, float min, float max);

int32_t GDUtil_Variable2_1(GDUtil* this, int32_t value);

float GDUtil_Variable2_2(GDUtil* this, float value);

double GDUtil_Variable2_3(GDUtil* this, double value);

const char* GDUtil_Variable2_4(GDUtil* this, const char* value);

const char* GDUtil_VariableString2_1(GDUtil* this, const char* string);

const char* GDUtil_VariableString2_2(GDUtil* this, void* anyType);

int32_t GDUtil_VariableString2_3(GDUtil* this, int32_t value);

int32_t GDUtil_VariableChildCount2_1(GDUtil* this, const char** array);

int32_t GDUtil_VariableChildCount2_2(GDUtil* this, int32_t* array);

const char* GDUtil_GlobalVariable2_1(GDUtil* this, const char* value);

float GDUtil_GlobalVariable2_2(GDUtil* this, float value);

int64_t GDUtil_GlobalVariable2_3(GDUtil* this, int64_t value);

int32_t GDUtil_GlobalVariable2_4(GDUtil* this, int32_t value);

const char* GDUtil_GlobalVariableString2_1(GDUtil* this, int32_t value);

const char* GDUtil_GlobalVariableString2_2(GDUtil* this, int64_t value);

const char* GDUtil_GlobalVariableString2_3(GDUtil* this, const char* value);

int32_t GDUtil_GlobalVariableChildCount2_1(GDUtil* this, const char** array);

int32_t GDUtil_GlobalVariableChildCount2_2(GDUtil* this, int32_t* array);

int32_t GDUtil_GlobalVariableChildCount2_3(GDUtil* this, int64_t* array);

const char* GDUtil_GlobalVarToJSON2_1(GDUtil* this, const char* value);

const char* GDUtil_GlobalVarToJSON2_2(GDUtil* this, int32_t value);

const char* GDUtil_GlobalVarToJSON2_3(GDUtil* this, int64_t value);

int32_t GDUtil_ToJSONType(GDUtil* this, GDStructure* value);

const char* GDUtil_ToJSON2_1(GDUtil* this, GDStructure* value);

const char* GDUtil_ToJSON2_2(GDUtil* this, const char* value);

const char* GDUtil_ToJSON2_3(GDUtil* this, int32_t value);

const char* GDUtil_ToJSON2_4(GDUtil* this, int64_t value);

int32_t GDUtil_SceneInstancesCount(GDUtil* this, int32_t size);

int32_t GDUtil_MouseX1(GDUtil* this);

int32_t GDUtil_MouseY1(GDUtil* this);

int32_t GDUtil_MouseX3(GDUtil* this, const char* layer, int32_t camera);

int32_t GDUtil_MouseY3(GDUtil* this, const char* layer, int32_t camera);

int32_t GDUtil_CameraCenterX1(GDUtil* this);

int32_t GDUtil_CameraCenterY1(GDUtil* this);

int32_t GDUtil_CameraCenterX2(GDUtil* this, const char* layer);

int32_t GDUtil_CameraCenterY2(GDUtil* this, const char* layer);

int32_t GDUtil_CameraCenterX3(GDUtil* this, const char* layer, int32_t camera);

int32_t GDUtil_CameraCenterY3(GDUtil* this, const char* layer, int32_t camera);

int32_t GDUtil_CameraX1(GDUtil* this);

int32_t GDUtil_CameraX3(GDUtil* this, const char* layer, int32_t camera);

int32_t GDUtil_CameraY(GDUtil* this, const char* layer, int32_t camera);

int32_t GDUtil_CameraWidth1(GDUtil* this);

int32_t GDUtil_CameraHeight1(GDUtil* this);

int32_t GDUtil_CameraWidth3(GDUtil* this, const char* layer, int32_t camera);

int32_t GDUtil_CameraHeight3(GDUtil* this, const char* layer, int32_t camera);

int64_t GDUtil_TimerElapsedTime(GDUtil* this, TimeDelayHelper* timeDelayHelper);

int32_t GDUtil_GetArgumentAsNumber(GDUtil* this, int32_t value);

int32_t GDUtil_trunc(GDUtil* this, double value);

int32_t GDUtil_floor2_1(GDUtil* this, int32_t value);

float GDUtil_floor2_2(GDUtil* this, int64_t value);

float GDUtil_floor2_3(GDUtil* this, float value);

int32_t GDUtil_floor2_4(GDUtil* this, double value);

float GDUtil_mod3_1(GDUtil* this, double value, double mod);

int32_t GDUtil_mod3_2(GDUtil* this, int32_t value, int32_t mod);

double GDUtil_XFromAngleAndDistance(GDUtil* this, double degrees, double distance);

double GDUtil_YFromAngleAndDistance(GDUtil* this, double degrees, double distance);

double GDUtil_AngleDifference(GDUtil* this, double first, double second);

double GDUtil_AngleBetweenPositions(GDUtil* this, double x1, double y1, double x2, double y2);

int32_t GDUtil_clamp(GDUtil* this, int32_t value, int32_t minimum, int32_t maximum);

int32_t GDUtil_round2_1(GDUtil* this, int32_t value);

int64_t GDUtil_round2_2(GDUtil* this, int64_t value);

int64_t GDUtil_round2_3(GDUtil* this, double value);

float GDUtil_round2_4(GDUtil* this, float value);

int32_t GDUtil_abs2_1(GDUtil* this, int32_t value);

double GDUtil_abs2_2(GDUtil* this, double value);

float GDUtil_abs2_3(GDUtil* this, float value);

double GDUtil_log2(GDUtil* this, int32_t value);

double GDUtil_sqrt(GDUtil* this, double value);

double GDUtil_sin(GDUtil* this, double angle);

double GDUtil_cos(GDUtil* this, double angle);

double GDUtil_min3_1(GDUtil* this, double first, double second);

double GDUtil_max3_1(GDUtil* this, double first, double second);

int32_t GDUtil_min3_2(GDUtil* this, int32_t min, int32_t max);

int32_t GDUtil_max3_2(GDUtil* this, int32_t min, int32_t max);

int32_t GDUtil_ceil(GDUtil* this, double value);

double GDUtil_ToRad(GDUtil* this, double angdeg);

int64_t GDUtil_Time(GDUtil* this, const char* field);

int64_t GDUtil_TimeFromStart(GDUtil* this);

const char* GDUtil_NewLine(GDUtil* this);

int32_t GDUtil_LastTouchId(GDUtil* this);

int32_t GDUtil_LastEndedTouchId(GDUtil* this);

int32_t GDUtil_StartedTouchCount(GDUtil* this);

int32_t GDUtil_StartedTouchId(GDUtil* this, int32_t index);

int32_t GDUtil_TouchX2(GDUtil* this, int32_t touchId);

int32_t GDUtil_TouchY2(GDUtil* this, int32_t touchId);

int32_t GDUtil_TouchX4(GDUtil* this, int32_t touchId, const char* name, int32_t unknown);

int32_t GDUtil_TouchY4(GDUtil* this, int32_t touchId, const char* name, int32_t unknown);

float GDUtil_ToNumber(GDUtil* this, const char* string);

int32_t GDUtil_StrLength(GDUtil* this, const char* string);

int32_t GDUtil_StrFind(GDUtil* this, const char* string, const char* key);

const char* GDUtil_StrReplaceAll(GDUtil* this, const char* string, const char* find, const char* replace);

const char* GDUtil_SubStr(GDUtil* this, const char* string, int32_t startIndex, int32_t endIndex);

const char* GDUtil_ToString2_1(GDUtil* this, const char* value);

const char* GDUtil_ToString2_2(GDUtil* this, int32_t value);

const char* GDUtil_ToString2_3(GDUtil* this, int64_t value);

const char* GDUtil_LargeNumberToString2_1(GDUtil* this, int64_t value);

const char* GDUtil_LargeNumberToString2_2(GDUtil* this, float value);

const char* GDUtil_ToString2_4(GDUtil* this, float value);

int32_t GDUtil_ToNotString(GDUtil* this, int32_t value);
#define GDUtil_CameraBorderLeft(...) JAVA_OVERLOADED(GDUtil_CameraBorderLeft, __VA_ARGS__)
#define GDUtil_CameraBorderTop(...) JAVA_OVERLOADED(GDUtil_CameraBorderTop, __VA_ARGS__)
#define GDUtil_CameraBorderBottom(...) JAVA_OVERLOADED(GDUtil_CameraBorderBottom, __VA_ARGS__)
#define GDUtil_CameraBorderRight(...) JAVA_OVERLOADED(GDUtil_CameraBorderRight, __VA_ARGS__)
#define GDUtil_CursorX(...) JAVA_OVERLOADED(GDUtil_CursorX, __VA_ARGS__)
#define GDUtil_CursorY(...) JAVA_OVERLOADED(GDUtil_CursorY, __VA_ARGS__)
#define GDUtil_Random(...) JAVA_OVERLOADED(GDUtil_Random, __VA_ARGS__)
#define GDUtil_Random2(a1, a2) _Generic((a2), int32_t: GDUtil_Random2_1, default: GDUtil_Random2_1, double: GDUtil_Random2_2, long: GDUtil_Random2_2, long long: GDUtil_Random2_2, float: GDUtil_Random2_2)(a1, a2)
#define GDUtil_RandomWithStep(...) JAVA_OVERLOADED(GDUtil_RandomWithStep, __VA_ARGS__)
#define GDUtil_RandomWithStep4(a1, a2, a3, a4) _Generic((a2), double: GDUtil_RandomWithStep4_1, default: GDUtil_RandomWithStep4_1, int32_t: _Generic((a3), double: GDUtil_RandomWithStep4_1, default: GDUtil_RandomWithStep4_1, int32_t: _Generic((a4), double: GDUtil_RandomWithStep4_1, default: GDUtil_RandomWithStep4_1, int32_t: GDUtil_RandomWithStep4_2, int8_t: GDUtil_RandomWithStep4_2, int16_t: GDUtil_RandomWithStep4_2, uint16_t: GDUtil_RandomWithStep4_2), int8_t: _Generic((a4), double: GDUtil_RandomWithStep4_1, default: GDUtil_RandomWithStep4_1, int32_t: GDUtil_RandomWithStep4_2, int8_t: GDUtil_RandomWithStep4_2, int16_t: GDUtil_RandomWithStep4_2, uint16_t: GDUtil_RandomWithStep4_2), int16_t: _Generic((a4), double: GDUtil_RandomWithStep4_1, default: GDUtil_RandomWithStep4_1, int32_t: GDUtil_RandomWithStep4_2, int8_t: GDUtil_RandomWithStep4_2, int16_t: GDUtil_RandomWithStep4_2, uint16_t: GDUtil_RandomWithStep4_2), uint16_t: _Generic((a4), double: GDUtil_RandomWithStep4_1, default: GDUtil_RandomWithStep4_1, int32_t: GDUtil_RandomWithStep4_2, int8_t: GDUtil_RandomWithStep4_2, int16_t: GDUtil_RandomWithStep4_2, uint16_t: GDUtil_RandomWithStep4_2)), int8_t: _Generic((a3), double: GDUtil_RandomWithStep4_1, default: GDUtil_RandomWithStep4_1, int32_t: _Generic((a4), double: GDUtil_RandomWithStep4_1, default: GDUtil_RandomWithStep4_1, int32_t: GDUtil_RandomWithStep4_2, int8_t: GDUtil_RandomWithStep4_2, int16_t: GDUtil_RandomWithStep4_2, uint16_t: GDUtil_RandomWithStep4_2), int8_t: _Generic((a4), double: GDUtil_RandomWithStep4_1, default: GDUtil_RandomWithStep4_1, int32_t: GDUtil_RandomWithStep4_2, int8_t: GDUtil_RandomWithStep4_2, int16_t: GDUtil_RandomWithStep4_2, uint16_t: GDUtil_RandomWithStep4_2), int16_t: _Generic((a4), double: GDUtil_RandomWithStep4_1, default: GDUtil_RandomWithStep4_1, int32_t: GDUtil_RandomWithStep4_2, int8_t: GDUtil_RandomWithStep4_2, int16_t: GDUtil_RandomWithStep4_2, uint16_t: GDUtil_RandomWithStep4_2), uint16_t: _Generic((a4), double: GDUtil_RandomWithStep4_1, default: GDUtil_RandomWithStep4_1, int32_t: GDUtil_RandomWithStep4_2, int8_t: GDUtil_RandomWithStep4_2, int16_t: GDUtil_RandomWithStep4_2, uint16_t: GDUtil_RandomWithStep4_2)), int16_t: _Generic((a3), double: GDUtil_RandomWithStep4_1, default: GDUtil_RandomWithStep4_1, int32_t: _Generic((a4), double: GDUtil_RandomWithStep4_1, default: GDUtil_RandomWithStep4_1, int32_t: GDUtil_RandomWithStep4_2, int8_t: GDUtil_RandomWithStep4_2, int16_t: GDUtil_RandomWithStep4_2, uint16_t: GDUtil_RandomWithStep4_2), int8_t: _Generic((a4), double: GDUtil_RandomWithStep4_1, default: GDUtil_RandomWithStep4_1, int32_t: GDUtil_RandomWithStep4_2, int8_t: GDUtil_RandomWithStep4_2, int16_t: GDUtil_RandomWithStep4_2, uint16_t: GDUtil_RandomWithStep4_2), int16_t: _Generic((a4), double: GDUtil_RandomWithStep4_1, default: GDUtil_RandomWithStep4_1, int32_t: GDUtil_RandomWithStep4_2, int8_t: GDUtil_RandomWithStep4_2, int16_t: GDUtil_RandomWithStep4_2, uint16_t: GDUtil_RandomWithStep4_2), uint16_t: _Generic((a4), double: GDUtil_RandomWithStep4_1, default: GDUtil_RandomWithStep4_1, int32_t: GDUtil_RandomWithStep4_2, int8_t: GDUtil_RandomWithStep4_2, int16_t: GDUtil_RandomWithStep4_2, uint16_t: GDUtil_RandomWithStep4_2)), uint16_t: _Generic((a3), double: GDUtil_RandomWithStep4_1, default: GDUtil_RandomWithStep4_1, int32_t: _Generic((a4), double: GDUtil_RandomWithStep4_1, default: GDUtil_RandomWithStep4_1, int32_t: GDUtil_RandomWithStep4_2, int8_t: GDUtil_RandomWithStep4_2, int16_t: GDUtil_RandomWithStep4_2, uint16_t: GDUtil_RandomWithStep4_2), int8_t: _Generic((a4), double: GDUtil_RandomWithStep4_1, default: GDUtil_RandomWithStep4_1, int32_t: GDUtil_RandomWithStep4_2, int8_t: GDUtil_RandomWithStep4_2, int16_t: GDUtil_RandomWithStep4_2, uint16_t: GDUtil_RandomWithStep4_2), int16_t: _Generic((a4), double: GDUtil_RandomWithStep4_1, default: GDUtil_RandomWithStep4_1, int32_t: GDUtil_RandomWithStep4_2, int8_t: GDUtil_RandomWithStep4_2, int16_t: GDUtil_RandomWithStep4_2, uint16_t: GDUtil_RandomWithStep4_2), uint16_t: _Generic((a4), double: GDUtil_RandomWithStep4_1, default: GDUtil_RandomWithStep4_1, int32_t: GDUtil_RandomWithStep4_2, int8_t: GDUtil_RandomWithStep4_2, int16_t: GDUtil_RandomWithStep4_2, uint16_t: GDUtil_RandomWithStep4_2)))(a1, a2, a3, a4)
#define GDUtil_RandomFloatInRange(...) JAVA_OVERLOADED(GDUtil_RandomFloatInRange, __VA_ARGS__)
#define GDUtil_RandomFloatInRange3(a1, a2, a3) _Generic((a2), double: GDUtil_RandomFloatInRange3_1, default: GDUtil_RandomFloatInRange3_1, float: _Generic((a3), double: GDUtil_RandomFloatInRange3_1, default: GDUtil_RandomFloatInRange3_1, float: GDUtil_RandomFloatInRange3_2, int8_t: GDUtil_RandomFloatInRange3_2, int16_t: GDUtil_RandomFloatInRange3_2, uint16_t: GDUtil_RandomFloatInRange3_2, int32_t: GDUtil_RandomFloatInRange3_2, long: GDUtil_RandomFloatInRange3_2, long long: GDUtil_RandomFloatInRange3_2), int8_t: _Generic((a3), double: GDUtil_RandomFloatInRange3_1, default: GDUtil_RandomFloatInRange3_1, float: GDUtil_RandomFloatInRange3_2, int8_t: GDUtil_RandomFloatInRange3_2, int16_t: GDUtil_RandomFloatInRange3_2, uint16_t: GDUtil_RandomFloatInRange3_2, int32_t: GDUtil_RandomFloatInRange3_2, long: GDUtil_RandomFloatInRange3_2, long long: GDUtil_RandomFloatInRange3_2), int16_t: _Generic((a3), double: GDUtil_RandomFloatInRange3_1, default: GDUtil_RandomFloatInRange3_1, float: GDUtil_RandomFloatInRange3_2, int8_t: GDUtil_RandomFloatInRange3_2, int16_t: GDUtil_RandomFloatInRange3_2, uint16_t: GDUtil_RandomFloatInRange3_2, int32_t: GDUtil_RandomFloatInRange3_2, long: GDUtil_RandomFloatInRange3_2, long long: GDUtil_RandomFloatInRange3_2), uint16_t: _Generic((a3), double: GDUtil_RandomFloatInRange3_1, default: GDUtil_RandomFloatInRange3_1, float: GDUtil_RandomFloatInRange3_2, int8_t: GDUtil_RandomFloatInRange3_2, int16_t: GDUtil_RandomFloatInRange3_2, uint16_t: GDUtil_RandomFloatInRange3_2, int32_t: GDUtil_RandomFloatInRange3_2, long: GDUtil_RandomFloatInRange3_2, long long: GDUtil_RandomFloatInRange3_2), int32_t: _Generic((a3), double: GDUtil_RandomFloatInRange3_1, default: GDUtil_RandomFloatInRange3_1, float: GDUtil_RandomFloatInRange3_2, int8_t: GDUtil_RandomFloatInRange3_2, int16_t: GDUtil_RandomFloatInRange3_2, uint16_t: GDUtil_RandomFloatInRange3_2, int32_t: GDUtil_RandomFloatInRange3_2, long: GDUtil_RandomFloatInRange3_2, long long: GDUtil_RandomFloatInRange3_2), long: _Generic((a3), double: GDUtil_RandomFloatInRange3_1, default: GDUtil_RandomFloatInRange3_1, float: GDUtil_RandomFloatInRange3_2, int8_t: GDUtil_RandomFloatInRange3_2, int16_t: GDUtil_RandomFloatInRange3_2, uint16_t: GDUtil_RandomFloatInRange3_2, int32_t: GDUtil_RandomFloatInRange3_2, long: GDUtil_RandomFloatInRange3_2, long long: GDUtil_RandomFloatInRange3_2), long long: _Generic((a3), double: GDUtil_RandomFloatInRange3_1, default: GDUtil_RandomFloatInRange3_1, float: GDUtil_RandomFloatInRange3_2, int8_t: GDUtil_RandomFloatInRange3_2, int16_t: GDUtil_RandomFloatInRange3_2, uint16_t: GDUtil_RandomFloatInRange3_2, int32_t: GDUtil_RandomFloatInRange3_2, long: GDUtil_RandomFloatInRange3_2, long long: GDUtil_RandomFloatInRange3_2))(a1, a2, a3)
#define GDUtil_Variable(...) JAVA_OVERLOADED(GDUtil_Variable, __VA_ARGS__)
#define GDUtil_Variable2(a1, a2) _Generic((a2), int32_t: GDUtil_Variable2_1, default: GDUtil_Variable2_1, float: GDUtil_Variable2_2, long: GDUtil_Variable2_2, long long: GDUtil_Variable2_2, double: GDUtil_Variable2_3, const char*: GDUtil_Variable2_4, char*: GDUtil_Variable2_4, nullptr_t: GDUtil_Variable2_4)(a1, a2)
#define GDUtil_VariableString(...) JAVA_OVERLOADED(GDUtil_VariableString, __VA_ARGS__)
#define GDUtil_VariableString2(a1, a2) _Generic((a2), const char*: GDUtil_VariableString2_1, char*: GDUtil_VariableString2_1, nullptr_t: GDUtil_VariableString2_1, void*: GDUtil_VariableString2_2, default: GDUtil_VariableString2_2, int32_t: GDUtil_VariableString2_3, int8_t: GDUtil_VariableString2_3, int16_t: GDUtil_VariableString2_3, long: GDUtil_VariableString2_3, uint16_t: GDUtil_VariableString2_3, bool: GDUtil_VariableString2_3, float: GDUtil_VariableString2_3, double: GDUtil_VariableString2_3, long long: GDUtil_VariableString2_3)(a1, a2)
#define GDUtil_VariableChildCount(...) JAVA_OVERLOADED(GDUtil_VariableChildCount, __VA_ARGS__)
#define GDUtil_VariableChildCount2(a1, a2) _Generic((a2), const char**: GDUtil_VariableChildCount2_1, nullptr_t: GDUtil_VariableChildCount2_1, int32_t*: GDUtil_VariableChildCount2_2, default: GDUtil_VariableChildCount2_2)(a1, a2)
#define GDUtil_GlobalVariable(...) JAVA_OVERLOADED(GDUtil_GlobalVariable, __VA_ARGS__)
#define GDUtil_GlobalVariable2(a1, a2) _Generic((a2), const char*: GDUtil_GlobalVariable2_1, char*: GDUtil_GlobalVariable2_1, nullptr_t: GDUtil_GlobalVariable2_1, float: GDUtil_GlobalVariable2_2, default: GDUtil_GlobalVariable2_2, long: GDUtil_GlobalVariable2_3, long long: GDUtil_GlobalVariable2_3, int32_t: GDUtil_GlobalVariable2_4, int8_t: GDUtil_GlobalVariable2_4, int16_t: GDUtil_GlobalVariable2_4, uint16_t: GDUtil_GlobalVariable2_4)(a1, a2)
#define GDUtil_GlobalVariableString(...) JAVA_OVERLOADED(GDUtil_GlobalVariableString, __VA_ARGS__)
#define GDUtil_GlobalVariableString2(a1, a2) _Generic((a2), int32_t: GDUtil_GlobalVariableString2_1, default: GDUtil_GlobalVariableString2_1, long: GDUtil_GlobalVariableString2_2, long long: GDUtil_GlobalVariableString2_2, const char*: GDUtil_GlobalVariableString2_3, char*: GDUtil_GlobalVariableString2_3, nullptr_t: GDUtil_GlobalVariableString2_3)(a1, a2)
#define GDUtil_GlobalVariableChildCount(...) JAVA_OVERLOADED(GDUtil_GlobalVariableChildCount, __VA_ARGS__)
#define GDUtil_GlobalVariableChildCount2(a1, a2) _Generic((a2), const char**: GDUtil_GlobalVariableChildCount2_1, nullptr_t: GDUtil_GlobalVariableChildCount2_1, int32_t*: GDUtil_GlobalVariableChildCount2_2, int64_t*: GDUtil_GlobalVariableChildCount2_3, default: GDUtil_GlobalVariableChildCount2_3)(a1, a2)
#define GDUtil_GlobalVarToJSON(...) JAVA_OVERLOADED(GDUtil_GlobalVarToJSON, __VA_ARGS__)
#define GDUtil_GlobalVarToJSON2(a1, a2) _Generic((a2), const char*: GDUtil_GlobalVarToJSON2_1, char*: GDUtil_GlobalVarToJSON2_1, nullptr_t: GDUtil_GlobalVarToJSON2_1, int32_t: GDUtil_GlobalVarToJSON2_2, default: GDUtil_GlobalVarToJSON2_2, long: GDUtil_GlobalVarToJSON2_3, long long: GDUtil_GlobalVarToJSON2_3)(a1, a2)
#define GDUtil_ToJSON(...) JAVA_OVERLOADED(GDUtil_ToJSON, __VA_ARGS__)
#define GDUtil_ToJSON2(a1, a2) _Generic((a2), GDStructure*: GDUtil_ToJSON2_1, nullptr_t: GDUtil_ToJSON2_1, const char*: GDUtil_ToJSON2_2, char*: GDUtil_ToJSON2_2, int32_t: GDUtil_ToJSON2_3, default: GDUtil_ToJSON2_3, long: GDUtil_ToJSON2_4, long long: GDUtil_ToJSON2_4)(a1, a2)
#define GDUtil_MouseX(...) JAVA_OVERLOADED(GDUtil_MouseX, __VA_ARGS__)
#define GDUtil_MouseY(...) JAVA_OVERLOADED(GDUtil_MouseY, __VA_ARGS__)
#define GDUtil_CameraCenterX(...) JAVA_OVERLOADED(GDUtil_CameraCenterX, __VA_ARGS__)
#define GDUtil_CameraCenterY(...) JAVA_OVERLOADED(GDUtil_CameraCenterY, __VA_ARGS__)
#define GDUtil_CameraX(...) JAVA_OVERLOADED(GDUtil_CameraX, __VA_ARGS__)
#define GDUtil_CameraWidth(...) JAVA_OVERLOADED(GDUtil_CameraWidth, __VA_ARGS__)
#define GDUtil_CameraHeight(...) JAVA_OVERLOADED(GDUtil_CameraHeight, __VA_ARGS__)
#define GDUtil_floor(...) JAVA_OVERLOADED(GDUtil_floor, __VA_ARGS__)
#define GDUtil_floor2(a1, a2) _Generic((a2), int32_t: GDUtil_floor2_1, default: GDUtil_floor2_1, long: GDUtil_floor2_2, long long: GDUtil_floor2_2, float: GDUtil_floor2_3, double: GDUtil_floor2_4)(a1, a2)
#define GDUtil_mod(...) JAVA_OVERLOADED(GDUtil_mod, __VA_ARGS__)
#define GDUtil_mod3(a1, a2, a3) _Generic((a2), double: GDUtil_mod3_1, default: GDUtil_mod3_1, int32_t: _Generic((a3), double: GDUtil_mod3_1, default: GDUtil_mod3_1, int32_t: GDUtil_mod3_2, int8_t: GDUtil_mod3_2, int16_t: GDUtil_mod3_2, uint16_t: GDUtil_mod3_2), int8_t: _Generic((a3), double: GDUtil_mod3_1, default: GDUtil_mod3_1, int32_t: GDUtil_mod3_2, int8_t: GDUtil_mod3_2, int16_t: GDUtil_mod3_2, uint16_t: GDUtil_mod3_2), int16_t: _Generic((a3), double: GDUtil_mod3_1, default: GDUtil_mod3_1, int32_t: GDUtil_mod3_2, int8_t: GDUtil_mod3_2, int16_t: GDUtil_mod3_2, uint16_t: GDUtil_mod3_2), uint16_t: _Generic((a3), double: GDUtil_mod3_1, default: GDUtil_mod3_1, int32_t: GDUtil_mod3_2, int8_t: GDUtil_mod3_2, int16_t: GDUtil_mod3_2, uint16_t: GDUtil_mod3_2))(a1, a2, a3)
#define GDUtil_round(...) JAVA_OVERLOADED(GDUtil_round, __VA_ARGS__)
#define GDUtil_round2(a1, a2) _Generic((a2), int32_t: GDUtil_round2_1, default: GDUtil_round2_1, long: GDUtil_round2_2, long long: GDUtil_round2_2, double: GDUtil_round2_3, float: GDUtil_round2_4)(a1, a2)
#define GDUtil_abs(...) JAVA_OVERLOADED(GDUtil_abs, __VA_ARGS__)
#define GDUtil_abs2(a1, a2) _Generic((a2), int32_t: GDUtil_abs2_1, default: GDUtil_abs2_1, double: GDUtil_abs2_2, float: GDUtil_abs2_3, long: GDUtil_abs2_3, long long: GDUtil_abs2_3)(a1, a2)
#define GDUtil_min(...) JAVA_OVERLOADED(GDUtil_min, __VA_ARGS__)
#define GDUtil_min3(a1, a2, a3) _Generic((a2), double: GDUtil_min3_1, default: GDUtil_min3_1, int32_t: _Generic((a3), double: GDUtil_min3_1, default: GDUtil_min3_1, int32_t: GDUtil_min3_2, int8_t: GDUtil_min3_2, int16_t: GDUtil_min3_2, uint16_t: GDUtil_min3_2), int8_t: _Generic((a3), double: GDUtil_min3_1, default: GDUtil_min3_1, int32_t: GDUtil_min3_2, int8_t: GDUtil_min3_2, int16_t: GDUtil_min3_2, uint16_t: GDUtil_min3_2), int16_t: _Generic((a3), double: GDUtil_min3_1, default: GDUtil_min3_1, int32_t: GDUtil_min3_2, int8_t: GDUtil_min3_2, int16_t: GDUtil_min3_2, uint16_t: GDUtil_min3_2), uint16_t: _Generic((a3), double: GDUtil_min3_1, default: GDUtil_min3_1, int32_t: GDUtil_min3_2, int8_t: GDUtil_min3_2, int16_t: GDUtil_min3_2, uint16_t: GDUtil_min3_2))(a1, a2, a3)
#define GDUtil_max(...) JAVA_OVERLOADED(GDUtil_max, __VA_ARGS__)
#define GDUtil_max3(a1, a2, a3) _Generic((a2), double: GDUtil_max3_1, default: GDUtil_max3_1, int32_t: _Generic((a3), double: GDUtil_max3_1, default: GDUtil_max3_1, int32_t: GDUtil_max3_2, int8_t: GDUtil_max3_2, int16_t: GDUtil_max3_2, uint16_t: GDUtil_max3_2), int8_t: _Generic((a3), double: GDUtil_max3_1, default: GDUtil_max3_1, int32_t: GDUtil_max3_2, int8_t: GDUtil_max3_2, int16_t: GDUtil_max3_2, uint16_t: GDUtil_max3_2), int16_t: _Generic((a3), double: GDUtil_max3_1, default: GDUtil_max3_1, int32_t: GDUtil_max3_2, int8_t: GDUtil_max3_2, int16_t: GDUtil_max3_2, uint16_t: GDUtil_max3_2), uint16_t: _Generic((a3), double: GDUtil_max3_1, default: GDUtil_max3_1, int32_t: GDUtil_max3_2, int8_t: GDUtil_max3_2, int16_t: GDUtil_max3_2, uint16_t: GDUtil_max3_2))(a1, a2, a3)
#define GDUtil_TouchX(...) JAVA_OVERLOADED(GDUtil_TouchX, __VA_ARGS__)
#define GDUtil_TouchY(...) JAVA_OVERLOADED(GDUtil_TouchY, __VA_ARGS__)
#define GDUtil_ToString(...) JAVA_OVERLOADED(GDUtil_ToString, __VA_ARGS__)
#define GDUtil_ToString2(a1, a2) _Generic((a2), const char*: GDUtil_ToString2_1, char*: GDUtil_ToString2_1, nullptr_t: GDUtil_ToString2_1, int32_t: GDUtil_ToString2_2, default: GDUtil_ToString2_2, long: GDUtil_ToString2_3, long long: GDUtil_ToString2_3, float: GDUtil_ToString2_4)(a1, a2)
#define GDUtil_LargeNumberToString(...) JAVA_OVERLOADED(GDUtil_LargeNumberToString, __VA_ARGS__)
#define GDUtil_LargeNumberToString2(a1, a2) _Generic((a2), long: GDUtil_LargeNumberToString2_1, default: GDUtil_LargeNumberToString2_1, float: GDUtil_LargeNumberToString2_2)(a1, a2)
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDUtil_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDUtil_register(void);


#endif // ORG_ALLBINARY_GAME_LAYOUT_GDUTIL_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_LAYOUT_GDUTIL_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_LAYOUT_GDUTIL_H_AFTER_STRUCT

#include "java/util/Date.h"
#include "java/lang/System.h"
#include "java/lang/Integer.h"
#include "java/lang/Long.h"
#include "java/lang/Float.h"

#if __has_include("org/allbinary/canvas/GameGlobalsFactory.h")
#include "org/allbinary/canvas/GameGlobalsFactory.h"
#endif
#if __has_include("org/allbinary/game/rand/MyRandomFactory.h")
#include "org/allbinary/game/rand/MyRandomFactory.h"
#endif
#if __has_include("org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.h")
#include "org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.h"
#endif
#if __has_include("org/allbinary/logic/math/SmallIntegerSingletonFactory.h")
#include "org/allbinary/logic/math/SmallIntegerSingletonFactory.h"
#endif
#if __has_include("org/allbinary/logic/string/StringMaker.h")
#include "org/allbinary/logic/string/StringMaker.h"
#endif
#if __has_include("org/allbinary/string/CommonSeps.h")
#include "org/allbinary/string/CommonSeps.h"
#endif
#if __has_include("org/allbinary/time/GameTickTimeDelayHelper.h")
#include "org/allbinary/time/GameTickTimeDelayHelper.h"
#endif

#if __has_include("org/allbinary/graphics/color/BasicColor.h")
#include "org/allbinary/graphics/color/BasicColor.h"
#endif

#endif // ORG_ALLBINARY_GAME_LAYOUT_GDUTIL_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
