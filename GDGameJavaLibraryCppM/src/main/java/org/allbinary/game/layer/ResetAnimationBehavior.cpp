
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_RESETANIMATIONBEHAVIOR_CPP
        #define ORG_ALLBINARY_GAME_LAYER_RESETANIMATIONBEHAVIOR_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layer/ResetAnimationBehavior.h"
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
#include <org/allbinary/animation/IndexedAnimation.h>

      
#include <org/allbinary/logic/communication/log/LogUtil.h>

      
#include <org/allbinary/logic/string/StringMaker.h>

      
#include <org/allbinary/math/FrameUtil.h>

      
#include <org/allbinary/string/CommonStrings.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        

ResetAnimationBehavior::ResetAnimationBehavior() : ResetAnimationBehavior(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto ResetAnimationBehavior::javaConstruct() -> void {
        }
        
ResetAnimationBehavior::ResetAnimationBehavior(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        auto ResetAnimationBehavior::instance_owner() -> JavaVar<ResetAnimationBehavior*>& { static JavaOnce<JavaVar<ResetAnimationBehavior*>> value; return value.get([](JavaVar<ResetAnimationBehavior*>& made) { made = (JavaTemps(), javaFresh(JavaNew<ResetAnimationBehavior>().get())); }); }
/*final*/JavaFin<ResetAnimationBehavior*> ResetAnimationBehavior::instance = std::move(ResetAnimationBehavior::instance_owner());

    auto ResetAnimationBehavior::getInstance() -> ResetAnimationBehavior* { return JavaTemps().keep(instance != nullptr ? javaRaw(javaRaw(instance)) : javaRaw(JavaTemps().keep(instance_owner()))); }


    auto ResetAnimationBehavior::resetAnimation(JavaArray<IndexedAnimation*> indexedAnimationInterfaceArray, int32_t animationIndex) -> void{
(JavaTemps(), javaHere(JavaTemps().keep(indexedAnimationInterfaceArray[animationIndex]))->setFrame(int32_t(0)));
    
}




        #endif //ORG_ALLBINARY_GAME_LAYER_RESETANIMATIONBEHAVIOR_CPP
