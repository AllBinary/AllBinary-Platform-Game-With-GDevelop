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











void GDGeographicMap_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDGeographicMap_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDGeographicMap", "RaceTrackGeographicMap");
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
}

static void GDGeographicMap_initFields(GDGeographicMap* this) {
    
    
    
    
    
}


void GDGeographicMap_init(GDGeographicMap* this, AllBinaryTiledLayerFactoryInterface* tiledLayerFactoryInterface, TileLayer* tileLayer, int32_t* cellTypeIdToGeographicMapCellType, TiledMap* map, Image* tileSetImage, GeographicMapCellTypeFactory* geographicMapCellTypeFactory, BasicColor* foregroundColor, BasicColor* backgroundColor, BasicColor* debugColor, CustomMapGeneratorBaseFactory* customMapGeneratorBaseFactory) {
    GDGeographicMap_register();
    GDGeographicMap_staticInit();
        RaceTrackGeographicMap_init(&this->base, RaceTrackInfo_new(({ void* c23_receiver = (void*) (SmallIntegerSingletonFactory_getInstance()); ((typeof(&SmallIntegerSingletonFactory_getAt)) java_virtual_method(c23_receiver, "getAt", "getAt(int|)", (void*) &SmallIntegerSingletonFactory_getAt))(c23_receiver, ({ void* c23_receiver = (void*) (tileLayer); ((typeof(&LayerData_getId)) java_virtual_method(c23_receiver, "getId", "getId()", (void*) &LayerData_getId))(c23_receiver); })); }), java_string_of(({ void* c23_receiver = (void*) (SmallIntegerSingletonFactory_getInstance()); ((typeof(&SmallIntegerSingletonFactory_getAt)) java_virtual_method(c23_receiver, "getAt", "getAt(int|)", (void*) &SmallIntegerSingletonFactory_getAt))(c23_receiver, ({ void* c23_receiver = (void*) (tileLayer); ((typeof(&LayerData_getId)) java_virtual_method(c23_receiver, "getId", "getId()", (void*) &LayerData_getId))(c23_receiver); })); })), RaceTrackFrictionProperties_new(0, 0), foregroundColor, backgroundColor, 0, 0, 0), RaceTrackData_new(({ void* c23_receiver = (void*) (SmallIntegerSingletonFactory_getInstance()); ((typeof(&SmallIntegerSingletonFactory_getAt)) java_virtual_method(c23_receiver, "getAt", "getAt(int|)", (void*) &SmallIntegerSingletonFactory_getAt))(c23_receiver, 0); }), ({ void* c23_receiver = (void*) (map); ((typeof(&MapData_getTileWidth)) java_virtual_method(c23_receiver, "getTileWidth", "getTileWidth()", (void*) &MapData_getTileWidth))(c23_receiver); }), ({ void* c23_receiver = (void*) (map); ((typeof(&MapData_getTileHeight)) java_virtual_method(c23_receiver, "getTileHeight", "getTileHeight()", (void*) &MapData_getTileHeight))(c23_receiver); }), ({ void* c23_receiver = (void*) (map); ((typeof(&MapData_getTileWidth)) java_virtual_method(c23_receiver, "getTileWidth", "getTileWidth()", (void*) &MapData_getTileWidth))(c23_receiver); }) / 4, ({ void* c23_receiver = (void*) (map); ((typeof(&MapData_getTileHeight)) java_virtual_method(c23_receiver, "getTileHeight", "getTileHeight()", (void*) &MapData_getTileHeight))(c23_receiver); }) / 4, cellTypeIdToGeographicMapCellType, ({ void* c23_receiver = (void*) (tileLayer); ((typeof(&TileLayer_getMapArray)) java_virtual_method(c23_receiver, "getMapArray", "getMapArray()", (void*) &TileLayer_getMapArray))(c23_receiver); })), tiledLayerFactoryInterface, SimpleGeographicMapCellPositionFactory_new(), GeographicMapCellPositionBaseFactory_new(), geographicMapCellTypeFactory, customMapGeneratorBaseFactory);
        GDGeographicMap_initFields(this);
        this->map = map;
        BasicArrayList* tileList = BasicArrayListD_new();
        ((typeof(&GDGeographicMap_createAnimationTiles)) java_virtual_method(this, "createAnimationTiles", "createAnimationTiles(BasicArrayList|)", (void*) &GDGeographicMap_createAnimationTiles))(this, tileList);
        int32_t size = ({ void* c23_receiver = (void*) (tileList); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); });
        this->animationTileIndexArray = ((int32_t*) java_array_new(sizeof(int32_t), size));
        this->startTimeFrameArray = ((int64_t*) java_array_new(sizeof(int64_t), size));
        this->currentFrameArray = ((int32_t*) java_array_new(sizeof(int32_t), size));
        this->animationArray = ((Animation**) java_array_new(sizeof(Animation*), size));
        ((typeof(&GDGeographicMap_setAnimations)) java_virtual_method(this, "setAnimations", "setAnimations(BasicArrayList|)", (void*) &GDGeographicMap_setAnimations))(this, tileList);
}

GDGeographicMap* GDGeographicMap_new(AllBinaryTiledLayerFactoryInterface* tiledLayerFactoryInterface, TileLayer* tileLayer, int32_t* cellTypeIdToGeographicMapCellType, TiledMap* map, Image* tileSetImage, GeographicMapCellTypeFactory* geographicMapCellTypeFactory, BasicColor* foregroundColor, BasicColor* backgroundColor, BasicColor* debugColor, CustomMapGeneratorBaseFactory* customMapGeneratorBaseFactory) {
    GDGeographicMap* this = java_object_alloc(sizeof(GDGeographicMap), "GDGeographicMap");
    GDGeographicMap_init(this, tiledLayerFactoryInterface, tileLayer, cellTypeIdToGeographicMapCellType, map, tileSetImage, geographicMapCellTypeFactory, foregroundColor, backgroundColor, debugColor, customMapGeneratorBaseFactory);
    return this;
}


TiledMap* GDGeographicMap_getMap(GDGeographicMap* this) {
        return this->map;
}


void GDGeographicMap_createAnimationTiles(GDGeographicMap* this, BasicArrayList* tileList) {
        BasicArrayList* tileSetList = ({ void* c23_receiver = (void*) (this->map); ((typeof(&MapData_getTileSets)) java_virtual_method(c23_receiver, "getTileSets", "getTileSets()", (void*) &MapData_getTileSets))(c23_receiver); });
        int32_t size = ({ void* c23_receiver = (void*) (tileSetList); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); });
        if (size > 0) {
            TileSet* tileSet = nullptr;
            Tile* tile = nullptr;
            Animation* animation = nullptr;
            int32_t tileCount = 0;
            for (int32_t index = 0; index < size; index++) {
                tileSet = ((TileSet*) ({ void* c23_receiver = (void*) (tileSetList); ((typeof(&BasicArrayList_get)) java_virtual_method(c23_receiver, "get", "get(int|)", (void*) &BasicArrayList_get))(c23_receiver, index); }));
                tileCount = ({ void* c23_receiver = (void*) (tileSet); ((typeof(&TileSetData_getTilecount)) java_virtual_method(c23_receiver, "getTilecount", "getTilecount()", (void*) &TileSetData_getTilecount))(c23_receiver); });
                for (int32_t index2 = 0; index2 < tileCount; index2++) {
                    tile = ({ void* c23_receiver = (void*) (tileSet); ((typeof(&TileSet_getTile)) java_virtual_method(c23_receiver, "getTile", "getTile(int|)", (void*) &TileSet_getTile))(c23_receiver, index2); });
                    animation = ({ void* c23_receiver = (void*) (tile); ((typeof(&TileData_getAnimation)) java_virtual_method(c23_receiver, "getAnimation", "getAnimation()", (void*) &TileData_getAnimation))(c23_receiver); });
                    if (animation != (Animation_staticInit(), Animation_NULL_ANIMATION)) {
                        ({ void* c23_receiver = (void*) (tileList); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, tile); });
                    }
                }
            }
        }
}


void GDGeographicMap_setAnimations(GDGeographicMap* this, BasicArrayList* tileList) {
        Features* features = Features_getInstance();
        OpenGLFeatureFactory* openGLFeatureFactory = OpenGLFeatureFactory_getInstance();
        if (({ void* c23_receiver = (void*) (features); ((typeof(&Features_isFeature)) java_virtual_method(c23_receiver, "isFeature", "isFeature(Feature|)", (void*) &Features_isFeature))(c23_receiver, openGLFeatureFactory->OPENGL_2D_AND_3D); }) || ({ void* c23_receiver = (void*) (features); ((typeof(&Features_isFeature)) java_virtual_method(c23_receiver, "isFeature", "isFeature(Feature|)", (void*) &Features_isFeature))(c23_receiver, openGLFeatureFactory->OPENGL_3D); })) {
            return;
        }
        int32_t size = ({ void* c23_receiver = (void*) (tileList); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); });
        int32_t animationTileIndex = 0;
        const char* CREATING_ANIMATION_TILE = "Creating AnimationTile: ";
        Tile* tile = nullptr;
        Animation* animation = nullptr;
        AllBinaryJ2METiledLayer* allBinaryJ2METiledLayer = ((AllBinaryJ2METiledLayer*) ((typeof(&BaseRaceTrackGeographicMap_getAllBinaryTiledLayer)) java_virtual_method(this, "getAllBinaryTiledLayer", "getAllBinaryTiledLayer()", (void*) &BaseRaceTrackGeographicMap_getAllBinaryTiledLayer))((void*) this));
        TiledLayer* tiledLayer = ({ void* c23_receiver = (void*) (allBinaryJ2METiledLayer); ((typeof(&AllBinaryJ2METiledLayer_getTiledLayer)) java_virtual_method(c23_receiver, "getTiledLayer", "getTiledLayer()", (void*) &AllBinaryJ2METiledLayer_getTiledLayer))(c23_receiver); });
        for (int32_t index = 0; index < size; index++) {
            tile = ((Tile*) ({ void* c23_receiver = (void*) (tileList); ((typeof(&BasicArrayList_get)) java_virtual_method(c23_receiver, "get", "get(int|)", (void*) &BasicArrayList_get))(c23_receiver, index); }));
            animationTileIndex = ({ void* c23_receiver = (void*) (tiledLayer); ((typeof(&TiledLayer_createAnimatedTile)) java_virtual_method(c23_receiver, "createAnimatedTile", "createAnimatedTile(int|)", (void*) &TiledLayer_createAnimatedTile))(c23_receiver, ({ void* c23_receiver = (void*) (tile); ((typeof(&TileData_getId)) java_virtual_method(c23_receiver, "getId", "getId()", (void*) &TileData_getId))(c23_receiver); })); });
            ({ void* c23_receiver = (void*) (this->base.base.logUtil); ((typeof(&LogUtil_putF)) java_virtual_method(c23_receiver, "putF", "putF(String|Any|String|)", (void*) &LogUtil_putF))(c23_receiver, java_concat(CREATING_ANIMATION_TILE, java_string_of(animationTileIndex)), this, this->base.base.base.base.commonStrings->PROCESS); });
            animation = ({ void* c23_receiver = (void*) (tile); ((typeof(&TileData_getAnimation)) java_virtual_method(c23_receiver, "getAnimation", "getAnimation()", (void*) &TileData_getAnimation))(c23_receiver); });
            this->animationArray[index] = animation;
            this->animationTileIndexArray[index] = animationTileIndex;
            ({ void* c23_receiver = (void*) (allBinaryJ2METiledLayer); ((typeof(&AllBinaryTiledLayer_updateCells)) java_virtual_method(c23_receiver, "updateCells", "updateCells(int[][]|int|int|)", (void*) &AllBinaryTiledLayer_updateCells))(c23_receiver, ({ void* c23_receiver = (void*) ((((TileLayer*) ({ void* c23_receiver = (void*) (this->map); ((typeof(&TiledMap_getLayer)) java_virtual_method(c23_receiver, "getLayer", "getLayer(int|)", (void*) &TiledMap_getLayer))(c23_receiver, 0); })))); ((typeof(&TileLayer_getMapArray)) java_virtual_method(c23_receiver, "getMapArray", "getMapArray()", (void*) &TileLayer_getMapArray))(c23_receiver); }), ({ void* c23_receiver = (void*) ((((Frame*) ({ void* c23_receiver = (void*) (({ void* c23_receiver = (void*) (animation); ((typeof(&Animation_getFrame)) java_virtual_method(c23_receiver, "getFrame", "getFrame()", (void*) &Animation_getFrame))(c23_receiver); })); ((typeof(&BasicArrayList_get)) java_virtual_method(c23_receiver, "get", "get(int|)", (void*) &BasicArrayList_get))(c23_receiver, 0); })))); ((typeof(&Frame_getTileid)) java_virtual_method(c23_receiver, "getTileid", "getTileid()", (void*) &Frame_getTileid))(c23_receiver); }), animationTileIndex); });
        }
}


void GDGeographicMap_update(GDGeographicMap* this) {
        Features* features = Features_getInstance();
        OpenGLFeatureFactory* openGLFeatureFactory = OpenGLFeatureFactory_getInstance();
        if (({ void* c23_receiver = (void*) (features); ((typeof(&Features_isFeature)) java_virtual_method(c23_receiver, "isFeature", "isFeature(Feature|)", (void*) &Features_isFeature))(c23_receiver, openGLFeatureFactory->OPENGL_2D_AND_3D); }) || ({ void* c23_receiver = (void*) (features); ((typeof(&Features_isFeature)) java_virtual_method(c23_receiver, "isFeature", "isFeature(Feature|)", (void*) &Features_isFeature))(c23_receiver, openGLFeatureFactory->OPENGL_3D); })) {
            return;
        }
        int64_t startTime = GameTickTimeDelayHelperFactory_getInstance()->startTime;
        int32_t size = java_array_length(this->animationArray);
        Animation* animation = nullptr;
        Frame* frame = nullptr;
        TiledLayer* tiledLayer = ({ void* c23_receiver = (void*) ((((AllBinaryJ2METiledLayer*) ((typeof(&BaseRaceTrackGeographicMap_getAllBinaryTiledLayer)) java_virtual_method(this, "getAllBinaryTiledLayer", "getAllBinaryTiledLayer()", (void*) &BaseRaceTrackGeographicMap_getAllBinaryTiledLayer))((void*) this)))); ((typeof(&AllBinaryJ2METiledLayer_getTiledLayer)) java_virtual_method(c23_receiver, "getTiledLayer", "getTiledLayer()", (void*) &AllBinaryJ2METiledLayer_getTiledLayer))(c23_receiver); });
        for (int32_t index = 0; index < size; index++) {
            animation = ((Animation*) this->animationArray[index]);
            frame = ((Frame*) ({ void* c23_receiver = (void*) (({ void* c23_receiver = (void*) (animation); ((typeof(&Animation_getFrame)) java_virtual_method(c23_receiver, "getFrame", "getFrame()", (void*) &Animation_getFrame))(c23_receiver); })); ((typeof(&BasicArrayList_get)) java_virtual_method(c23_receiver, "get", "get(int|)", (void*) &BasicArrayList_get))(c23_receiver, this->currentFrameArray[index]); }));
            if (startTime - this->startTimeFrameArray[index] > ((int64_t) ({ void* c23_receiver = (void*) (frame); ((typeof(&Frame_getDuration)) java_virtual_method(c23_receiver, "getDuration", "getDuration()", (void*) &Frame_getDuration))(c23_receiver); }))) {
                this->startTimeFrameArray[index] = startTime;
                ({ void* c23_receiver = (void*) (tiledLayer); ((typeof(&TiledLayer_setAnimatedTile)) java_virtual_method(c23_receiver, "setAnimatedTile", "setAnimatedTile(int|int|)", (void*) &TiledLayer_setAnimatedTile))(c23_receiver, this->animationTileIndexArray[index], ({ void* c23_receiver = (void*) (frame); ((typeof(&Frame_getTileid)) java_virtual_method(c23_receiver, "getTileid", "getTileid()", (void*) &Frame_getTileid))(c23_receiver); })); });
                if (this->currentFrameArray[index] + 1 < ({ void* c23_receiver = (void*) (({ void* c23_receiver = (void*) (animation); ((typeof(&Animation_getFrame)) java_virtual_method(c23_receiver, "getFrame", "getFrame()", (void*) &Animation_getFrame))(c23_receiver); })); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); })) {
                    this->currentFrameArray[index]++;
                } else {
                    this->currentFrameArray[index] = 0;
                }
            }
        }
}


void GDGeographicMap_reset(GDGeographicMap* this) {
        AllBinaryTiledLayer* allBinaryTiledLayer = ((typeof(&BaseRaceTrackGeographicMap_getAllBinaryTiledLayer)) java_virtual_method(this, "getAllBinaryTiledLayer", "getAllBinaryTiledLayer()", (void*) &BaseRaceTrackGeographicMap_getAllBinaryTiledLayer))((void*) this);
        int32_t lastHeight = ({ void* c23_receiver = (void*) (GameTickDisplayInfoSingleton_getInstance()); ((typeof(&GameTickDisplayInfoSingleton_getLastHeight)) java_virtual_method(c23_receiver, "getLastHeight", "getLastHeight()", (void*) &GameTickDisplayInfoSingleton_getLastHeight))(c23_receiver); });
        int32_t y = -lastHeight + ({ void* c23_receiver = (void*) (allBinaryTiledLayer); ((typeof(&Layer_getHeight)) java_virtual_method(c23_receiver, "getHeight", "getHeight()", (void*) &Layer_getHeight))(c23_receiver); });
        ({ void* c23_receiver = (void*) (allBinaryTiledLayer); ((typeof(&Layer_setPosition)) java_virtual_method(c23_receiver, "setPosition", "setPosition(int|int|int|)", (void*) &Layer_setPosition))(c23_receiver, 0, -y, ({ void* c23_receiver = (void*) (allBinaryTiledLayer); ((typeof(&Layer_getZP)) java_virtual_method(c23_receiver, "getZP", "getZP()", (void*) &Layer_getZP))(c23_receiver); })); });
}


// throws Exception
GeographicMapCellPosition* GDGeographicMap_getCellPositionAtXY(GDGeographicMap* this, int32_t x, int32_t y) {
        AllBinaryTiledLayer* allBinaryTiledLayer = ((typeof(&BaseRaceTrackGeographicMap_getAllBinaryTiledLayer)) java_virtual_method(this, "getAllBinaryTiledLayer", "getAllBinaryTiledLayer()", (void*) &BaseRaceTrackGeographicMap_getAllBinaryTiledLayer))((void*) this);
        return BasicGeographicMap_getCellPositionAtXY((void*) (&this->base), x + ({ void* c23_receiver = (void*) (allBinaryTiledLayer); ((typeof(&Layer_getXP)) java_virtual_method(c23_receiver, "getXP", "getXP()", (void*) &Layer_getXP))(c23_receiver); }), y + ({ void* c23_receiver = (void*) (allBinaryTiledLayer); ((typeof(&Layer_getYP)) java_virtual_method(c23_receiver, "getYP", "getYP()", (void*) &Layer_getYP))(c23_receiver); }));
}


GeographicMapCellPosition* GDGeographicMap_getCellPositionAtXYNoThrow(GDGeographicMap* this, int32_t x, int32_t y) {
        AllBinaryTiledLayer* allBinaryTiledLayer = ((typeof(&BaseRaceTrackGeographicMap_getAllBinaryTiledLayer)) java_virtual_method(this, "getAllBinaryTiledLayer", "getAllBinaryTiledLayer()", (void*) &BaseRaceTrackGeographicMap_getAllBinaryTiledLayer))((void*) this);
        return BasicGeographicMap_getCellPositionAtXYNoThrow((void*) (&this->base), x + ({ void* c23_receiver = (void*) (allBinaryTiledLayer); ((typeof(&Layer_getXP)) java_virtual_method(c23_receiver, "getXP", "getXP()", (void*) &Layer_getXP))(c23_receiver); }), y + ({ void* c23_receiver = (void*) (allBinaryTiledLayer); ((typeof(&Layer_getYP)) java_virtual_method(c23_receiver, "getYP", "getYP()", (void*) &Layer_getYP))(c23_receiver); }));
}

