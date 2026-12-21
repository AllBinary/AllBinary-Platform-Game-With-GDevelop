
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
        
#include <org/allbinary/animation/image/ImageBaseRotationAnimation.h>
#include <org/allbinary/animation/text/CustomTextAnimation.h>
#include <org/allbinary/graphics/form/PaintableForm.h>
#include <org/allbinary/animation/text/CustomTextBoxIndexedAnimation.h>
#include <org/allbinary/graphics/displayable/MyCanvas.h>
#include <org/allbinary/game/init/GDGameStaticInitializerFactory.h>
#include <org/allbinary/layer/AllBinaryLayer.h>
#include <org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h>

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
        

GDTiledLayerFactory::GDTiledLayerFactory(TileLayer* tileLayer, std::vector<int32_t> cellTypeIdToGeographicMapCellType, TiledMap* map, Image* tileSetImage, BasicColor* debugColor){
this->tileLayer= tileLayer;
    
this->map= map;
    
this->tileSetImage= tileSetImage;
    
this->debugColor= debugColor;
    
}


                //@Throws(Exception.constructor)
            
    auto GDTiledLayerFactory::getInstance(RaceTrackInfo* raceTrackInfo, RaceTrackData* raceTrackData) -> AllBinaryTiledLayer*{
this->useAsMiniAllBinaryTiledLayerLateInit= new PlacementAllBinaryJ2METiledLayer(SmallIntegerSingletonFactory::getInstance()->getAt( -1), new TiledLayer(this->map->getWidth(), this->map->getHeight(), this->tileSetImage, static_cast<int32_t>((this->map->getTileWidth())), static_cast<int32_t>((this->map->getTileHeight()))), this->tileLayer->getMapArray(), this->debugColor->intValue());
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->useAsMiniAllBinaryTiledLayerLateInit;
}


                //@Throws(Exception.constructor)
            
    auto GDTiledLayerFactory::getMiniInstance(RaceTrackData* raceTrackData) -> AllBinaryTiledLayer*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->useAsMiniAllBinaryTiledLayerLateInit;
}




        #endif //ORG_ALLBINARY_GAME_MAP_GDTILEDLAYERFACTORY_CPP
