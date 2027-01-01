#ifndef ORG_ALLBINARY_GAME_BEHAVIOR_TOPVIEW_GEOGRAPHICMAPTOPVIEWMASKGAMELAYERBEHAVIOR_H
#define ORG_ALLBINARY_GAME_BEHAVIOR_TOPVIEW_GEOGRAPHICMAPTOPVIEWMASKGAMELAYERBEHAVIOR_H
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
// package org.allbinary.game.behavior.topview

#include <ctype.h>
#include <math.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <strings.h>
#include "allbinary_java.h"
typedef struct GeographicMapTopViewLayerBehavior GeographicMapTopViewLayerBehavior;
typedef struct TopViewCharacterInterface TopViewCharacterInterface;
typedef struct MultiGeographicMapBehavior MultiGeographicMapBehavior;
typedef struct AllBinaryTiledLayer AllBinaryTiledLayer;
typedef struct GDCustomGameLayer GDCustomGameLayer;
typedef struct GravityUtil GravityUtil;
typedef struct VelocityProperties VelocityProperties;
typedef struct GPoint GPoint;
typedef struct Rectangle Rectangle;
typedef struct AllBinaryLayer AllBinaryLayer;
typedef struct LogUtil LogUtil;
typedef struct BasicGeographicMap BasicGeographicMap;
typedef struct GeographicMapCellPosition GeographicMapCellPosition;
typedef struct GeographicMapCellType GeographicMapCellType;
typedef struct SimpleGeographicMapCellPositionFactory SimpleGeographicMapCellPositionFactory;
typedef struct BasicArrayList BasicArrayList;
typedef struct BasicArrayListD BasicArrayListD;
typedef struct ViewPositionBase ViewPositionBase;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "org/allbinary/game/behavior/topview/GeographicMapTopViewLayerBehavior.h"
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GeographicMapTopViewMaskGameLayerBehavior GeographicMapTopViewMaskGameLayerBehavior;
struct GeographicMapTopViewMaskGameLayerBehavior {
    GeographicMapTopViewLayerBehavior base;
    LogUtil* logUtil;
    GravityUtil* gravityUtil;
    MultiGeographicMapBehavior* geographicMapBehavior;
    BasicArrayList* unsafeGeographicMapCellPositionList;
    BasicArrayList* unsafePossibleGeographicMapCellPositionList;
    bool autoStepBlocks;
};
extern const JavaRefs GeographicMapTopViewMaskGameLayerBehavior_refs;


GeographicMapTopViewMaskGameLayerBehavior* GeographicMapTopViewMaskGameLayerBehavior_new(int32_t maxGravityActionIndex, bool autoStepBlocks, int32_t offsetY);

void GeographicMapTopViewMaskGameLayerBehavior_init(GeographicMapTopViewMaskGameLayerBehavior* this, int32_t maxGravityActionIndex, bool autoStepBlocks, int32_t offsetY);

void GeographicMapTopViewMaskGameLayerBehavior_gravity(GeographicMapTopViewMaskGameLayerBehavior* this, VelocityProperties* velocityProperties, BasicGeographicMap** geographicMapInterfaceArray, GeographicMapCellType** geographicMapCellTypeArray, GeographicMapCellPosition* geographicMapCellPosition);




GeographicMapCellPosition* (GeographicMapTopViewMaskGameLayerBehavior_getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation)(GeographicMapTopViewMaskGameLayerBehavior* this, BasicGeographicMap** geographicMapInterfaceArray, GeographicMapCellType** geographicMapCellTypeArray, VelocityProperties* velocityProperties, AllBinaryLayer* layer, int32_t x, int32_t y);

GeographicMapCellPosition* (GeographicMapTopViewMaskGameLayerBehavior_getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap)(GeographicMapTopViewMaskGameLayerBehavior* this, BasicGeographicMap** geographicMapInterfaceArray, GeographicMapCellType** geographicMapCellTypeArray, BasicArrayList* geographicMapCellPositionList, VelocityProperties* velocityProperties, AllBinaryLayer* layer);

void (GeographicMapTopViewMaskGameLayerBehavior_moveAndLand)(GeographicMapTopViewMaskGameLayerBehavior* this, BasicGeographicMap** geographicMapInterfaceArray, GeographicMapCellType** geographicMapCellTypeArray, GeographicMapCellPosition* geographicMapCellPosition, VelocityProperties* velocityProperties, AllBinaryLayer* layer, int32_t x, int32_t y);

bool (GeographicMapTopViewMaskGameLayerBehavior_move)(GeographicMapTopViewMaskGameLayerBehavior* this, BasicGeographicMap** geographicMapInterfaceArray, GeographicMapCellType** geographicMapCellTypeArray, VelocityProperties* velocityProperties, AllBinaryLayer* layer, int32_t x, int32_t y);

void (GeographicMapTopViewMaskGameLayerBehavior_left)(GeographicMapTopViewMaskGameLayerBehavior* this, BasicGeographicMap** geographicMapInterfaceArray, GeographicMapCellType** geographicMapCellTypeArray, VelocityProperties* velocityProperties, AllBinaryLayer* layer);

void (GeographicMapTopViewMaskGameLayerBehavior_right)(GeographicMapTopViewMaskGameLayerBehavior* this, BasicGeographicMap** geographicMapInterfaceArray, GeographicMapCellType** geographicMapCellTypeArray, VelocityProperties* velocityProperties, AllBinaryLayer* layer);
#define GeographicMapTopViewMaskGameLayerBehavior_getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation(java_this, a1, a2, a3, a4, a5, a6) _Generic((a1), BasicGeographicMap**: (GeographicMapTopViewMaskGameLayerBehavior_getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation)((java_this), _Generic((a1), BasicGeographicMap**: (a1), default: (BasicGeographicMap**) 0), a2, a3, a4, a5, a6), default: GeographicMapTopViewLayerBehavior_getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation((void*) (java_this), _Generic((a1), BasicGeographicMap**: 0, default: (a1)), a2, a3, a4, a5, a6))
#define GeographicMapTopViewMaskGameLayerBehavior_getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap(java_this, a1, a2, a3, a4, a5) _Generic((a1), BasicGeographicMap**: (GeographicMapTopViewMaskGameLayerBehavior_getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap)((java_this), _Generic((a1), BasicGeographicMap**: (a1), default: (BasicGeographicMap**) 0), a2, a3, a4, a5), default: GeographicMapTopViewLayerBehavior_getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap((void*) (java_this), _Generic((a1), BasicGeographicMap**: 0, default: (a1)), a2, a3, a4, a5))
#define GeographicMapTopViewMaskGameLayerBehavior_moveAndLand(java_this, a1, a2, a3, a4, a5, a6, a7) _Generic((a1), BasicGeographicMap**: (GeographicMapTopViewMaskGameLayerBehavior_moveAndLand)((java_this), _Generic((a1), BasicGeographicMap**: (a1), default: (BasicGeographicMap**) 0), a2, a3, a4, a5, a6, a7), default: GeographicMapTopViewLayerBehavior_moveAndLand((void*) (java_this), _Generic((a1), BasicGeographicMap**: 0, default: (a1)), a2, a3, a4, a5, a6, a7))
#define GeographicMapTopViewMaskGameLayerBehavior_move(java_this, a1, a2, a3, a4, a5, a6) _Generic((a1), BasicGeographicMap**: (GeographicMapTopViewMaskGameLayerBehavior_move)((java_this), _Generic((a1), BasicGeographicMap**: (a1), default: (BasicGeographicMap**) 0), a2, a3, a4, a5, a6), default: GeographicMapTopViewLayerBehavior_move((void*) (java_this), _Generic((a1), BasicGeographicMap**: 0, default: (a1)), a2, a3, a4, a5, a6))
#define GeographicMapTopViewMaskGameLayerBehavior_left(java_this, a1, a2, a3, a4) _Generic((a1), BasicGeographicMap**: (GeographicMapTopViewMaskGameLayerBehavior_left)((java_this), _Generic((a1), BasicGeographicMap**: (a1), default: (BasicGeographicMap**) 0), a2, a3, a4), default: GeographicMapTopViewLayerBehavior_left((void*) (java_this), _Generic((a1), BasicGeographicMap**: 0, default: (a1)), a2, a3, a4))
#define GeographicMapTopViewMaskGameLayerBehavior_right(java_this, a1, a2, a3, a4) _Generic((a1), BasicGeographicMap**: (GeographicMapTopViewMaskGameLayerBehavior_right)((java_this), _Generic((a1), BasicGeographicMap**: (a1), default: (BasicGeographicMap**) 0), a2, a3, a4), default: GeographicMapTopViewLayerBehavior_right((void*) (java_this), _Generic((a1), BasicGeographicMap**: 0, default: (a1)), a2, a3, a4))
#define GeographicMapTopViewMaskGameLayerBehavior_new3 GeographicMapTopViewMaskGameLayerBehavior_new
#define GeographicMapTopViewMaskGameLayerBehavior_init3 GeographicMapTopViewMaskGameLayerBehavior_init
#ifndef GeographicMapTopViewMaskGameLayerBehavior_getGeographicMapCellPositionIfNotSolidBlockOrOffMap
#define GeographicMapTopViewMaskGameLayerBehavior_getGeographicMapCellPositionIfNotSolidBlockOrOffMap GeographicMapTopViewLayerBehavior_getGeographicMapCellPositionIfNotSolidBlockOrOffMap
#endif
#ifndef GeographicMapTopViewMaskGameLayerBehavior_hasSolidBlock
#define GeographicMapTopViewMaskGameLayerBehavior_hasSolidBlock GeographicMapTopViewLayerBehavior_hasSolidBlock
#endif
#ifndef GeographicMapTopViewMaskGameLayerBehavior_isOffMap
#define GeographicMapTopViewMaskGameLayerBehavior_isOffMap GeographicMapTopViewLayerBehavior_isOffMap
#endif
#ifndef GeographicMapTopViewMaskGameLayerBehavior_land
#define GeographicMapTopViewMaskGameLayerBehavior_land TopViewGameLayerBehavior_land
#endif
#ifndef GeographicMapTopViewMaskGameLayerBehavior_landReset
#define GeographicMapTopViewMaskGameLayerBehavior_landReset TopViewGameLayerBehavior_landReset
#endif
#ifndef GeographicMapTopViewMaskGameLayerBehavior_up
#define GeographicMapTopViewMaskGameLayerBehavior_up TopViewGameLayerBehavior_up
#endif
#ifndef GeographicMapTopViewMaskGameLayerBehavior_inputFrames
#define GeographicMapTopViewMaskGameLayerBehavior_inputFrames TopViewGameLayerBehavior_inputFrames
#endif
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GeographicMapTopViewMaskGameLayerBehavior_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GeographicMapTopViewMaskGameLayerBehavior_register(void);


#endif // ORG_ALLBINARY_GAME_BEHAVIOR_TOPVIEW_GEOGRAPHICMAPTOPVIEWMASKGAMELAYERBEHAVIOR_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_BEHAVIOR_TOPVIEW_GEOGRAPHICMAPTOPVIEWMASKGAMELAYERBEHAVIOR_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_BEHAVIOR_TOPVIEW_GEOGRAPHICMAPTOPVIEWMASKGAMELAYERBEHAVIOR_H_AFTER_STRUCT

#include "org/allbinary/game/behavior/topview/GeographicMapTopViewLayerBehavior.h"

#if __has_include("org/allbinary/media/graphics/geography/map/MultiGeographicMapBehavior.h")
#include "org/allbinary/media/graphics/geography/map/MultiGeographicMapBehavior.h"
#endif
#if __has_include("org/allbinary/game/physics/acceleration/GravityUtil.h")
#include "org/allbinary/game/physics/acceleration/GravityUtil.h"
#endif
#if __has_include("org/allbinary/logic/communication/log/LogUtil.h")
#include "org/allbinary/logic/communication/log/LogUtil.h"
#endif
#if __has_include("org/allbinary/util/BasicArrayList.h")
#include "org/allbinary/util/BasicArrayList.h"
#endif

#if __has_include("org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.h")
#include "org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.h"
#endif

#endif // ORG_ALLBINARY_GAME_BEHAVIOR_TOPVIEW_GEOGRAPHICMAPTOPVIEWMASKGAMELAYERBEHAVIOR_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
