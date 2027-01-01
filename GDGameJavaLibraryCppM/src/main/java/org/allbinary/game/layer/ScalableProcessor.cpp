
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_SCALABLEPROCESSOR_CPP
        #define ORG_ALLBINARY_GAME_LAYER_SCALABLEPROCESSOR_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layer/ScalableProcessor.h"
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
#include <org/allbinary/animation/IndexedAnimation.h>

      
#include <org/allbinary/game/layout/GDObject.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/layer/ScalableBaseProcessor.h")
#include "org/allbinary/game/layer/ScalableBaseProcessor.h"
#elif __has_include("ScalableBaseProcessor.h")
#include "ScalableBaseProcessor.h"
#endif
#if __has_include("org/allbinary/game/layer/GDGameLayer.h")
#include "org/allbinary/game/layer/GDGameLayer.h"
#elif __has_include("GDGameLayer.h")
#include "GDGameLayer.h"
#endif


ScalableProcessor::ScalableProcessor() : ScalableProcessor(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto ScalableProcessor::javaConstruct() -> void {
        (JavaTemps(), JavaSuper<ScalableBaseProcessor>{this});
        }
        
ScalableProcessor::ScalableProcessor(JavaBlank javaBlank) : ScalableBaseProcessor(javaBlank) {
            (void) javaBlank;
        }

        auto ScalableProcessor::instance_owner() -> JavaVar<ScalableProcessor*>& { static JavaOnce<JavaVar<ScalableProcessor*>> value; return value.get([](JavaVar<ScalableProcessor*>& made) { made = (JavaTemps(), javaFresh(JavaNew<ScalableProcessor>().get())); }); }
/*final*/JavaFin<ScalableProcessor*> ScalableProcessor::instance = std::move(ScalableProcessor::instance_owner());

    auto ScalableProcessor::getInstance() -> ScalableProcessor* { return JavaTemps().keep(instance != nullptr ? javaRaw(javaRaw(instance)) : javaRaw(JavaTemps().keep(instance_owner()))); }


    auto ScalableProcessor::process(GDGameLayer* gameLayer, IndexedAnimation* initIndexedAnimationInterface) -> void{

    JavaFin<GDObject*> gdObject = (JavaTemps(), javaFresh(javaHere(gameLayer)->gdObject));;
    
(JavaTemps(), javaHere(initIndexedAnimationInterface)->setScale(JavaTemps().keep(gdObject->scaleX), JavaTemps().keep(gdObject->scaleY)));
    
}




        #endif //ORG_ALLBINARY_GAME_LAYER_SCALABLEPROCESSOR_CPP
