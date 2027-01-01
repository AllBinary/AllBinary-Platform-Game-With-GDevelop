#ifndef ORG_ALLBINARY_GAME_LAYOUT_GDNODE_H
#define ORG_ALLBINARY_GAME_LAYOUT_GDNODE_H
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
typedef struct GDNodeStatsFactory GDNodeStatsFactory;
typedef struct BaseGDNodeStats BaseGDNodeStats;
typedef struct GDObject GDObject;
typedef struct GameKeyEvent GameKeyEvent;
typedef struct GDGameLayer GDGameLayer;
typedef struct MotionGestureInput MotionGestureInput;
typedef struct MotionGestureEvent MotionGestureEvent;
typedef struct NullUtil NullUtil;
typedef struct LogUtil LogUtil;
typedef struct CommonStrings CommonStrings;
typedef struct NullRunnable NullRunnable;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "java/lang/Integer.h"
#include "java/lang/Runnable.h"
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDNode GDNode;
struct GDNode {
    LogUtil* logUtil;
    CommonStrings* commonStrings;
    BaseGDNodeStats* nodeStatsFactory;
    Runnable* currentRunnable;
    bool matchedForElse;
    int32_t name;
};
extern const JavaRefs GDNode_refs;


GDNode* GDNode_new(int32_t name);

void GDNode_init(GDNode* this, int32_t name);

void GDNode_initMethod(GDNode* this);

void GDNode_reset(GDNode* this);

bool GDNode_process(GDNode* this);

bool GDNode_processExtensionParams(GDNode* this, void** objecArray, int32_t* intArray, int64_t* longArray, float* floatArray);

void GDNode_processStats(GDNode* this);

void GDNode_processStatsE(GDNode* this);

bool GDNode_processReleased1(GDNode* this);

void GDNode_processReleasedStats1(GDNode* this);

bool GDNode_processGameKey(GDNode* this, GameKeyEvent* gameKeyEvent);

bool GDNode_processReleased2_1(GDNode* this, GameKeyEvent* gameKeyEvent);

bool GDNode_processKeyAsInteger(GDNode* this, int32_t keyAsInteger);

bool GDNode_processReleased2_2(GDNode* this, int32_t keyAsInteger);

bool GDNode_processMotion(GDNode* this, MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput);

bool GDNode_processScrolling(GDNode* this, MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput);

void GDNode_processMotionStats(GDNode* this, MotionGestureEvent* motionGestureEvent);

bool GDNode_processIndex(GDNode* this, int32_t index);

void GDNode_processIndexStats(GDNode* this, int32_t index);

void GDNode_processEnd(GDNode* this);

void GDNode_processIndexEnd(GDNode* this, int32_t index, int32_t createIndex);

void GDNode_processEndStats(GDNode* this);

bool GDNode_processCreate(GDNode* this);

bool GDNode_processCreateWithGDObject(GDNode* this, GDObject* gdObject);

bool GDNode_processCreateByName(GDNode* this, GDObject* gdObject, const char* createString, int32_t createIndex);

bool GDNode_processCreateGD(GDNode* this, GDGameLayer** gameLayerArray);

void GDNode_processCreateStats(GDNode* this, GDObject* gdObject);

void GDNode_processReleasedStats2(GDNode* this, GDObject* gdObject);

bool GDNode_processGD(GDNode* this, GDGameLayer** gameLayerArray);

void GDNode_processGDStats(GDNode* this, GDGameLayer** gameLayerArray);

void GDNode_processGDGameLayer(GDNode* this, GDGameLayer* gameLayer, int32_t x, int32_t y);

void GDNode_processGDObject(GDNode* this, GDObject* gdObject, int32_t x, int32_t y);

void GDNode_processSub(GDNode* this);

void GDNode_processMotionSub(GDNode* this, MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput);

void GDNode_processArraySub(GDNode* this, GDGameLayer** gameLayerArray);

bool GDNode_processC(GDNode* this);

void* GDNode_getReturnValue(GDNode* this);

int64_t GDNode_getName(GDNode* this);
#define GDNode_processReleased(...) JAVA_OVERLOADED(GDNode_processReleased, __VA_ARGS__)
#define GDNode_processReleased2(a1, a2) _Generic((a2), GameKeyEvent*: GDNode_processReleased2_1, default: GDNode_processReleased2_1, nullptr_t: GDNode_processReleased2_1, int32_t: GDNode_processReleased2_2, int8_t: GDNode_processReleased2_2, int16_t: GDNode_processReleased2_2, long: GDNode_processReleased2_2, uint16_t: GDNode_processReleased2_2, bool: GDNode_processReleased2_2, float: GDNode_processReleased2_2, double: GDNode_processReleased2_2, long long: GDNode_processReleased2_2)(a1, a2)
#define GDNode_processReleasedStats(...) JAVA_OVERLOADED(GDNode_processReleasedStats, __VA_ARGS__)
#define GDNode_new1 GDNode_new
#define GDNode_init1 GDNode_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDNode_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDNode_register(void);


#endif // ORG_ALLBINARY_GAME_LAYOUT_GDNODE_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_LAYOUT_GDNODE_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_LAYOUT_GDNODE_H_AFTER_STRUCT

#include "java/lang/Integer.h"
#include "java/lang/Runnable.h"

#if __has_include("org/allbinary/logic/communication/log/LogUtil.h")
#include "org/allbinary/logic/communication/log/LogUtil.h"
#endif
#if __has_include("org/allbinary/string/CommonStrings.h")
#include "org/allbinary/string/CommonStrings.h"
#endif
#if __has_include("org/allbinary/game/layout/BaseGDNodeStats.h")
#include "org/allbinary/game/layout/BaseGDNodeStats.h"
#endif


#endif // ORG_ALLBINARY_GAME_LAYOUT_GDNODE_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
