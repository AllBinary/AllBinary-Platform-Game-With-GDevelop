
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_RESETROTATIONANIMATIONBEHAVIOR_CPP
        #define ORG_ALLBINARY_GAME_LAYER_RESETROTATIONANIMATIONBEHAVIOR_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layer/ResetRotationAnimationBehavior.h"
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
#include <org/allbinary/animation/IndexedAnimation.h>

      
#include <org/allbinary/math/FrameUtil.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/layer/ResetAnimationBehavior.h")
#include "org/allbinary/game/layer/ResetAnimationBehavior.h"
#elif __has_include("ResetAnimationBehavior.h")
#include "ResetAnimationBehavior.h"
#endif


ResetRotationAnimationBehavior::ResetRotationAnimationBehavior() : ResetRotationAnimationBehavior(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto ResetRotationAnimationBehavior::javaConstruct() -> void {
        (JavaTemps(), JavaSuper<ResetAnimationBehavior>{this});
        (JavaTemps(), this->javaFields());
        }
        
ResetRotationAnimationBehavior::ResetRotationAnimationBehavior(JavaBlank javaBlank) : ResetAnimationBehavior(javaBlank) {
            (void) javaBlank;
        }

        auto ResetRotationAnimationBehavior::instance_owner() -> JavaVar<ResetRotationAnimationBehavior*>& { static JavaOnce<JavaVar<ResetRotationAnimationBehavior*>> value; return value.get([](JavaVar<ResetRotationAnimationBehavior*>& made) { made = (JavaTemps(), javaFresh(JavaNew<ResetRotationAnimationBehavior>().get())); }); }
/*final*/JavaFin<ResetRotationAnimationBehavior*> ResetRotationAnimationBehavior::instance = std::move(ResetRotationAnimationBehavior::instance_owner());

    auto ResetRotationAnimationBehavior::getInstance() -> ResetRotationAnimationBehavior* { return JavaTemps().keep(instance != nullptr ? javaRaw(javaRaw(instance)) : javaRaw(JavaTemps().keep(instance_owner()))); }


    auto ResetRotationAnimationBehavior::resetAnimation(JavaArray<IndexedAnimation*> indexedAnimationInterfaceArray, int32_t animationIndex) -> void{
(JavaTemps(), javaHere(JavaTemps().keep(indexedAnimationInterfaceArray[animationIndex]))->setFrame(JavaTemps().keep(javaHere(this->frameUtil)->getFrameForAngle(javaNumberCast<int16_t>(0), 1))));
    
}


    auto ResetRotationAnimationBehavior::javaFields() -> void{
(JavaTemps(), this->frameUtil= javaFresh(FrameUtil::getInstance()));
    
}




        #endif //ORG_ALLBINARY_GAME_LAYER_RESETROTATIONANIMATIONBEHAVIOR_CPP
