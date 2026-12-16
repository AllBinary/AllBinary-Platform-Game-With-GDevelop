// Generated Code Do Not Modify
#include "org/allbinary/game/map/GDTiledLayerFactory.h"
#include "javax/microedition/lcdui/Image.h"
#include "javax/microedition/lcdui/game/TiledLayer.h"
#include "org/allbinary/game/layer/AllBinaryTiledLayer.h"
#include "org/allbinary/game/layer/PlacementAllBinaryJ2METiledLayer.h"
#include "org/allbinary/graphics/color/BasicColor.h"
#include "org/allbinary/logic/math/SmallIntegerSingletonFactory.h"
#include "org/allbinary/media/graphics/geography/map/racetrack/RaceTrackData.h"
#include "org/allbinary/media/graphics/geography/map/racetrack/RaceTrackInfo.h"
#include "org/mapeditor/core/TileLayer.h"
#include "org/mapeditor/core/TiledMap.h"
#if __has_include("org/allbinary/logic/math/SmallIntegerSingletonFactory.h")
#include "org/allbinary/logic/math/SmallIntegerSingletonFactory.h"
#endif






void GDTiledLayerFactory_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDTiledLayerFactory_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDTiledLayerFactory", nullptr);
    java_register_method("GDTiledLayerFactory", "getInstance", (void*) GDTiledLayerFactory_getInstance);
    java_register_method("GDTiledLayerFactory", "getInstance(RaceTrackInfo|RaceTrackData|)", (void*) GDTiledLayerFactory_getInstance);
    java_register_method("GDTiledLayerFactory", "getInstance@3", (void*) GDTiledLayerFactory_getInstance);
    java_register_method("GDTiledLayerFactory", "getMiniInstance", (void*) GDTiledLayerFactory_getMiniInstance);
    java_register_method("GDTiledLayerFactory", "getMiniInstance(RaceTrackData|)", (void*) GDTiledLayerFactory_getMiniInstance);
    java_register_method("GDTiledLayerFactory", "getMiniInstance@2", (void*) GDTiledLayerFactory_getMiniInstance);
}

static void GDTiledLayerFactory_initFields(GDTiledLayerFactory* this) {
    
    
    
    
    
}


void GDTiledLayerFactory_init(GDTiledLayerFactory* this, TileLayer* tileLayer, int32_t* cellTypeIdToGeographicMapCellType, TiledMap* map, Image* tileSetImage, BasicColor* debugColor) {
    GDTiledLayerFactory_register();
    GDTiledLayerFactory_staticInit();
    GDTiledLayerFactory_initFields(this);
        this->tileLayer = tileLayer;
        this->map = map;
        this->tileSetImage = tileSetImage;
        this->debugColor = debugColor;
}

GDTiledLayerFactory* GDTiledLayerFactory_new(TileLayer* tileLayer, int32_t* cellTypeIdToGeographicMapCellType, TiledMap* map, Image* tileSetImage, BasicColor* debugColor) {
    GDTiledLayerFactory* this = java_object_alloc(sizeof(GDTiledLayerFactory), "GDTiledLayerFactory");
    GDTiledLayerFactory_init(this, tileLayer, cellTypeIdToGeographicMapCellType, map, tileSetImage, debugColor);
    return this;
}


// throws Exception
AllBinaryTiledLayer* GDTiledLayerFactory_getInstance(GDTiledLayerFactory* this, RaceTrackInfo* raceTrackInfo, RaceTrackData* raceTrackData) {
        this->useAsMiniAllBinaryTiledLayerLateInit = PlacementAllBinaryJ2METiledLayer_new(({ void* c23_receiver = (void*) (SmallIntegerSingletonFactory_getInstance()); ((typeof(&SmallIntegerSingletonFactory_getAt)) java_virtual_method(c23_receiver, "getAt", "getAt(int|)", (void*) &SmallIntegerSingletonFactory_getAt))(c23_receiver, -1); }), TiledLayer_new(({ void* c23_receiver = (void*) (this->map); ((typeof(&MapData_getWidth)) java_virtual_method(c23_receiver, "getWidth", "getWidth()", (void*) &MapData_getWidth))(c23_receiver); }), ({ void* c23_receiver = (void*) (this->map); ((typeof(&MapData_getHeight)) java_virtual_method(c23_receiver, "getHeight", "getHeight()", (void*) &MapData_getHeight))(c23_receiver); }), this->tileSetImage, (({ void* c23_receiver = (void*) (this->map); ((typeof(&MapData_getTileWidth)) java_virtual_method(c23_receiver, "getTileWidth", "getTileWidth()", (void*) &MapData_getTileWidth))(c23_receiver); })), (({ void* c23_receiver = (void*) (this->map); ((typeof(&MapData_getTileHeight)) java_virtual_method(c23_receiver, "getTileHeight", "getTileHeight()", (void*) &MapData_getTileHeight))(c23_receiver); }))), ({ void* c23_receiver = (void*) (this->tileLayer); ((typeof(&TileLayer_getMapArray)) java_virtual_method(c23_receiver, "getMapArray", "getMapArray()", (void*) &TileLayer_getMapArray))(c23_receiver); }), ({ void* c23_receiver = (void*) (this->debugColor); ((typeof(&BasicColor_intValue)) java_virtual_method(c23_receiver, "intValue", "intValue()", (void*) &BasicColor_intValue))(c23_receiver); }));
        return this->useAsMiniAllBinaryTiledLayerLateInit;
}


// throws Exception
AllBinaryTiledLayer* GDTiledLayerFactory_getMiniInstance(GDTiledLayerFactory* this, RaceTrackData* raceTrackData) {
        return this->useAsMiniAllBinaryTiledLayerLateInit;
}

