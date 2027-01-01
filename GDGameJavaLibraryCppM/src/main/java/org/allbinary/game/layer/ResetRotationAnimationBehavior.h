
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_RESETROTATIONANIMATIONBEHAVIOR_H
        #define ORG_ALLBINARY_GAME_LAYER_RESETROTATIONANIMATIONBEHAVIOR_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
class IndexedAnimation;
class FrameUtil;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #include "org/allbinary/game/layer/ResetAnimationBehavior.h"

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class ResetRotationAnimationBehavior: public ResetAnimationBehavior {

    private: static JavaVar<ResetRotationAnimationBehavior*>& instance_owner();
    private: static /*final*/JavaFin<ResetRotationAnimationBehavior*> instance;

    public: static ResetRotationAnimationBehavior* getInstance();


            
    public: ResetRotationAnimationBehavior();
    public: void javaConstruct();
        
    public: using JavaTwoStep = void;
    public: explicit ResetRotationAnimationBehavior(JavaBlank javaBlank);
        
    private: /*final*/JavaFin<FrameUtil*> frameUtil = {};

    public: virtual void resetAnimation(JavaArray<IndexedAnimation*> indexedAnimationInterfaceArray, int32_t animationIndex);
    public: //array parameters by reference: temporaries

    private: void javaFields();


};

            


        #endif //ORG_ALLBINARY_GAME_LAYER_RESETROTATIONANIMATIONBEHAVIOR_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_LAYER_RESETROTATIONANIMATIONBEHAVIOR_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_LAYER_RESETROTATIONANIMATIONBEHAVIOR_H_COMPLETE
        #if __has_include(<org/allbinary/animation/IndexedAnimation.h>)
#include <org/allbinary/animation/IndexedAnimation.h>
#endif
#if __has_include(<org/allbinary/math/FrameUtil.h>)
#include <org/allbinary/math/FrameUtil.h>
#endif
#if __has_include("org/allbinary/game/layer/ResetAnimationBehavior.h")
#include "org/allbinary/game/layer/ResetAnimationBehavior.h"
#endif

        #endif
    
