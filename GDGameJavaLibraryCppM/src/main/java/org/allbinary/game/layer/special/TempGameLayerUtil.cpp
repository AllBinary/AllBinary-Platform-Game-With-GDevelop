
        /*
                *  
                *  AllBinary Open License Version 1 
                *  Copyright (c) 2022 AllBinary 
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_SPECIAL_TEMPGAMELAYERUTIL_CPP
        #define ORG_ALLBINARY_GAME_LAYER_SPECIAL_TEMPGAMELAYERUTIL_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layer/special/TempGameLayerUtil.h"
        
#include <org/allbinary/game/ag/layer/hud/basic/PlayerGameNotificationHud.h>
#include <org/allbinary/game/input/PlayerInput.h>
#include <org/allbinary/logic/util/cache/KeylessBasicArrayListCache.h>
#include <org/allbinary/layer/LayerManagerLogging.h>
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

        
            #include "java/lang/Object.h"
        
#include <org/allbinary/game/layer/CollidableCompositeLayer.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        

TempGameLayerUtil::TempGameLayerUtil() : gameLayerArray(std::vector<CollidableCompositeLayer*>(5)) {
        }
        auto TempGameLayerUtil::instance_owner() -> TempGameLayerUtil* { static std::unique_ptr<TempGameLayerUtil> value(new TempGameLayerUtil()); return value.get(); }
TempGameLayerUtil* TempGameLayerUtil::instance = nullptr;

    auto TempGameLayerUtil::getInstance() -> TempGameLayerUtil* { return instance_owner(); }


    auto TempGameLayerUtil::clear() -> void{



        
                        for (
    int32_t index = 0;index < 5; index++)
        {
this->gameLayerArray[index]= JavaNull();
    
}

}


    auto TempGameLayerUtil::clear2() -> void{
this->clear();
    
}




        #endif //ORG_ALLBINARY_GAME_LAYER_SPECIAL_TEMPGAMELAYERUTIL_CPP
