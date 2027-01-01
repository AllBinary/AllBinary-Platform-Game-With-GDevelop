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


JAVA_REFS_OF(GDTiledLayerFactory, nullptr, JAVA_FIELD_OFFSET(GDTiledLayerFactory, tileLayer), JAVA_FIELD_OFFSET(GDTiledLayerFactory, map), JAVA_FIELD_OFFSET(GDTiledLayerFactory, tileSetImage), JAVA_FIELD_OFFSET(GDTiledLayerFactory, debugColor), JAVA_FIELD_OFFSET(GDTiledLayerFactory, useAsMiniAllBinaryTiledLayerLateInit), -1);





static void GDTiledLayerFactory_staticInitBody(void) {
}

void GDTiledLayerFactory_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.map.GDTiledLayerFactory", GDTiledLayerFactory_staticInitBody);
}

void GDTiledLayerFactory_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDTiledLayerFactory", nullptr);
    java_register_class_name("GDTiledLayerFactory", "org.allbinary.game.map.GDTiledLayerFactory");
    java_register_interfaces("GDTiledLayerFactory", " AllBinaryTiledLayerFactoryInterface ");
    java_register_method("GDTiledLayerFactory", "getInstance", (void*) GDTiledLayerFactory_getInstance);
    java_register_method("GDTiledLayerFactory", "getInstance(RaceTrackInfo|RaceTrackData|)", (void*) GDTiledLayerFactory_getInstance);
    java_register_method("GDTiledLayerFactory", "getInstance@3", (void*) GDTiledLayerFactory_getInstance);
    java_register_method("GDTiledLayerFactory", "getMiniInstance", (void*) GDTiledLayerFactory_getMiniInstance);
    java_register_method("GDTiledLayerFactory", "getMiniInstance(RaceTrackData|)", (void*) GDTiledLayerFactory_getMiniInstance);
    java_register_method("GDTiledLayerFactory", "getMiniInstance@2", (void*) GDTiledLayerFactory_getMiniInstance);
    registered = true;
}

static void GDTiledLayerFactory_initFields(GDTiledLayerFactory* this) {
    
    
    
    
    
}


void GDTiledLayerFactory_init(GDTiledLayerFactory* this, TileLayer* tileLayer, int32_t* cellTypeIdToGeographicMapCellType, TiledMap* map, Image* tileSetImage, BasicColor* debugColor) {
    GDTiledLayerFactory_register();
    GDTiledLayerFactory_staticInit();
    GDTiledLayerFactory_initFields(this);
        J_S(J_SET(this->tileLayer, tileLayer));
        J_S(J_SET(this->map, map));
        J_S(J_SET(this->tileSetImage, tileSetImage));
        J_S(J_SET(this->debugColor, debugColor));
}

GDTiledLayerFactory* GDTiledLayerFactory_new(TileLayer* tileLayer, int32_t* cellTypeIdToGeographicMapCellType, TiledMap* map, Image* tileSetImage, BasicColor* debugColor) {
    GDTiledLayerFactory* this = JAVA_NEW(GDTiledLayerFactory);
    GDTiledLayerFactory_init(this, tileLayer, cellTypeIdToGeographicMapCellType, map, tileSetImage, debugColor);
    return this;
}


// throws Exception
AllBinaryTiledLayer* GDTiledLayerFactory_getInstance(GDTiledLayerFactory* this, RaceTrackInfo* raceTrackInfo, RaceTrackData* raceTrackData) {
        J_S(J_SET(this->useAsMiniAllBinaryTiledLayerLateInit, J_X(({ PlacementAllBinaryJ2METiledLayer_staticInit(); auto jo1 = J_X(J_X(({ void* c23_receiver = (void*) (J_X(SmallIntegerSingletonFactory_getInstance())); ((typeof(&SmallIntegerSingletonFactory_getAt)) java_virtual_method(c23_receiver, "getAt", "getAt(int|)", (void*) &SmallIntegerSingletonFactory_getAt))(c23_receiver, -1); }))); auto jo2 = J_X(J_X(({ TiledLayer_staticInit(); auto jo4 = J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->map)); ((typeof(&MapData_getWidth)) java_virtual_method(c23_receiver, "getWidth", "getWidth()", (void*) &MapData_getWidth))(c23_receiver); }))); auto jo5 = J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->map)); ((typeof(&MapData_getHeight)) java_virtual_method(c23_receiver, "getHeight", "getHeight()", (void*) &MapData_getHeight))(c23_receiver); }))); TiledLayer_new(jo4, jo5, J_F(this->tileSetImage), J_X((J_X(({ void* c23_receiver = (void*) (J_F(this->map)); ((typeof(&MapData_getTileWidth)) java_virtual_method(c23_receiver, "getTileWidth", "getTileWidth()", (void*) &MapData_getTileWidth))(c23_receiver); })))), J_X((J_X(({ void* c23_receiver = (void*) (J_F(this->map)); ((typeof(&MapData_getTileHeight)) java_virtual_method(c23_receiver, "getTileHeight", "getTileHeight()", (void*) &MapData_getTileHeight))(c23_receiver); }))))); }))); auto jo3 = J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->tileLayer)); ((typeof(&TileLayer_getMapArray)) java_virtual_method(c23_receiver, "getMapArray", "getMapArray()", (void*) &TileLayer_getMapArray))(c23_receiver); }))); PlacementAllBinaryJ2METiledLayer_new(jo1, jo2, jo3, J_X(({ void* c23_receiver = (void*) (J_F(this->debugColor)); ((typeof(&BasicColor_intValue)) java_virtual_method(c23_receiver, "intValue", "intValue()", (void*) &BasicColor_intValue))(c23_receiver); }))); }))));
        return J_X(J_F(this->useAsMiniAllBinaryTiledLayerLateInit));
}


// throws Exception
AllBinaryTiledLayer* GDTiledLayerFactory_getMiniInstance(GDTiledLayerFactory* this, RaceTrackData* raceTrackData) {
        return J_X(J_F(this->useAsMiniAllBinaryTiledLayerLateInit));
}

