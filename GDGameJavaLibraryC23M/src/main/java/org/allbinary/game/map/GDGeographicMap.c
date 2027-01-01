// Generated Code Do Not Modify
#include "org/allbinary/game/map/GDGeographicMap.h"
#include "javax/microedition/lcdui/Image.h"
#include "javax/microedition/lcdui/game/TiledLayer.h"
#include "org/allbinary/game/configuration/feature/Features.h"
#include "org/allbinary/game/layer/AllBinaryJ2METiledLayer.h"
#include "org/allbinary/game/layer/AllBinaryTiledLayer.h"
#include "org/allbinary/graphics/color/BasicColor.h"
#include "org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.h"
#include "org/allbinary/graphics/opengles/OpenGLFeatureFactory.h"
#include "org/allbinary/logic/math/SmallIntegerSingletonFactory.h"
#include "org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.h"
#include "org/allbinary/media/graphics/geography/map/GeographicMapCellPositionBaseFactory.h"
#include "org/allbinary/media/graphics/geography/map/GeographicMapCellTypeFactory.h"
#include "org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory.h"
#include "org/allbinary/media/graphics/geography/map/racetrack/AllBinaryTiledLayerFactoryInterface.h"
#include "org/allbinary/media/graphics/geography/map/racetrack/CustomMapGeneratorBaseFactory.h"
#include "org/allbinary/media/graphics/geography/map/racetrack/RaceTrackData.h"
#include "org/allbinary/media/graphics/geography/map/racetrack/RaceTrackFrictionProperties.h"
#include "org/allbinary/media/graphics/geography/map/racetrack/RaceTrackInfo.h"
#include "org/allbinary/time/GameTickTimeDelayHelperFactory.h"
#include "org/allbinary/util/BasicArrayList.h"
#include "org/allbinary/util/BasicArrayListD.h"
#include "org/mapeditor/core/Animation.h"
#include "org/mapeditor/core/Frame.h"
#include "org/mapeditor/core/Tile.h"
#include "org/mapeditor/core/TileLayer.h"
#include "org/mapeditor/core/TileSet.h"
#include "org/mapeditor/core/TiledMap.h"
#if __has_include("org/allbinary/logic/math/SmallIntegerSingletonFactory.h")
#include "org/allbinary/logic/math/SmallIntegerSingletonFactory.h"
#endif
#if __has_include("org/allbinary/logic/math/SmallIntegerSingletonFactory.h")
#include "org/allbinary/logic/math/SmallIntegerSingletonFactory.h"
#endif
#if __has_include("org/allbinary/logic/math/SmallIntegerSingletonFactory.h")
#include "org/allbinary/logic/math/SmallIntegerSingletonFactory.h"
#endif
#if __has_include("org/allbinary/util/BasicArrayList.h")
#include "org/allbinary/util/BasicArrayList.h"
#endif
#if __has_include("org/allbinary/game/map/GameTickTimeDelayHelper.h")
#include "org/allbinary/game/map/GameTickTimeDelayHelper.h"
#endif
#if __has_include("javax/microedition/lcdui/GameTickTimeDelayHelper.h")
#include "javax/microedition/lcdui/GameTickTimeDelayHelper.h"
#endif
#if __has_include("javax/microedition/lcdui/game/GameTickTimeDelayHelper.h")
#include "javax/microedition/lcdui/game/GameTickTimeDelayHelper.h"
#endif
#if __has_include("org/allbinary/game/configuration/feature/GameTickTimeDelayHelper.h")
#include "org/allbinary/game/configuration/feature/GameTickTimeDelayHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/GameTickTimeDelayHelper.h")
#include "org/allbinary/game/layer/GameTickTimeDelayHelper.h"
#endif
#if __has_include("org/allbinary/game/layer/GameTickTimeDelayHelper.h")
#include "org/allbinary/game/layer/GameTickTimeDelayHelper.h"
#endif
#if __has_include("org/allbinary/graphics/color/GameTickTimeDelayHelper.h")
#include "org/allbinary/graphics/color/GameTickTimeDelayHelper.h"
#endif
#if __has_include("org/allbinary/graphics/displayable/GameTickTimeDelayHelper.h")
#include "org/allbinary/graphics/displayable/GameTickTimeDelayHelper.h"
#endif
#if __has_include("org/allbinary/graphics/opengles/GameTickTimeDelayHelper.h")
#include "org/allbinary/graphics/opengles/GameTickTimeDelayHelper.h"
#endif
#if __has_include("org/allbinary/string/GameTickTimeDelayHelper.h")
#include "org/allbinary/string/GameTickTimeDelayHelper.h"
#endif
#if __has_include("org/allbinary/logic/communication/log/GameTickTimeDelayHelper.h")
#include "org/allbinary/logic/communication/log/GameTickTimeDelayHelper.h"
#endif
#if __has_include("org/allbinary/logic/math/GameTickTimeDelayHelper.h")
#include "org/allbinary/logic/math/GameTickTimeDelayHelper.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/GameTickTimeDelayHelper.h")
#include "org/allbinary/media/graphics/geography/map/GameTickTimeDelayHelper.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/GameTickTimeDelayHelper.h")
#include "org/allbinary/media/graphics/geography/map/GameTickTimeDelayHelper.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/GameTickTimeDelayHelper.h")
#include "org/allbinary/media/graphics/geography/map/GameTickTimeDelayHelper.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/GameTickTimeDelayHelper.h")
#include "org/allbinary/media/graphics/geography/map/GameTickTimeDelayHelper.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/racetrack/GameTickTimeDelayHelper.h")
#include "org/allbinary/media/graphics/geography/map/racetrack/GameTickTimeDelayHelper.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/racetrack/GameTickTimeDelayHelper.h")
#include "org/allbinary/media/graphics/geography/map/racetrack/GameTickTimeDelayHelper.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/racetrack/GameTickTimeDelayHelper.h")
#include "org/allbinary/media/graphics/geography/map/racetrack/GameTickTimeDelayHelper.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/racetrack/GameTickTimeDelayHelper.h")
#include "org/allbinary/media/graphics/geography/map/racetrack/GameTickTimeDelayHelper.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/racetrack/GameTickTimeDelayHelper.h")
#include "org/allbinary/media/graphics/geography/map/racetrack/GameTickTimeDelayHelper.h"
#endif
#if __has_include("org/allbinary/media/graphics/geography/map/racetrack/GameTickTimeDelayHelper.h")
#include "org/allbinary/media/graphics/geography/map/racetrack/GameTickTimeDelayHelper.h"
#endif
#if __has_include("org/allbinary/time/GameTickTimeDelayHelper.h")
#include "org/allbinary/time/GameTickTimeDelayHelper.h"
#endif
#if __has_include("org/allbinary/util/GameTickTimeDelayHelper.h")
#include "org/allbinary/util/GameTickTimeDelayHelper.h"
#endif
#if __has_include("org/allbinary/util/GameTickTimeDelayHelper.h")
#include "org/allbinary/util/GameTickTimeDelayHelper.h"
#endif
#if __has_include("org/mapeditor/core/GameTickTimeDelayHelper.h")
#include "org/mapeditor/core/GameTickTimeDelayHelper.h"
#endif
#if __has_include("org/mapeditor/core/GameTickTimeDelayHelper.h")
#include "org/mapeditor/core/GameTickTimeDelayHelper.h"
#endif
#if __has_include("org/mapeditor/core/GameTickTimeDelayHelper.h")
#include "org/mapeditor/core/GameTickTimeDelayHelper.h"
#endif
#if __has_include("org/mapeditor/core/GameTickTimeDelayHelper.h")
#include "org/mapeditor/core/GameTickTimeDelayHelper.h"
#endif
#if __has_include("org/mapeditor/core/GameTickTimeDelayHelper.h")
#include "org/mapeditor/core/GameTickTimeDelayHelper.h"
#endif
#if __has_include("org/mapeditor/core/GameTickTimeDelayHelper.h")
#include "org/mapeditor/core/GameTickTimeDelayHelper.h"
#endif
#if __has_include("org/allbinary/time/GameTickTimeDelayHelper.h")
#include "org/allbinary/time/GameTickTimeDelayHelper.h"
#endif
#if __has_include("org/allbinary/util/BasicArrayList.h")
#include "org/allbinary/util/BasicArrayList.h"
#endif
#if __has_include("org/allbinary/util/BasicArrayList.h")
#include "org/allbinary/util/BasicArrayList.h"
#endif
#if __has_include("org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.h")
#include "org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.h"
#endif


JAVA_REFS_OF(GDGeographicMap, &RaceTrackGeographicMap_refs, JAVA_FIELD_OFFSET(GDGeographicMap, map), JAVA_FIELD_OFFSET(GDGeographicMap, animationTileIndexArray), JAVA_FIELD_OFFSET(GDGeographicMap, startTimeFrameArray), JAVA_FIELD_OFFSET(GDGeographicMap, currentFrameArray), JAVA_FIELD_OFFSET(GDGeographicMap, animationArray), -1);










static void GDGeographicMap_staticInitBody(void) {
    RaceTrackGeographicMap_staticInit();
}

void GDGeographicMap_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.map.GDGeographicMap", GDGeographicMap_staticInitBody);
}

void GDGeographicMap_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDGeographicMap", "RaceTrackGeographicMap");
    java_register_class_name("GDGeographicMap", "org.allbinary.game.map.GDGeographicMap");
    java_register_method("GDGeographicMap", "getMap", (void*) GDGeographicMap_getMap);
    java_register_method("GDGeographicMap", "getMap()", (void*) GDGeographicMap_getMap);
    java_register_method("GDGeographicMap", "getMap@1", (void*) GDGeographicMap_getMap);
    java_register_method("GDGeographicMap", "createAnimationTiles", (void*) GDGeographicMap_createAnimationTiles);
    java_register_method("GDGeographicMap", "createAnimationTiles(BasicArrayList|)", (void*) GDGeographicMap_createAnimationTiles);
    java_register_method("GDGeographicMap", "createAnimationTiles@2", (void*) GDGeographicMap_createAnimationTiles);
    java_register_method("GDGeographicMap", "setAnimations", (void*) GDGeographicMap_setAnimations);
    java_register_method("GDGeographicMap", "setAnimations(BasicArrayList|)", (void*) GDGeographicMap_setAnimations);
    java_register_method("GDGeographicMap", "setAnimations@2", (void*) GDGeographicMap_setAnimations);
    java_register_method("GDGeographicMap", "update", (void*) GDGeographicMap_update);
    java_register_method("GDGeographicMap", "update()", (void*) GDGeographicMap_update);
    java_register_method("GDGeographicMap", "update@1", (void*) GDGeographicMap_update);
    java_register_method("GDGeographicMap", "reset", (void*) GDGeographicMap_reset);
    java_register_method("GDGeographicMap", "reset()", (void*) GDGeographicMap_reset);
    java_register_method("GDGeographicMap", "reset@1", (void*) GDGeographicMap_reset);
    java_register_method("GDGeographicMap", "getCellPositionAtXY", (void*) GDGeographicMap_getCellPositionAtXY);
    java_register_method("GDGeographicMap", "getCellPositionAtXY(int|int|)", (void*) GDGeographicMap_getCellPositionAtXY);
    java_register_method("GDGeographicMap", "getCellPositionAtXY@3", (void*) GDGeographicMap_getCellPositionAtXY);
    java_register_method("GDGeographicMap", "getCellPositionAtXYNoThrow", (void*) GDGeographicMap_getCellPositionAtXYNoThrow);
    java_register_method("GDGeographicMap", "getCellPositionAtXYNoThrow(int|int|)", (void*) GDGeographicMap_getCellPositionAtXYNoThrow);
    java_register_method("GDGeographicMap", "getCellPositionAtXYNoThrow@3", (void*) GDGeographicMap_getCellPositionAtXYNoThrow);
    registered = true;
}

static void GDGeographicMap_initFields(GDGeographicMap* this) {
    
    
    
    
    
}


void GDGeographicMap_init(GDGeographicMap* this, AllBinaryTiledLayerFactoryInterface* tiledLayerFactoryInterface, TileLayer* tileLayer, int32_t* cellTypeIdToGeographicMapCellType, TiledMap* map, Image* tileSetImage, GeographicMapCellTypeFactory* geographicMapCellTypeFactory, BasicColor* foregroundColor, BasicColor* backgroundColor, BasicColor* debugColor, CustomMapGeneratorBaseFactory* customMapGeneratorBaseFactory) {
    GDGeographicMap_register();
    GDGeographicMap_staticInit();
        J_S(({ auto jo1 = J_X(J_X(({ RaceTrackInfo_staticInit(); auto jo4 = J_X(J_X(({ auto jo6 = J_X(J_X(SmallIntegerSingletonFactory_getInstance())); ({ void* c23_receiver = (void*) (jo6); ((typeof(&SmallIntegerSingletonFactory_getAt)) java_virtual_method(c23_receiver, "getAt", "getAt(int|)", (void*) &SmallIntegerSingletonFactory_getAt))(c23_receiver, J_X(({ void* c23_receiver = (void*) (tileLayer); ((typeof(&LayerData_getId)) java_virtual_method(c23_receiver, "getId", "getId()", (void*) &LayerData_getId))(c23_receiver); }))); }); }))); auto jo5 = J_X(J_X(java_to_string(J_X(({ auto jo7 = J_X(J_X(SmallIntegerSingletonFactory_getInstance())); ({ void* c23_receiver = (void*) (jo7); ((typeof(&SmallIntegerSingletonFactory_getAt)) java_virtual_method(c23_receiver, "getAt", "getAt(int|)", (void*) &SmallIntegerSingletonFactory_getAt))(c23_receiver, J_X(({ void* c23_receiver = (void*) (tileLayer); ((typeof(&LayerData_getId)) java_virtual_method(c23_receiver, "getId", "getId()", (void*) &LayerData_getId))(c23_receiver); }))); }); }))))); RaceTrackInfo_new(jo4, jo5, J_X(RaceTrackFrictionProperties_new(0, 0)), foregroundColor, backgroundColor, 0, 0, 0); }))); auto jo2 = J_X(J_X(({ RaceTrackData_staticInit(); auto jo8 = J_X(J_X(({ void* c23_receiver = (void*) (J_X(SmallIntegerSingletonFactory_getInstance())); ((typeof(&SmallIntegerSingletonFactory_getAt)) java_virtual_method(c23_receiver, "getAt", "getAt(int|)", (void*) &SmallIntegerSingletonFactory_getAt))(c23_receiver, 0); }))); RaceTrackData_new(jo8, J_X(({ void* c23_receiver = (void*) (map); ((typeof(&MapData_getTileWidth)) java_virtual_method(c23_receiver, "getTileWidth", "getTileWidth()", (void*) &MapData_getTileWidth))(c23_receiver); })), J_X(({ void* c23_receiver = (void*) (map); ((typeof(&MapData_getTileHeight)) java_virtual_method(c23_receiver, "getTileHeight", "getTileHeight()", (void*) &MapData_getTileHeight))(c23_receiver); })), J_X(J_X(({ void* c23_receiver = (void*) (map); ((typeof(&MapData_getTileWidth)) java_virtual_method(c23_receiver, "getTileWidth", "getTileWidth()", (void*) &MapData_getTileWidth))(c23_receiver); })) / 4), J_X(J_X(({ void* c23_receiver = (void*) (map); ((typeof(&MapData_getTileHeight)) java_virtual_method(c23_receiver, "getTileHeight", "getTileHeight()", (void*) &MapData_getTileHeight))(c23_receiver); })) / 4), cellTypeIdToGeographicMapCellType, J_X(({ void* c23_receiver = (void*) (tileLayer); ((typeof(&TileLayer_getMapArray)) java_virtual_method(c23_receiver, "getMapArray", "getMapArray()", (void*) &TileLayer_getMapArray))(c23_receiver); }))); }))); auto jo3 = J_X(J_X(SimpleGeographicMapCellPositionFactory_new())); RaceTrackGeographicMap_init(&this->base, jo1, jo2, tiledLayerFactoryInterface, jo3, J_X(GeographicMapCellPositionBaseFactory_new()), geographicMapCellTypeFactory, customMapGeneratorBaseFactory); }));
        GDGeographicMap_initFields(this);
        J_S(J_SET(this->map, map));
        J_VAR(BasicArrayList*, tileList, J_X(BasicArrayListD_new()));
        J_S(((typeof(&GDGeographicMap_createAnimationTiles)) java_virtual_method(this, "createAnimationTiles", "createAnimationTiles(BasicArrayList|)", (void*) &GDGeographicMap_createAnimationTiles))(this, tileList));
        int32_t size = J_X(J_X(({ void* c23_receiver = (void*) (tileList); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); })));
        J_S(J_SET(this->animationTileIndexArray, J_X(JAVA_ARRAY_NEW(int32_t, size))));
        J_S(J_SET(this->startTimeFrameArray, J_X(JAVA_ARRAY_NEW(int64_t, size))));
        J_S(J_SET(this->currentFrameArray, J_X(JAVA_ARRAY_NEW(int32_t, size))));
        J_S(J_SET(this->animationArray, J_X(JAVA_ARRAY_NEW(Animation*, size))));
        J_S(((typeof(&GDGeographicMap_setAnimations)) java_virtual_method(this, "setAnimations", "setAnimations(BasicArrayList|)", (void*) &GDGeographicMap_setAnimations))(this, tileList));
}

GDGeographicMap* GDGeographicMap_new(AllBinaryTiledLayerFactoryInterface* tiledLayerFactoryInterface, TileLayer* tileLayer, int32_t* cellTypeIdToGeographicMapCellType, TiledMap* map, Image* tileSetImage, GeographicMapCellTypeFactory* geographicMapCellTypeFactory, BasicColor* foregroundColor, BasicColor* backgroundColor, BasicColor* debugColor, CustomMapGeneratorBaseFactory* customMapGeneratorBaseFactory) {
    GDGeographicMap* this = JAVA_NEW(GDGeographicMap);
    GDGeographicMap_init(this, tiledLayerFactoryInterface, tileLayer, cellTypeIdToGeographicMapCellType, map, tileSetImage, geographicMapCellTypeFactory, foregroundColor, backgroundColor, debugColor, customMapGeneratorBaseFactory);
    return this;
}


TiledMap* GDGeographicMap_getMap(GDGeographicMap* this) {
        return J_X(J_F(this->map));
}


void GDGeographicMap_createAnimationTiles(GDGeographicMap* this, BasicArrayList* tileList) {
        J_VAR(BasicArrayList*, tileSetList, J_X(({ void* c23_receiver = (void*) (J_F(this->map)); ((typeof(&MapData_getTileSets)) java_virtual_method(c23_receiver, "getTileSets", "getTileSets()", (void*) &MapData_getTileSets))(c23_receiver); })));
        int32_t size = J_X(J_X(({ void* c23_receiver = (void*) (tileSetList); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); })));
        if (size > 0) {
            J_VAR0(TileSet*, tileSet);
            J_VAR0(Tile*, tile);
            J_VAR0(Animation*, animation);
            int32_t tileCount = 0;
            for (int32_t index = 0; index < size; index++) {
                J_S(J_SETV(tileSet, J_X(((TileSet*) J_X(({ void* c23_receiver = (void*) (tileSetList); ((typeof(&BasicArrayList_get)) java_virtual_method(c23_receiver, "get", "get(int|)", (void*) &BasicArrayList_get))(c23_receiver, index); }))))));
                J_S(tileCount = J_X(({ void* c23_receiver = (void*) (tileSet); ((typeof(&TileSetData_getTilecount)) java_virtual_method(c23_receiver, "getTilecount", "getTilecount()", (void*) &TileSetData_getTilecount))(c23_receiver); })));
                for (int32_t index2 = 0; index2 < tileCount; index2++) {
                    J_S(J_SETV(tile, J_X(({ void* c23_receiver = (void*) (tileSet); ((typeof(&TileSet_getTile)) java_virtual_method(c23_receiver, "getTile", "getTile(int|)", (void*) &TileSet_getTile))(c23_receiver, index2); }))));
                    J_S(J_SETV(animation, J_X(({ void* c23_receiver = (void*) (tile); ((typeof(&TileData_getAnimation)) java_virtual_method(c23_receiver, "getAnimation", "getAnimation()", (void*) &TileData_getAnimation))(c23_receiver); }))));
                    if (J_X(animation != J_LS(Animation_staticInit(), Animation_NULL_ANIMATION))) {
                        J_S(({ void* c23_receiver = (void*) (tileList); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, tile); }));
                    }
                }
            }
        }
}


void GDGeographicMap_setAnimations(GDGeographicMap* this, BasicArrayList* tileList) {
        J_VAR(Features*, features, J_X(Features_getInstance()));
        J_VAR(OpenGLFeatureFactory*, openGLFeatureFactory, J_X(OpenGLFeatureFactory_getInstance()));
        if (J_X(J_X(({ void* c23_receiver = (void*) (features); ((typeof(&Features_isFeature)) java_virtual_method(c23_receiver, "isFeature", "isFeature(Feature|)", (void*) &Features_isFeature))(c23_receiver, J_F(openGLFeatureFactory->OPENGL_2D_AND_3D)); })) || J_X(({ void* c23_receiver = (void*) (features); ((typeof(&Features_isFeature)) java_virtual_method(c23_receiver, "isFeature", "isFeature(Feature|)", (void*) &Features_isFeature))(c23_receiver, J_F(openGLFeatureFactory->OPENGL_3D)); })))) {
            return;
        }
        int32_t size = J_X(J_X(({ void* c23_receiver = (void*) (tileList); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); })));
        int32_t animationTileIndex = 0;
        J_VAR(const char*, CREATING_ANIMATION_TILE, "Creating AnimationTile: ");
        J_VAR0(Tile*, tile);
        J_VAR0(Animation*, animation);
        J_VAR(AllBinaryJ2METiledLayer*, allBinaryJ2METiledLayer, J_X(((AllBinaryJ2METiledLayer*) J_X(((typeof(&BaseRaceTrackGeographicMap_getAllBinaryTiledLayer)) java_virtual_method(this, "getAllBinaryTiledLayer", "getAllBinaryTiledLayer()", (void*) &BaseRaceTrackGeographicMap_getAllBinaryTiledLayer))((void*) this)))));
        J_VAR(TiledLayer*, tiledLayer, J_X(({ void* c23_receiver = (void*) (allBinaryJ2METiledLayer); ((typeof(&AllBinaryJ2METiledLayer_getTiledLayer)) java_virtual_method(c23_receiver, "getTiledLayer", "getTiledLayer()", (void*) &AllBinaryJ2METiledLayer_getTiledLayer))(c23_receiver); })));
        for (int32_t index = 0; index < size; index++) {
            J_S(J_SETV(tile, J_X(((Tile*) J_X(({ void* c23_receiver = (void*) (tileList); ((typeof(&BasicArrayList_get)) java_virtual_method(c23_receiver, "get", "get(int|)", (void*) &BasicArrayList_get))(c23_receiver, index); }))))));
            J_S(animationTileIndex = J_X(({ void* c23_receiver = (void*) (tiledLayer); ((typeof(&TiledLayer_createAnimatedTile)) java_virtual_method(c23_receiver, "createAnimatedTile", "createAnimatedTile(int|)", (void*) &TiledLayer_createAnimatedTile))(c23_receiver, J_X(({ void* c23_receiver = (void*) (tile); ((typeof(&TileData_getId)) java_virtual_method(c23_receiver, "getId", "getId()", (void*) &TileData_getId))(c23_receiver); }))); })));
            J_S(({ void* c23_receiver = (void*) (J_F(this->base.base.logUtil)); ((typeof(&LogUtil_putF)) java_virtual_method(c23_receiver, "putF", "putF(String|Any|String|)", (void*) &LogUtil_putF))(c23_receiver, J_X(java_concat(CREATING_ANIMATION_TILE, java_string_of(animationTileIndex))), this, J_L(J_F(this->base.base.base.base.commonStrings)->PROCESS)); }));
            J_S(J_SET((*JAVA_AT(J_F(this->animationArray), index)), J_X((J_SETV(animation, J_X(({ void* c23_receiver = (void*) (tile); ((typeof(&TileData_getAnimation)) java_virtual_method(c23_receiver, "getAnimation", "getAnimation()", (void*) &TileData_getAnimation))(c23_receiver); })))))));
            J_S(J_SET((*JAVA_AT(J_F(this->animationTileIndexArray), index)), animationTileIndex));
            J_S(({ auto jo1 = J_X(J_X(({ void* c23_receiver = (void*) ((J_X(((TileLayer*) J_X(({ void* c23_receiver = (void*) (J_F(this->map)); ((typeof(&TiledMap_getLayer)) java_virtual_method(c23_receiver, "getLayer", "getLayer(int|)", (void*) &TiledMap_getLayer))(c23_receiver, 0); })))))); ((typeof(&TileLayer_getMapArray)) java_virtual_method(c23_receiver, "getMapArray", "getMapArray()", (void*) &TileLayer_getMapArray))(c23_receiver); }))); ({ void* c23_receiver = (void*) (allBinaryJ2METiledLayer); ((typeof(&AllBinaryTiledLayer_updateCells)) java_virtual_method(c23_receiver, "updateCells", "updateCells(int[][]|int|int|)", (void*) &AllBinaryTiledLayer_updateCells))(c23_receiver, jo1, J_X(({ void* c23_receiver = (void*) ((J_X(((Frame*) J_X(({ void* c23_receiver = (void*) (J_X(({ void* c23_receiver = (void*) (animation); ((typeof(&Animation_getFrame)) java_virtual_method(c23_receiver, "getFrame", "getFrame()", (void*) &Animation_getFrame))(c23_receiver); }))); ((typeof(&BasicArrayList_get)) java_virtual_method(c23_receiver, "get", "get(int|)", (void*) &BasicArrayList_get))(c23_receiver, 0); })))))); ((typeof(&Frame_getTileid)) java_virtual_method(c23_receiver, "getTileid", "getTileid()", (void*) &Frame_getTileid))(c23_receiver); })), animationTileIndex); }); }));
        }
}


void GDGeographicMap_update(GDGeographicMap* this) {
        J_VAR(Features*, features, J_X(Features_getInstance()));
        J_VAR(OpenGLFeatureFactory*, openGLFeatureFactory, J_X(OpenGLFeatureFactory_getInstance()));
        if (J_X(J_X(({ void* c23_receiver = (void*) (features); ((typeof(&Features_isFeature)) java_virtual_method(c23_receiver, "isFeature", "isFeature(Feature|)", (void*) &Features_isFeature))(c23_receiver, J_F(openGLFeatureFactory->OPENGL_2D_AND_3D)); })) || J_X(({ void* c23_receiver = (void*) (features); ((typeof(&Features_isFeature)) java_virtual_method(c23_receiver, "isFeature", "isFeature(Feature|)", (void*) &Features_isFeature))(c23_receiver, J_F(openGLFeatureFactory->OPENGL_3D)); })))) {
            return;
        }
        int64_t startTime = J_X(J_L(J_X(GameTickTimeDelayHelperFactory_getInstance())->startTime));
        int32_t size = J_X(J_X(java_array_length(J_F(this->animationArray))));
        J_VAR0(Animation*, animation);
        J_VAR0(Frame*, frame);
        J_VAR(TiledLayer*, tiledLayer, J_X(({ void* c23_receiver = (void*) ((J_X(((AllBinaryJ2METiledLayer*) J_X(((typeof(&BaseRaceTrackGeographicMap_getAllBinaryTiledLayer)) java_virtual_method(this, "getAllBinaryTiledLayer", "getAllBinaryTiledLayer()", (void*) &BaseRaceTrackGeographicMap_getAllBinaryTiledLayer))((void*) this)))))); ((typeof(&AllBinaryJ2METiledLayer_getTiledLayer)) java_virtual_method(c23_receiver, "getTiledLayer", "getTiledLayer()", (void*) &AllBinaryJ2METiledLayer_getTiledLayer))(c23_receiver); })));
        for (int32_t index = 0; index < size; index++) {
            J_S(J_SETV(animation, J_X(((Animation*) J_L((*JAVA_AT(J_F(this->animationArray), index)))))));
            J_S(J_SETV(frame, J_X(((Frame*) J_X(({ auto jo1 = J_X(J_X(({ void* c23_receiver = (void*) (animation); ((typeof(&Animation_getFrame)) java_virtual_method(c23_receiver, "getFrame", "getFrame()", (void*) &Animation_getFrame))(c23_receiver); }))); ({ void* c23_receiver = (void*) (jo1); ((typeof(&BasicArrayList_get)) java_virtual_method(c23_receiver, "get", "get(int|)", (void*) &BasicArrayList_get))(c23_receiver, J_L((*JAVA_AT(J_F(this->currentFrameArray), index)))); }); }))))));
            if (J_X(({ auto jo2 = J_X(J_X(startTime - J_L((*JAVA_AT(J_F(this->startTimeFrameArray), index))))); (bool) (jo2 > ((int64_t) J_X(({ void* c23_receiver = (void*) (frame); ((typeof(&Frame_getDuration)) java_virtual_method(c23_receiver, "getDuration", "getDuration()", (void*) &Frame_getDuration))(c23_receiver); })))); }))) {
                J_S(J_SET((*JAVA_AT(J_F(this->startTimeFrameArray), index)), startTime));
                J_S(({ void* c23_receiver = (void*) (tiledLayer); ((typeof(&TiledLayer_setAnimatedTile)) java_virtual_method(c23_receiver, "setAnimatedTile", "setAnimatedTile(int|int|)", (void*) &TiledLayer_setAnimatedTile))(c23_receiver, J_L((*JAVA_AT(J_F(this->animationTileIndexArray), index))), J_X(({ void* c23_receiver = (void*) (frame); ((typeof(&Frame_getTileid)) java_virtual_method(c23_receiver, "getTileid", "getTileid()", (void*) &Frame_getTileid))(c23_receiver); }))); }));
                if (J_X(({ auto jo3 = J_X(J_X(J_L((*JAVA_AT(J_F(this->currentFrameArray), index))) + 1)); (bool) (jo3 < J_X(({ void* c23_receiver = (void*) (J_X(({ void* c23_receiver = (void*) (animation); ((typeof(&Animation_getFrame)) java_virtual_method(c23_receiver, "getFrame", "getFrame()", (void*) &Animation_getFrame))(c23_receiver); }))); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); }))); }))) {
                    J_S((*JAVA_AT(J_F(this->currentFrameArray), index))++);
                } else {
                    J_S(J_SET((*JAVA_AT(J_F(this->currentFrameArray), index)), 0));
                }
            }
        }
}


void GDGeographicMap_reset(GDGeographicMap* this) {
        J_VAR(AllBinaryTiledLayer*, allBinaryTiledLayer, J_X(((typeof(&BaseRaceTrackGeographicMap_getAllBinaryTiledLayer)) java_virtual_method(this, "getAllBinaryTiledLayer", "getAllBinaryTiledLayer()", (void*) &BaseRaceTrackGeographicMap_getAllBinaryTiledLayer))((void*) this)));
        int32_t lastHeight = J_X(J_X(({ void* c23_receiver = (void*) (J_X(GameTickDisplayInfoSingleton_getInstance())); ((typeof(&GameTickDisplayInfoSingleton_getLastHeight)) java_virtual_method(c23_receiver, "getLastHeight", "getLastHeight()", (void*) &GameTickDisplayInfoSingleton_getLastHeight))(c23_receiver); })));
        int32_t y = J_X(J_X(-lastHeight + J_X(({ void* c23_receiver = (void*) (allBinaryTiledLayer); ((typeof(&Layer_getHeight)) java_virtual_method(c23_receiver, "getHeight", "getHeight()", (void*) &Layer_getHeight))(c23_receiver); }))));
        J_S(({ void* c23_receiver = (void*) (allBinaryTiledLayer); ((typeof(&Layer_setPosition)) java_virtual_method(c23_receiver, "setPosition", "setPosition(int|int|int|)", (void*) &Layer_setPosition))(c23_receiver, 0, -y, J_X(({ void* c23_receiver = (void*) (allBinaryTiledLayer); ((typeof(&Layer_getZP)) java_virtual_method(c23_receiver, "getZP", "getZP()", (void*) &Layer_getZP))(c23_receiver); }))); }));
}


// throws Exception
GeographicMapCellPosition* GDGeographicMap_getCellPositionAtXY(GDGeographicMap* this, int32_t x, int32_t y) {
        J_VAR(AllBinaryTiledLayer*, allBinaryTiledLayer, J_X(((typeof(&BaseRaceTrackGeographicMap_getAllBinaryTiledLayer)) java_virtual_method(this, "getAllBinaryTiledLayer", "getAllBinaryTiledLayer()", (void*) &BaseRaceTrackGeographicMap_getAllBinaryTiledLayer))((void*) this)));
        return J_X(J_X(({ auto jo1 = J_X(J_X(x + J_X(({ void* c23_receiver = (void*) (allBinaryTiledLayer); ((typeof(&Layer_getXP)) java_virtual_method(c23_receiver, "getXP", "getXP()", (void*) &Layer_getXP))(c23_receiver); })))); BasicGeographicMap_getCellPositionAtXY((void*) (&this->base), jo1, J_X(y + J_X(({ void* c23_receiver = (void*) (allBinaryTiledLayer); ((typeof(&Layer_getYP)) java_virtual_method(c23_receiver, "getYP", "getYP()", (void*) &Layer_getYP))(c23_receiver); })))); })));
}


GeographicMapCellPosition* GDGeographicMap_getCellPositionAtXYNoThrow(GDGeographicMap* this, int32_t x, int32_t y) {
        J_VAR(AllBinaryTiledLayer*, allBinaryTiledLayer, J_X(((typeof(&BaseRaceTrackGeographicMap_getAllBinaryTiledLayer)) java_virtual_method(this, "getAllBinaryTiledLayer", "getAllBinaryTiledLayer()", (void*) &BaseRaceTrackGeographicMap_getAllBinaryTiledLayer))((void*) this)));
        return J_X(J_X(({ auto jo1 = J_X(J_X(x + J_X(({ void* c23_receiver = (void*) (allBinaryTiledLayer); ((typeof(&Layer_getXP)) java_virtual_method(c23_receiver, "getXP", "getXP()", (void*) &Layer_getXP))(c23_receiver); })))); BasicGeographicMap_getCellPositionAtXYNoThrow((void*) (&this->base), jo1, J_X(y + J_X(({ void* c23_receiver = (void*) (allBinaryTiledLayer); ((typeof(&Layer_getYP)) java_virtual_method(c23_receiver, "getYP", "getYP()", (void*) &Layer_getYP))(c23_receiver); })))); })));
}

