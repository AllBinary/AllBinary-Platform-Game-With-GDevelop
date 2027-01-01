#ifndef ORG_ALLBINARY_GAME_MAP_GDGEOGRAPHICMAP_H
#define ORG_ALLBINARY_GAME_MAP_GDGEOGRAPHICMAP_H
/*
 * 
 *Copyright (c) 2006 All Binary 
 *All Rights Reserved. 
 *Don't Duplicate or Distributed. 
 *Trade Secret Information 
 *For Internal Use Only 
 *Confidential 
 *Unpublished 
 * 
 *Created By: Travis Berthelot 
 *Date: August 6, 2006 
 * 
 * 
 *Modified By         When       ? 
 *  
 */
// Generated Code Do Not Modify
// package org.allbinary.game.map

#include <ctype.h>
#include <math.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <strings.h>
#include "allbinary_java.h"
typedef struct Image Image;
typedef struct TiledLayer TiledLayer;
typedef struct Features Features;
typedef struct AllBinaryJ2METiledLayer AllBinaryJ2METiledLayer;
typedef struct AllBinaryTiledLayer AllBinaryTiledLayer;
typedef struct BasicColor BasicColor;
typedef struct GameTickDisplayInfoSingleton GameTickDisplayInfoSingleton;
typedef struct OpenGLFeatureFactory OpenGLFeatureFactory;
typedef struct SmallIntegerSingletonFactory SmallIntegerSingletonFactory;
typedef struct GeographicMapCellPosition GeographicMapCellPosition;
typedef struct GeographicMapCellPositionBaseFactory GeographicMapCellPositionBaseFactory;
typedef struct GeographicMapCellTypeFactory GeographicMapCellTypeFactory;
typedef struct SimpleGeographicMapCellPositionFactory SimpleGeographicMapCellPositionFactory;
typedef struct AllBinaryTiledLayerFactoryInterface AllBinaryTiledLayerFactoryInterface;
typedef struct CustomMapGeneratorBaseFactory CustomMapGeneratorBaseFactory;
typedef struct RaceTrackData RaceTrackData;
typedef struct RaceTrackFrictionProperties RaceTrackFrictionProperties;
typedef struct RaceTrackGeographicMap RaceTrackGeographicMap;
typedef struct RaceTrackInfo RaceTrackInfo;
typedef struct GameTickTimeDelayHelperFactory GameTickTimeDelayHelperFactory;
typedef struct BasicArrayList BasicArrayList;
typedef struct BasicArrayListD BasicArrayListD;
typedef struct Animation Animation;
typedef struct Frame Frame;
typedef struct Tile Tile;
typedef struct TileLayer TileLayer;
typedef struct TileSet TileSet;
typedef struct TiledMap TiledMap;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
// #include "org/allbinary/string/CommonStrings.h"
// #include "org/allbinary/logic/communication/log/LogUtil.h"
#include "org/allbinary/media/graphics/geography/map/racetrack/RaceTrackGeographicMap.h"
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDGeographicMap GDGeographicMap;
struct GDGeographicMap {
    RaceTrackGeographicMap base;
    TiledMap* map;
    int32_t* animationTileIndexArray;
    int64_t* startTimeFrameArray;
    int32_t* currentFrameArray;
    Animation** animationArray;
};
extern const JavaRefs GDGeographicMap_refs;


GDGeographicMap* GDGeographicMap_new(AllBinaryTiledLayerFactoryInterface* tiledLayerFactoryInterface, TileLayer* tileLayer, int32_t* cellTypeIdToGeographicMapCellType, TiledMap* map, Image* tileSetImage, GeographicMapCellTypeFactory* geographicMapCellTypeFactory, BasicColor* foregroundColor, BasicColor* backgroundColor, BasicColor* debugColor, CustomMapGeneratorBaseFactory* customMapGeneratorBaseFactory);

void GDGeographicMap_init(GDGeographicMap* this, AllBinaryTiledLayerFactoryInterface* tiledLayerFactoryInterface, TileLayer* tileLayer, int32_t* cellTypeIdToGeographicMapCellType, TiledMap* map, Image* tileSetImage, GeographicMapCellTypeFactory* geographicMapCellTypeFactory, BasicColor* foregroundColor, BasicColor* backgroundColor, BasicColor* debugColor, CustomMapGeneratorBaseFactory* customMapGeneratorBaseFactory);

TiledMap* GDGeographicMap_getMap(GDGeographicMap* this);

void GDGeographicMap_createAnimationTiles(GDGeographicMap* this, BasicArrayList* tileList);

void GDGeographicMap_setAnimations(GDGeographicMap* this, BasicArrayList* tileList);

void GDGeographicMap_update(GDGeographicMap* this);

void GDGeographicMap_reset(GDGeographicMap* this);

GeographicMapCellPosition* GDGeographicMap_getCellPositionAtXY(GDGeographicMap* this, int32_t x, int32_t y);

GeographicMapCellPosition* GDGeographicMap_getCellPositionAtXYNoThrow(GDGeographicMap* this, int32_t x, int32_t y);
#define GDGeographicMap_new10 GDGeographicMap_new
#define GDGeographicMap_init10 GDGeographicMap_init
#ifndef GDGeographicMap_getCustomMapGenerator
#define GDGeographicMap_getCustomMapGenerator RaceTrackGeographicMap_getCustomMapGenerator
#endif
#ifndef GDGeographicMap_isValid
#define GDGeographicMap_isValid RaceTrackGeographicMap_isValid
#endif
#ifndef GDGeographicMap_getRaceTrackInfo
#define GDGeographicMap_getRaceTrackInfo BaseRaceTrackGeographicMap_getRaceTrackInfo
#endif
#ifndef GDGeographicMap_setRaceTrackInfo
#define GDGeographicMap_setRaceTrackInfo BaseRaceTrackGeographicMap_setRaceTrackInfo
#endif
#ifndef GDGeographicMap_setMiniBasicGeographicMap
#define GDGeographicMap_setMiniBasicGeographicMap BaseRaceTrackGeographicMap_setMiniBasicGeographicMap
#endif
#ifndef GDGeographicMap_getMiniBasicGeographicMap
#define GDGeographicMap_getMiniBasicGeographicMap BaseRaceTrackGeographicMap_getMiniBasicGeographicMap
#endif
#ifndef GDGeographicMap_getRaceTrackData
#define GDGeographicMap_getRaceTrackData BaseRaceTrackGeographicMap_getRaceTrackData
#endif
#ifndef GDGeographicMap_setRaceTrackData
#define GDGeographicMap_setRaceTrackData BaseRaceTrackGeographicMap_setRaceTrackData
#endif
#ifndef GDGeographicMap_getId
#define GDGeographicMap_getId BaseRaceTrackGeographicMap_getId
#endif
#ifndef GDGeographicMap_getName
#define GDGeographicMap_getName BaseRaceTrackGeographicMap_getName
#endif
#ifndef GDGeographicMap_getAllBinaryTiledLayer
#define GDGeographicMap_getAllBinaryTiledLayer BaseRaceTrackGeographicMap_getAllBinaryTiledLayer
#endif
#ifndef GDGeographicMap_getCellTypeFromMapCellTypeInt
#define GDGeographicMap_getCellTypeFromMapCellTypeInt BaseRaceTrackGeographicMap_getCellTypeFromMapCellTypeInt
#endif
#ifndef GDGeographicMap_getCellTypeAt
#define GDGeographicMap_getCellTypeAt BaseRaceTrackGeographicMap_getCellTypeAt
#endif
#ifndef GDGeographicMap_getForegroundBasicColor
#define GDGeographicMap_getForegroundBasicColor BaseRaceTrackGeographicMap_getForegroundBasicColor
#endif
#ifndef GDGeographicMap_getBackgroundBasicColor
#define GDGeographicMap_getBackgroundBasicColor BaseRaceTrackGeographicMap_getBackgroundBasicColor
#endif
#ifndef GDGeographicMap_getCellPosition
#define GDGeographicMap_getCellPosition BasicGeographicMap_getCellPosition
#endif
#ifndef GDGeographicMap_getCellPositionNoThrow
#define GDGeographicMap_getCellPositionNoThrow BasicGeographicMap_getCellPositionNoThrow
#endif
#ifndef GDGeographicMap_isOfFourDirections
#define GDGeographicMap_isOfFourDirections BasicGeographicMap_isOfFourDirections
#endif
#ifndef GDGeographicMap_isOnMap
#define GDGeographicMap_isOnMap BasicGeographicMap_isOnMap
#endif
#ifndef GDGeographicMap_getCellPositionAtNoThrow
#define GDGeographicMap_getCellPositionAtNoThrow BasicGeographicMap_getCellPositionAtNoThrow
#endif
#ifndef GDGeographicMap_getCellPositionsAt
#define GDGeographicMap_getCellPositionsAt BasicGeographicMap_getCellPositionsAt
#endif
#ifndef GDGeographicMap_getCellTypeAtXY
#define GDGeographicMap_getCellTypeAtXY BasicGeographicMap_getCellTypeAtXY
#endif
#ifndef GDGeographicMap_getGeographicMapCellPositionFactory
#define GDGeographicMap_getGeographicMapCellPositionFactory BasicGeographicMap_getGeographicMapCellPositionFactory
#endif
#ifndef GDGeographicMap_getGeographicMapCellPositionFactoryInterface
#define GDGeographicMap_getGeographicMapCellPositionFactoryInterface BasicGeographicMap_getGeographicMapCellPositionFactoryInterface
#endif
#ifndef GDGeographicMap_getGeographicMapCellTypeFactory
#define GDGeographicMap_getGeographicMapCellTypeFactory BasicGeographicMap_getGeographicMapCellTypeFactory
#endif
#ifndef GDGeographicMap_getId
#define GDGeographicMap_getId BasicGeographicMap_getId
#endif
#ifndef GDGeographicMap_getName
#define GDGeographicMap_getName BasicGeographicMap_getName
#endif
#ifndef GDGeographicMap_getAllBinaryTiledLayer
#define GDGeographicMap_getAllBinaryTiledLayer BasicGeographicMap_getAllBinaryTiledLayer
#endif
#ifndef GDGeographicMap_getCellTypeFromMapCellTypeInt
#define GDGeographicMap_getCellTypeFromMapCellTypeInt BasicGeographicMap_getCellTypeFromMapCellTypeInt
#endif
#ifndef GDGeographicMap_getCellTypeAt
#define GDGeographicMap_getCellTypeAt BasicGeographicMap_getCellTypeAt
#endif
#ifndef GDGeographicMap_getForegroundBasicColor
#define GDGeographicMap_getForegroundBasicColor BasicGeographicMap_getForegroundBasicColor
#endif
#ifndef GDGeographicMap_getBackgroundBasicColor
#define GDGeographicMap_getBackgroundBasicColor BasicGeographicMap_getBackgroundBasicColor
#endif
#ifndef GDGeographicMap_getId
#define GDGeographicMap_getId SimpleGeographicMap_getId
#endif
#ifndef GDGeographicMap_getName
#define GDGeographicMap_getName SimpleGeographicMap_getName
#endif
#ifndef GDGeographicMap_getAllBinaryTiledLayer
#define GDGeographicMap_getAllBinaryTiledLayer SimpleGeographicMap_getAllBinaryTiledLayer
#endif
#ifndef GDGeographicMap_getCellTypeAt
#define GDGeographicMap_getCellTypeAt SimpleGeographicMap_getCellTypeAt
#endif
#ifndef GDGeographicMap_getCellTypeFromMapCellTypeInt
#define GDGeographicMap_getCellTypeFromMapCellTypeInt SimpleGeographicMap_getCellTypeFromMapCellTypeInt
#endif
#ifndef GDGeographicMap_getForegroundBasicColor
#define GDGeographicMap_getForegroundBasicColor SimpleGeographicMap_getForegroundBasicColor
#endif
#ifndef GDGeographicMap_setForegroundBasicColor
#define GDGeographicMap_setForegroundBasicColor SimpleGeographicMap_setForegroundBasicColor
#endif
#ifndef GDGeographicMap_getBackgroundBasicColor
#define GDGeographicMap_getBackgroundBasicColor SimpleGeographicMap_getBackgroundBasicColor
#endif
#ifndef GDGeographicMap_setBackgroundBasicColor
#define GDGeographicMap_setBackgroundBasicColor SimpleGeographicMap_setBackgroundBasicColor
#endif
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDGeographicMap_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDGeographicMap_register(void);


#endif // ORG_ALLBINARY_GAME_MAP_GDGEOGRAPHICMAP_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_MAP_GDGEOGRAPHICMAP_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_MAP_GDGEOGRAPHICMAP_H_AFTER_STRUCT

// #include "org/allbinary/string/CommonStrings.h"
// #include "org/allbinary/logic/communication/log/LogUtil.h"
#include "org/allbinary/media/graphics/geography/map/racetrack/RaceTrackGeographicMap.h"

#if __has_include("org/mapeditor/core/Animation.h")
#include "org/mapeditor/core/Animation.h"
#endif
#if __has_include("org/mapeditor/core/TiledMap.h")
#include "org/mapeditor/core/TiledMap.h"
#endif

#if __has_include("org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.h")
#include "org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.h"
#endif
#if __has_include("org/mapeditor/core/TiledMap.h")
#include "org/mapeditor/core/TiledMap.h"
#endif

#endif // ORG_ALLBINARY_GAME_MAP_GDGEOGRAPHICMAP_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
