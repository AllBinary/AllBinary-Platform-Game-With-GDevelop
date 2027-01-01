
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
        



        #ifndef ORG_ALLBINARY_GAME_MAP_GDTILEDLAYERFACTORY_CPP
        #define ORG_ALLBINARY_GAME_MAP_GDTILEDLAYERFACTORY_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/map/GDTiledLayerFactory.h"
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
#include <javax/microedition/lcdui/Image.h>

      
#include <javax/microedition/lcdui/game/TiledLayer.h>

      
#include <org/allbinary/game/layer/AllBinaryTiledLayer.h>

      
#include <org/allbinary/game/layer/PlacementAllBinaryJ2METiledLayer.h>

      
#include <org/allbinary/graphics/color/BasicColor.h>

      
#include <org/allbinary/logic/math/SmallIntegerSingletonFactory.h>

      
#include <org/allbinary/media/graphics/geography/map/racetrack/AllBinaryTiledLayerFactoryInterface.h>

      
#include <org/allbinary/media/graphics/geography/map/racetrack/RaceTrackData.h>

      
#include <org/allbinary/media/graphics/geography/map/racetrack/RaceTrackInfo.h>

      
#include <org/mapeditor/core/TileLayer.h>

      
#include <org/mapeditor/core/TiledMap.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        

GDTiledLayerFactory::GDTiledLayerFactory(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
GDTiledLayerFactory::GDTiledLayerFactory(TileLayer* tileLayer, JavaArray<int32_t> cellTypeIdToGeographicMapCellType, TiledMap* map, Image* tileSetImage, BasicColor* debugColor) : GDTiledLayerFactory(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(tileLayer, cellTypeIdToGeographicMapCellType, map, tileSetImage, debugColor));
        }
        
auto GDTiledLayerFactory::javaConstruct(TileLayer* tileLayer, JavaArray<int32_t> cellTypeIdToGeographicMapCellType, TiledMap* map, Image* tileSetImage, BasicColor* debugColor) -> void
            {
this->tileLayer= tileLayer;
    
this->map= map;
    
this->tileSetImage= tileSetImage;
    
this->debugColor= debugColor;
    
}


                //@Throws(Exception.constructor)
            
    auto GDTiledLayerFactory::getInstance(RaceTrackInfo* raceTrackInfo, RaceTrackData* raceTrackData) -> AllBinaryTiledLayer*{
(JavaTemps(), this->useAsMiniAllBinaryTiledLayerLateInit= javaFresh(JavaNew<PlacementAllBinaryJ2METiledLayer>{JavaTemps().keep(javaHere(JavaTemps().keep(SmallIntegerSingletonFactory::getInstance()))->getAt( -1)), JavaTemps().keep(JavaNew<TiledLayer>(JavaTemps().keep(javaHere(this->map)->getWidth()), JavaTemps().keep(javaHere(this->map)->getHeight()),javaOrdered( javaRaw(this->tileSetImage)), JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep((javaHere(this->map)->getTileWidth())))), JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep((javaHere(this->map)->getTileHeight()))))).get()), JavaTemps().keep(javaHere(this->tileLayer)->getMapArray()), JavaTemps().keep(javaHere(this->debugColor)->intValue())}.get()));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->useAsMiniAllBinaryTiledLayerLateInit;
}


                //@Throws(Exception.constructor)
            
    auto GDTiledLayerFactory::getMiniInstance(RaceTrackData* raceTrackData) -> AllBinaryTiledLayer*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->useAsMiniAllBinaryTiledLayerLateInit;
}




        #endif //ORG_ALLBINARY_GAME_MAP_GDTILEDLAYERFACTORY_CPP
