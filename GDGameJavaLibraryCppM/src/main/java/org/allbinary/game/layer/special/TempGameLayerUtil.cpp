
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
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
#include <org/allbinary/game/layer/CollidableCompositeLayer.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        

TempGameLayerUtil::TempGameLayerUtil() : TempGameLayerUtil(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto TempGameLayerUtil::javaConstruct() -> void {
        (JavaTemps(), this->javaFields());
        }
        
TempGameLayerUtil::TempGameLayerUtil(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        auto TempGameLayerUtil::instance_owner() -> JavaVar<TempGameLayerUtil*>& { static JavaOnce<JavaVar<TempGameLayerUtil*>> value; return value.get([](JavaVar<TempGameLayerUtil*>& made) { made = (JavaTemps(), javaFresh(JavaNew<TempGameLayerUtil>().get())); }); }
/*final*/JavaFin<TempGameLayerUtil*> TempGameLayerUtil::instance = std::move(TempGameLayerUtil::instance_owner());

    auto TempGameLayerUtil::getInstance() -> TempGameLayerUtil* { return JavaTemps().keep(instance != nullptr ? javaRaw(javaRaw(instance)) : javaRaw(JavaTemps().keep(instance_owner()))); }


    auto TempGameLayerUtil::clear() -> void{



        
                        for (
    int32_t index = 0;index < 5; index++)
        {
(JavaTemps(), this->gameLayerArray[index]= javaFresh(JavaNull()));
    
}

}


    auto TempGameLayerUtil::clear2() -> void{
(JavaTemps(), this->clear());
    
}


    auto TempGameLayerUtil::javaFields() -> void{
(JavaTemps(), this->gameLayerArray= javaFresh(JavaArray<CollidableCompositeLayer*>(5)));
    
}




        #endif //ORG_ALLBINARY_GAME_LAYER_SPECIAL_TEMPGAMELAYERUTIL_CPP
