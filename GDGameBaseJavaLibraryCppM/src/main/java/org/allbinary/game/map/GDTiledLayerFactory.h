
        /*
                *  
                *  AllBinary Open License Version 1 
                *  Copyright (c) 2025 AllBinary 
                *   
                *  By agreeing to this license you and any business entity you represent are 
                *  legally bound to the AllBinary Open License Version 1 legal agreement. 
                *   
                *  You may obtain the AllBinary Open License Version 1 legal agreement from 
                *  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
                *   
                *  Created By: Travis Berthelot    
        */
        
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_MAP_GDTILEDLAYERFACTORY_H
        #define ORG_ALLBINARY_GAME_MAP_GDTILEDLAYERFACTORY_H

        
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
class AllBinaryTiledLayer;
class PlacementAllBinaryJ2METiledLayer;
class BasicColor;
class SmallIntegerSingletonFactory;
#include <org/allbinary/media/graphics/geography/map/racetrack/AllBinaryTiledLayerFactoryInterface.h>
class RaceTrackData;
class RaceTrackInfo;
class TileLayer;
class TiledMap;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        
                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDTiledLayerFactory
            : public virtual Object
            , public virtual AllBinaryTiledLayerFactoryInterface {

    private: TileLayer* tileLayer = {};

    private: TiledMap* map = {};

    private: Image* tileSetImage = {};

    private: BasicColor* debugColor = {};

    private: AllBinaryTiledLayer* useAsMiniAllBinaryTiledLayerLateInit = {};

public: GDTiledLayerFactory(TileLayer* tileLayer, std::vector<int32_t> cellTypeIdToGeographicMapCellType, TiledMap* map, Image* tileSetImage, BasicColor* debugColor);

                //@Throws(Exception.constructor)
            
    public: AllBinaryTiledLayer* getInstance(RaceTrackInfo* raceTrackInfo, RaceTrackData* raceTrackData);

                //@Throws(Exception.constructor)
            
    public: AllBinaryTiledLayer* getMiniInstance(RaceTrackData* raceTrackData);

};

            


        #endif //ORG_ALLBINARY_GAME_MAP_GDTILEDLAYERFACTORY_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_MAP_GDTILEDLAYERFACTORY_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_MAP_GDTILEDLAYERFACTORY_H_COMPLETE
        #if __has_include(<javax/microedition/lcdui/Image.h>)
#include <javax/microedition/lcdui/Image.h>
#endif
#if __has_include(<javax/microedition/lcdui/game/TiledLayer.h>)
#include <javax/microedition/lcdui/game/TiledLayer.h>
#endif
#if __has_include(<org/allbinary/game/layer/AllBinaryTiledLayer.h>)
#include <org/allbinary/game/layer/AllBinaryTiledLayer.h>
#endif
#if __has_include(<org/allbinary/game/layer/PlacementAllBinaryJ2METiledLayer.h>)
#include <org/allbinary/game/layer/PlacementAllBinaryJ2METiledLayer.h>
#endif
#if __has_include(<org/allbinary/graphics/color/BasicColor.h>)
#include <org/allbinary/graphics/color/BasicColor.h>
#endif
#if __has_include(<org/allbinary/logic/math/SmallIntegerSingletonFactory.h>)
#include <org/allbinary/logic/math/SmallIntegerSingletonFactory.h>
#endif
#if __has_include(<org/allbinary/media/graphics/geography/map/racetrack/AllBinaryTiledLayerFactoryInterface.h>)
#include <org/allbinary/media/graphics/geography/map/racetrack/AllBinaryTiledLayerFactoryInterface.h>
#endif
#if __has_include(<org/allbinary/media/graphics/geography/map/racetrack/RaceTrackData.h>)
#include <org/allbinary/media/graphics/geography/map/racetrack/RaceTrackData.h>
#endif
#if __has_include(<org/allbinary/media/graphics/geography/map/racetrack/RaceTrackInfo.h>)
#include <org/allbinary/media/graphics/geography/map/racetrack/RaceTrackInfo.h>
#endif
#if __has_include(<org/mapeditor/core/TileLayer.h>)
#include <org/mapeditor/core/TileLayer.h>
#endif
#if __has_include(<org/mapeditor/core/TiledMap.h>)
#include <org/mapeditor/core/TiledMap.h>
#endif

        #endif
    
