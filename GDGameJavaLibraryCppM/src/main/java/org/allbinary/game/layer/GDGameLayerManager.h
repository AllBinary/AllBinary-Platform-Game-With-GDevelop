
        /*
                * 
                *  AllBinary Open License Version 1
                *  Copyright (c) 2011 AllBinary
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_GDGAMELAYERMANAGER_H
        #define ORG_ALLBINARY_GAME_LAYER_GDGAMELAYERMANAGER_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Exception.h"
        
class GameInfo;
class BasicColor;
class AllBinaryLayer;
class CommonStrings;
class BasicGeographicMap;
class GeographicMapCellType;
#include <org/allbinary/media/graphics/geography/map/GeographicMapCompositeInterface.h>
class GeographicMapEventHandler;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #include "org/allbinary/game/layer/AllBinaryGameLayerManager.h"

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDGameLayerManager: public AllBinaryGameLayerManager, public virtual GeographicMapCompositeInterface {

    public: static inline int32_t MAX_LEVEL = 7;

    private: std::vector<BasicGeographicMap*> geographicMapInterfaceArray;

    private: std::vector<GeographicMapCellType*> geographicMapCellTypeArray_;

    public: int32_t layout = 0;

public: GDGameLayerManager(BasicColor* backgroundBasicColor, BasicColor* foregroundBasicColor, GameInfo* gameInfo);

                //@Throws(Exception.constructor)
            
    public: void remove(AllBinaryLayer* layerInterface);

    public: std::vector<BasicGeographicMap*> getGeographicMapInterface();

    public: void setGeographicMapInterface(std::vector<BasicGeographicMap*> geographicMapInterfaceArray);

    public: std::vector<GeographicMapCellType*> geographicMapCellTypeArray();


};

            


        #endif //ORG_ALLBINARY_GAME_LAYER_GDGAMELAYERMANAGER_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_LAYER_GDGAMELAYERMANAGER_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_LAYER_GDGAMELAYERMANAGER_H_COMPLETE
        #if __has_include(<org/allbinary/game/GameInfo.h>)
#include <org/allbinary/game/GameInfo.h>
#endif
#if __has_include(<org/allbinary/graphics/color/BasicColor.h>)
#include <org/allbinary/graphics/color/BasicColor.h>
#endif
#if __has_include(<org/allbinary/layer/AllBinaryLayer.h>)
#include <org/allbinary/layer/AllBinaryLayer.h>
#endif
#if __has_include(<org/allbinary/string/CommonStrings.h>)
#include <org/allbinary/string/CommonStrings.h>
#endif
#if __has_include(<org/allbinary/media/graphics/geography/map/BasicGeographicMap.h>)
#include <org/allbinary/media/graphics/geography/map/BasicGeographicMap.h>
#endif
#if __has_include(<org/allbinary/media/graphics/geography/map/GeographicMapCellType.h>)
#include <org/allbinary/media/graphics/geography/map/GeographicMapCellType.h>
#endif
#if __has_include(<org/allbinary/media/graphics/geography/map/GeographicMapCompositeInterface.h>)
#include <org/allbinary/media/graphics/geography/map/GeographicMapCompositeInterface.h>
#endif
#if __has_include(<org/allbinary/media/graphics/geography/map/GeographicMapEventHandler.h>)
#include <org/allbinary/media/graphics/geography/map/GeographicMapEventHandler.h>
#endif
#if __has_include("org/allbinary/game/layer/AllBinaryGameLayerManager.h")
#include "org/allbinary/game/layer/AllBinaryGameLayerManager.h"
#endif

        #endif
    
