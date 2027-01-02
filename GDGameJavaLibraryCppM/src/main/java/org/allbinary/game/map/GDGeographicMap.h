
        /*
                *  
                * Copyright (c) 2006 All Binary 
                * All Rights Reserved. 
                * Don't Duplicate or Distributed. 
                * Trade Secret Information 
                * For Internal Use Only 
                * Confidential 
                * Unpublished 
                *  
                * Created By: Travis Berthelot 
                * Date: August 6, 2006 
                *  
                *  
                * Modified By         When       ?   
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_MAP_GDGEOGRAPHICMAP_H
        #define ORG_ALLBINARY_GAME_MAP_GDGEOGRAPHICMAP_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
class Image;
class TiledLayer;
class Features;
class AllBinaryJ2METiledLayer;
class AllBinaryTiledLayer;
class BasicColor;
class GameTickDisplayInfoSingleton;
class OpenGLFeatureFactory;


class SmallIntegerSingletonFactory;
class GeographicMapCellPosition;
class GeographicMapCellPositionBaseFactory;
class GeographicMapCellTypeFactory;
class SimpleGeographicMapCellPositionFactory;
class AllBinaryTiledLayerFactoryInterface;
class CustomMapGeneratorBaseFactory;
class RaceTrackData;
class RaceTrackFrictionProperties;
#include <org/allbinary/media/graphics/geography/map/racetrack/RaceTrackGeographicMap.h>
class RaceTrackInfo;
class GameTickTimeDelayHelperFactory;
class BasicArrayList;
class BasicArrayListD;
class TiledAnimation;
class TiledFrame;
class Tile;
class TileLayer;
class TileSet;
class TiledMap;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/game/map/Object.h") && __has_include("Object.h")
#include "Object.h"
#else
class Object;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDGeographicMap: public RaceTrackGeographicMap {

    public: using JavaTwoStep = void;
    public: explicit GDGeographicMap(JavaBlank javaBlank);
        
    private: /*final*/JavaFin<TiledMap*> map = {};

    private: /*final*/JavaFin<JavaArray<int32_t>> animationTileIndexArray = {};

    private: /*final*/JavaFin<JavaArray<int64_t>> startTimeFrameArray = {};

    private: /*final*/JavaFin<JavaArray<int32_t>> currentFrameArray = {};

    private: /*final*/JavaFin<JavaArray<TiledAnimation*>> animationArray = {};

public: GDGeographicMap(AllBinaryTiledLayerFactoryInterface* tiledLayerFactoryInterface, TileLayer* tileLayer, JavaArray<int32_t> cellTypeIdToGeographicMapCellType, TiledMap* map, Image* tileSetImage, GeographicMapCellTypeFactory* geographicMapCellTypeFactory, BasicColor* foregroundColor, BasicColor* backgroundColor, BasicColor* debugColor, CustomMapGeneratorBaseFactory* customMapGeneratorBaseFactory);
public: void javaConstruct(AllBinaryTiledLayerFactoryInterface* tiledLayerFactoryInterface, TileLayer* tileLayer, JavaArray<int32_t> cellTypeIdToGeographicMapCellType, TiledMap* map, Image* tileSetImage, GeographicMapCellTypeFactory* geographicMapCellTypeFactory, BasicColor* foregroundColor, BasicColor* backgroundColor, BasicColor* debugColor, CustomMapGeneratorBaseFactory* customMapGeneratorBaseFactory);
    public: //array parameters by reference: temporaries

    public: virtual TiledMap* getMap();

    public: virtual void createAnimationTiles(BasicArrayList* tileList);

    public: virtual void setAnimations(BasicArrayList* tileList);

    public: virtual void update();

    public: virtual void reset();

                //@Throws(Exception.constructor)
            
    public: virtual GeographicMapCellPosition* getCellPositionAtXY(int32_t x, int32_t y);

    public: virtual GeographicMapCellPosition* getCellPositionAtXYNoThrow(int32_t x, int32_t y);


};

            


        #endif //ORG_ALLBINARY_GAME_MAP_GDGEOGRAPHICMAP_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_MAP_GDGEOGRAPHICMAP_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_MAP_GDGEOGRAPHICMAP_H_COMPLETE
        #if __has_include(<javax/microedition/lcdui/Image.h>)
#include <javax/microedition/lcdui/Image.h>
#endif
#if __has_include(<javax/microedition/lcdui/game/TiledLayer.h>)
#include <javax/microedition/lcdui/game/TiledLayer.h>
#endif
#if __has_include(<org/allbinary/game/configuration/feature/Features.h>)
#include <org/allbinary/game/configuration/feature/Features.h>
#endif
#if __has_include(<org/allbinary/game/layer/AllBinaryJ2METiledLayer.h>)
#include <org/allbinary/game/layer/AllBinaryJ2METiledLayer.h>
#endif
#if __has_include(<org/allbinary/game/layer/AllBinaryTiledLayer.h>)
#include <org/allbinary/game/layer/AllBinaryTiledLayer.h>
#endif
#if __has_include(<org/allbinary/graphics/color/BasicColor.h>)
#include <org/allbinary/graphics/color/BasicColor.h>
#endif
#if __has_include(<org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.h>)
#include <org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.h>
#endif
#if __has_include(<org/allbinary/graphics/opengles/OpenGLFeatureFactory.h>)
#include <org/allbinary/graphics/opengles/OpenGLFeatureFactory.h>
#endif


#if __has_include(<org/allbinary/logic/math/SmallIntegerSingletonFactory.h>)
#include <org/allbinary/logic/math/SmallIntegerSingletonFactory.h>
#endif
#if __has_include(<org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.h>)
#include <org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.h>
#endif
#if __has_include(<org/allbinary/media/graphics/geography/map/GeographicMapCellPositionBaseFactory.h>)
#include <org/allbinary/media/graphics/geography/map/GeographicMapCellPositionBaseFactory.h>
#endif
#if __has_include(<org/allbinary/media/graphics/geography/map/GeographicMapCellTypeFactory.h>)
#include <org/allbinary/media/graphics/geography/map/GeographicMapCellTypeFactory.h>
#endif
#if __has_include(<org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory.h>)
#include <org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory.h>
#endif
#if __has_include(<org/allbinary/media/graphics/geography/map/racetrack/AllBinaryTiledLayerFactoryInterface.h>)
#include <org/allbinary/media/graphics/geography/map/racetrack/AllBinaryTiledLayerFactoryInterface.h>
#endif
#if __has_include(<org/allbinary/media/graphics/geography/map/racetrack/CustomMapGeneratorBaseFactory.h>)
#include <org/allbinary/media/graphics/geography/map/racetrack/CustomMapGeneratorBaseFactory.h>
#endif
#if __has_include(<org/allbinary/media/graphics/geography/map/racetrack/RaceTrackData.h>)
#include <org/allbinary/media/graphics/geography/map/racetrack/RaceTrackData.h>
#endif
#if __has_include(<org/allbinary/media/graphics/geography/map/racetrack/RaceTrackFrictionProperties.h>)
#include <org/allbinary/media/graphics/geography/map/racetrack/RaceTrackFrictionProperties.h>
#endif
#if __has_include(<org/allbinary/media/graphics/geography/map/racetrack/RaceTrackGeographicMap.h>)
#include <org/allbinary/media/graphics/geography/map/racetrack/RaceTrackGeographicMap.h>
#endif
#if __has_include(<org/allbinary/media/graphics/geography/map/racetrack/RaceTrackInfo.h>)
#include <org/allbinary/media/graphics/geography/map/racetrack/RaceTrackInfo.h>
#endif
#if __has_include(<org/allbinary/time/GameTickTimeDelayHelperFactory.h>)
#include <org/allbinary/time/GameTickTimeDelayHelperFactory.h>
#endif
#if __has_include(<org/allbinary/util/BasicArrayList.h>)
#include <org/allbinary/util/BasicArrayList.h>
#endif
#if __has_include(<org/allbinary/util/BasicArrayListD.h>)
#include <org/allbinary/util/BasicArrayListD.h>
#endif
#if __has_include(<org/mapeditor/core/TiledAnimation.h>)
#include <org/mapeditor/core/TiledAnimation.h>
#endif
#if __has_include(<org/mapeditor/core/TiledFrame.h>)
#include <org/mapeditor/core/TiledFrame.h>
#endif
#if __has_include(<org/mapeditor/core/Tile.h>)
#include <org/mapeditor/core/Tile.h>
#endif
#if __has_include(<org/mapeditor/core/TileLayer.h>)
#include <org/mapeditor/core/TileLayer.h>
#endif
#if __has_include(<org/mapeditor/core/TileSet.h>)
#include <org/mapeditor/core/TileSet.h>
#endif
#if __has_include(<org/mapeditor/core/TiledMap.h>)
#include <org/mapeditor/core/TiledMap.h>
#endif
#if __has_include("org/allbinary/game/map/Object.h")
#include "org/allbinary/game/map/Object.h"
#endif

        #endif
    
