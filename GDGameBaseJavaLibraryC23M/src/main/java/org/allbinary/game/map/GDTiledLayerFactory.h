#ifndef ORG_ALLBINARY_GAME_MAP_GDTILEDLAYERFACTORY_H
#define ORG_ALLBINARY_GAME_MAP_GDTILEDLAYERFACTORY_H
/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
typedef struct AllBinaryTiledLayer AllBinaryTiledLayer;
typedef struct PlacementAllBinaryJ2METiledLayer PlacementAllBinaryJ2METiledLayer;
typedef struct BasicColor BasicColor;
typedef struct SmallIntegerSingletonFactory SmallIntegerSingletonFactory;
typedef struct AllBinaryTiledLayerFactoryInterface AllBinaryTiledLayerFactoryInterface;
typedef struct RaceTrackData RaceTrackData;
typedef struct RaceTrackInfo RaceTrackInfo;
typedef struct TileLayer TileLayer;
typedef struct TiledMap TiledMap;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "org/allbinary/media/graphics/geography/map/racetrack/AllBinaryTiledLayerFactoryInterface.h"
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDTiledLayerFactory GDTiledLayerFactory;
struct GDTiledLayerFactory {
    AllBinaryTiledLayerFactoryInterface AllBinaryTiledLayerFactoryInterface_interface;
    TileLayer* tileLayer;
    TiledMap* map;
    Image* tileSetImage;
    BasicColor* debugColor;
    AllBinaryTiledLayer* useAsMiniAllBinaryTiledLayerLateInit;
};
extern const JavaRefs GDTiledLayerFactory_refs;


GDTiledLayerFactory* GDTiledLayerFactory_new(TileLayer* tileLayer, int32_t* cellTypeIdToGeographicMapCellType, TiledMap* map, Image* tileSetImage, BasicColor* debugColor);

void GDTiledLayerFactory_init(GDTiledLayerFactory* this, TileLayer* tileLayer, int32_t* cellTypeIdToGeographicMapCellType, TiledMap* map, Image* tileSetImage, BasicColor* debugColor);

AllBinaryTiledLayer* GDTiledLayerFactory_getInstance(GDTiledLayerFactory* this, RaceTrackInfo* raceTrackInfo, RaceTrackData* raceTrackData);

AllBinaryTiledLayer* GDTiledLayerFactory_getMiniInstance(GDTiledLayerFactory* this, RaceTrackData* raceTrackData);
#define GDTiledLayerFactory_new5 GDTiledLayerFactory_new
#define GDTiledLayerFactory_init5 GDTiledLayerFactory_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDTiledLayerFactory_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDTiledLayerFactory_register(void);


#endif // ORG_ALLBINARY_GAME_MAP_GDTILEDLAYERFACTORY_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_MAP_GDTILEDLAYERFACTORY_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_MAP_GDTILEDLAYERFACTORY_H_AFTER_STRUCT

#include "org/allbinary/media/graphics/geography/map/racetrack/AllBinaryTiledLayerFactoryInterface.h"

#if __has_include("javax/microedition/lcdui/Image.h")
#include "javax/microedition/lcdui/Image.h"
#endif
#if __has_include("org/allbinary/game/layer/AllBinaryTiledLayer.h")
#include "org/allbinary/game/layer/AllBinaryTiledLayer.h"
#endif
#if __has_include("org/allbinary/graphics/color/BasicColor.h")
#include "org/allbinary/graphics/color/BasicColor.h"
#endif
#if __has_include("org/mapeditor/core/TileLayer.h")
#include "org/mapeditor/core/TileLayer.h"
#endif
#if __has_include("org/mapeditor/core/TiledMap.h")
#include "org/mapeditor/core/TiledMap.h"
#endif

#if __has_include("org/allbinary/game/layer/AllBinaryTiledLayer.h")
#include "org/allbinary/game/layer/AllBinaryTiledLayer.h"
#endif

#endif // ORG_ALLBINARY_GAME_MAP_GDTILEDLAYERFACTORY_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
