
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_SCALABLEBASEPROCESSOR_CPP
        #define ORG_ALLBINARY_GAME_LAYER_SCALABLEBASEPROCESSOR_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layer/ScalableBaseProcessor.h"
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
#include <org/allbinary/animation/IndexedAnimation.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/layer/GDGameLayer.h")
#include "org/allbinary/game/layer/GDGameLayer.h"
#elif __has_include("GDGameLayer.h")
#include "GDGameLayer.h"
#endif


ScalableBaseProcessor::ScalableBaseProcessor() {
        }
        auto ScalableBaseProcessor::instance_owner() -> ScalableBaseProcessor* { static std::unique_ptr<ScalableBaseProcessor> value(new ScalableBaseProcessor()); return value.get(); }
ScalableBaseProcessor* ScalableBaseProcessor::instance = nullptr;

    auto ScalableBaseProcessor::getInstance() -> ScalableBaseProcessor* { return instance_owner(); }


    auto ScalableBaseProcessor::process(GDGameLayer* gameLayer, IndexedAnimation* initIndexedAnimationInterface) -> void{
}




        #endif //ORG_ALLBINARY_GAME_LAYER_SCALABLEBASEPROCESSOR_CPP
