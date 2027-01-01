#ifndef ORG_ALLBINARY_GAME_LAYER_GDGAMELAYERMANAGER_H
#define ORG_ALLBINARY_GAME_LAYER_GDGAMELAYERMANAGER_H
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
// package org.allbinary.game.layer

#include <ctype.h>
#include <math.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <strings.h>
#include "allbinary_java.h"
typedef struct AllBinaryGameLayerManager AllBinaryGameLayerManager;
typedef struct GameInfo GameInfo;
typedef struct BasicColor BasicColor;
typedef struct AllBinaryLayer AllBinaryLayer;
typedef struct CommonStrings CommonStrings;
typedef struct BasicGeographicMap BasicGeographicMap;
typedef struct GeographicMapCellType GeographicMapCellType;
typedef struct GeographicMapCompositeInterface GeographicMapCompositeInterface;
typedef struct GeographicMapEventHandler GeographicMapEventHandler;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "org/allbinary/media/graphics/geography/map/GeographicMapCompositeInterface.h"
#include "org/allbinary/game/layer/AllBinaryGameLayerManager.h"
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDGameLayerManager GDGameLayerManager;
struct GDGameLayerManager {
    AllBinaryGameLayerManager base;
    GeographicMapCompositeInterface GeographicMapCompositeInterface_interface;
    BasicGeographicMap** geographicMapInterfaceArray;
    GeographicMapCellType** geographicMapCellTypeArray;
    int32_t layout;
};
extern const JavaRefs GDGameLayerManager_refs;

extern int32_t GDGameLayerManager_MAX_LEVEL;

GDGameLayerManager* GDGameLayerManager_new(BasicColor* backgroundBasicColor, BasicColor* foregroundBasicColor, GameInfo* gameInfo);

void GDGameLayerManager_init(GDGameLayerManager* this, BasicColor* backgroundBasicColor, BasicColor* foregroundBasicColor, GameInfo* gameInfo);

void GDGameLayerManager_remove(GDGameLayerManager* this, AllBinaryLayer* layerInterface);

BasicGeographicMap** GDGameLayerManager_getGeographicMapInterface(GDGameLayerManager* this);

void GDGameLayerManager_setGeographicMapInterface(GDGameLayerManager* this, BasicGeographicMap** geographicMapInterfaceArray);

GeographicMapCellType** GDGameLayerManager_geographicMapCellTypeArray(GDGameLayerManager* this);
#define GDGameLayerManager_new3 GDGameLayerManager_new
#define GDGameLayerManager_init3 GDGameLayerManager_init
#ifndef GDGameLayerManager_getNullInstance
#define GDGameLayerManager_getNullInstance AllBinaryGameLayerManager_getNullInstance
#endif
#ifndef GDGameLayerManager_getLayerManager
#define GDGameLayerManager_getLayerManager AllBinaryGameLayerManager_getLayerManager
#endif
#ifndef GDGameLayerManager_getBackgroundBasicColor
#define GDGameLayerManager_getBackgroundBasicColor AllBinaryGameLayerManager_getBackgroundBasicColor
#endif
#ifndef GDGameLayerManager_setBackgroundBasicColor
#define GDGameLayerManager_setBackgroundBasicColor AllBinaryGameLayerManager_setBackgroundBasicColor
#endif
#ifndef GDGameLayerManager_getForegroundBasicColor
#define GDGameLayerManager_getForegroundBasicColor AllBinaryGameLayerManager_getForegroundBasicColor
#endif
#ifndef GDGameLayerManager_setForegroundBasicColor
#define GDGameLayerManager_setForegroundBasicColor AllBinaryGameLayerManager_setForegroundBasicColor
#endif
#ifndef GDGameLayerManager_getGameInfo
#define GDGameLayerManager_getGameInfo AllBinaryGameLayerManager_getGameInfo
#endif
#ifndef GDGameLayerManager_setGameInfo
#define GDGameLayerManager_setGameInfo AllBinaryGameLayerManager_setGameInfo
#endif
#ifndef GDGameLayerManager_setLayerProcessorList
#define GDGameLayerManager_setLayerProcessorList AllBinaryGameLayerManager_setLayerProcessorList
#endif
#ifndef GDGameLayerManager_setPlayerGameInputCompositeInterface
#define GDGameLayerManager_setPlayerGameInputCompositeInterface AllBinaryGameLayerManager_setPlayerGameInputCompositeInterface
#endif
#ifndef GDGameLayerManager_getPlayerGameInputCompositeInterface
#define GDGameLayerManager_getPlayerGameInputCompositeInterface AllBinaryGameLayerManager_getPlayerGameInputCompositeInterface
#endif
#ifndef GDGameLayerManager_getLayerProcessorArray
#define GDGameLayerManager_getLayerProcessorArray AllBinaryLayerManager_getLayerProcessorArray
#endif
#ifndef GDGameLayerManager_setLayerProcessorArray
#define GDGameLayerManager_setLayerProcessorArray AllBinaryLayerManager_setLayerProcessorArray
#endif
#ifndef GDGameLayerManager_log
#define GDGameLayerManager_log AllBinaryLayerManager_log
#endif
#ifndef GDGameLayerManager_append
#define GDGameLayerManager_append AllBinaryLayerManager_append
#endif
#ifndef GDGameLayerManager_appendAt
#define GDGameLayerManager_appendAt AllBinaryLayerManager_appendAt
#endif
#ifndef GDGameLayerManager_appendProcessors
#define GDGameLayerManager_appendProcessors AllBinaryLayerManager_appendProcessors
#endif
#ifndef GDGameLayerManager_process
#define GDGameLayerManager_process AllBinaryLayerManager_process
#endif
#ifndef GDGameLayerManager_cleanup
#define GDGameLayerManager_cleanup AllBinaryLayerManager_cleanup
#endif
#ifndef GDGameLayerManager_contains
#define GDGameLayerManager_contains LayerManager_contains
#endif
#ifndef GDGameLayerManager_update
#define GDGameLayerManager_update LayerManager_update
#endif
#ifndef GDGameLayerManager_insert
#define GDGameLayerManager_insert LayerManager_insert
#endif
#ifndef GDGameLayerManager_append
#define GDGameLayerManager_append LayerManager_append
#endif
#ifndef GDGameLayerManager_appendAt
#define GDGameLayerManager_appendAt LayerManager_appendAt
#endif
#ifndef GDGameLayerManager_getLayerAt
#define GDGameLayerManager_getLayerAt LayerManager_getLayerAt
#endif
#ifndef GDGameLayerManager_getSize
#define GDGameLayerManager_getSize LayerManager_getSize
#endif
#ifndef GDGameLayerManager_cleanup
#define GDGameLayerManager_cleanup LayerManager_cleanup
#endif
#ifndef GDGameLayerManager_paint
#define GDGameLayerManager_paint LayerManager_paint
#endif
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDGameLayerManager_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDGameLayerManager_register(void);


#endif // ORG_ALLBINARY_GAME_LAYER_GDGAMELAYERMANAGER_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_LAYER_GDGAMELAYERMANAGER_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_LAYER_GDGAMELAYERMANAGER_H_AFTER_STRUCT

#include "org/allbinary/media/graphics/geography/map/GeographicMapCompositeInterface.h"
#include "org/allbinary/game/layer/AllBinaryGameLayerManager.h"

#if __has_include("org/allbinary/media/graphics/geography/map/BasicGeographicMap.h")
#include "org/allbinary/media/graphics/geography/map/BasicGeographicMap.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/GeographicMapCellType.h")
#include "org/allbinary/media/graphics/geography/map/GeographicMapCellType.h"
#endif


#endif // ORG_ALLBINARY_GAME_LAYER_GDGAMELAYERMANAGER_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
