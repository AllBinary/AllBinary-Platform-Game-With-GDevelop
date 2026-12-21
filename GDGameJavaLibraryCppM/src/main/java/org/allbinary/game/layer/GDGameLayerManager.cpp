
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_GDGAMELAYERMANAGER_CPP
        #define ORG_ALLBINARY_GAME_LAYER_GDGAMELAYERMANAGER_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layer/GDGameLayerManager.h"
        
#include <org/allbinary/game/layer/GDGameLayerManager.h>
#include <org/allbinary/game/input/event/DownGameKeyEventHandler.h>
#include <org/allbinary/game/input/event/DownKeyEventHandler.h>
#include <org/allbinary/game/input/event/UpGameKeyEventHandler.h>
#include <org/allbinary/game/input/event/UpKeyEventHandler.h>
#include <org/allbinary/android/input/motion/event/AnalogControllerConfigurationEventHandler.h>
#include <org/allbinary/game/combat/destroy/event/DestroyedEventHandler.h>
#include <org/allbinary/game/init/GDGameStaticInitializerFactory.h>
#include <org/allbinary/game/input/CompleteMotionGestureInputEventHandler.h>
#include <org/allbinary/game/input/event/DownGameKeyEventHandlerBase.h>
#include <org/allbinary/game/input/event/DownKeyEventHandlerBase.h>
#include <org/allbinary/game/input/event/PressGameKeyEventHandler.h>
#include <org/allbinary/game/input/event/UpGameKeyEventHandlerBase.h>
#include <org/allbinary/game/input/event/UpKeyEventHandlerBase.h>
#include <org/allbinary/game/layer/hud/event/GameNotificationEventHandler.h>
#include <org/allbinary/game/terrain/TerrainEventHandler.h>
#include <org/allbinary/input/motion/button/CurrentlyPressedTouchButtonSingletonDebug.h>
#include <org/allbinary/layer/AllBinaryLayerManager.h>
#include <org/allbinary/layer/event/LayerManagerEventHandler.h>
#include <org/allbinary/layer/LayerManagerLogging.h>
#include <org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h>
#include <org/allbinary/media/graphics/geography/map/event/GeographicMapCellPositionEventHandler.h>
#include <org/allbinary/media/graphics/geography/map/GeographicMapEventHandler.h>
#include <org/allbinary/view/event/ViewPositionEventHandler.h>
#include <string>
#include <type_traits>
#include <vector>
template<class T, class A> static bool cppDesktopNull(const std::vector<T,A>& value) { return value.empty(); }
template<class T> static bool cppDesktopNull(const T& value) {
    if constexpr (std::is_same_v<T, std::string>) return value.empty();
    else if constexpr (std::is_pointer_v<T>) return value == nullptr;
    else return false;
}


            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Exception.h"
        
#include <org/allbinary/game/GameInfo.h>

      
#include <org/allbinary/graphics/color/BasicColor.h>

      
#include <org/allbinary/layer/AllBinaryLayer.h>

      
#include <org/allbinary/string/CommonStrings.h>

      
#include <org/allbinary/media/graphics/geography/map/BasicGeographicMap.h>

      
#include <org/allbinary/media/graphics/geography/map/GeographicMapCellType.h>

      
#include <org/allbinary/media/graphics/geography/map/GeographicMapCompositeInterface.h>

      
#include <org/allbinary/media/graphics/geography/map/GeographicMapEventHandler.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/layer/AllBinaryGameLayerManager.h")
#include "org/allbinary/game/layer/AllBinaryGameLayerManager.h"
#elif __has_include("AllBinaryGameLayerManager.h")
#include "AllBinaryGameLayerManager.h"
#endif


GDGameLayerManager::GDGameLayerManager(BasicColor* backgroundBasicColor, BasicColor* foregroundBasicColor, GameInfo* gameInfo) : AllBinaryGameLayerManager(backgroundBasicColor, foregroundBasicColor, gameInfo), geographicMapInterfaceArray(BasicGeographicMap::NULL_BASIC_GEOGRAPHIC_MAP_ARRAY), geographicMapCellTypeArray_(GeographicMapCellType::NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


                //@Throws(Exception.constructor)
            
    auto GDGameLayerManager::remove(AllBinaryLayer* layerInterface) -> void{

                        if(layerInterface == 
                                    nullptr
                                )
                        
                                    {
                                    this->logUtil->putF("Remove: null", this, "remove");
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                
AllBinaryGameLayerManager::remove(layerInterface);
    
}


    auto GDGameLayerManager::getGeographicMapInterface() -> std::vector<BasicGeographicMap*>{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->geographicMapInterfaceArray;
}


    auto GDGameLayerManager::setGeographicMapInterface(std::vector<BasicGeographicMap*> geographicMapInterfaceArray) -> void{

    CommonStrings* commonStrings = CommonStrings::getInstance();;
    
this->logUtil->putF(commonStrings->START +this, this, commonStrings->PROCESS);
    
this->geographicMapInterfaceArray= geographicMapInterfaceArray;
    
this->geographicMapCellTypeArray_= std::vector<GeographicMapCellType*>(this->geographicMapInterfaceArray.size());
    

    GeographicMapEventHandler* geographicMapEventHandler = GeographicMapEventHandler::getInstance();;
    
geographicMapEventHandler->fireEvent();
    
geographicMapEventHandler->removeAllListeners();
    
}


    auto GDGameLayerManager::geographicMapCellTypeArray() -> std::vector<GeographicMapCellType*>{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->geographicMapCellTypeArray_;
}




        #endif //ORG_ALLBINARY_GAME_LAYER_GDGAMELAYERMANAGER_CPP
