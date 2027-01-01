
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
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDSPECIALANIMATION_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GDSPECIALANIMATION_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GDSpecialAnimation.h"
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/RuntimeException.h"
        
#include <org/allbinary/animation/AnimationBehavior.h>

      
#include <org/allbinary/animation/special/SpecialAnimation.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/canvas/GDSceneGlobals.h")
#include "org/allbinary/game/canvas/GDSceneGlobals.h"
#elif __has_include("GDSceneGlobals.h")
#include "GDSceneGlobals.h"
#endif


GDSpecialAnimation::GDSpecialAnimation(JavaBlank javaBlank) : SpecialAnimation(javaBlank) {
            (void) javaBlank;
        }

        
GDSpecialAnimation::GDSpecialAnimation() : GDSpecialAnimation(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDSpecialAnimation::javaConstruct() -> void
            {
        (JavaTemps(), JavaSuper<SpecialAnimation>{this, JavaTemps().keep(AnimationBehavior::getInstance())});


                            //For kotlin this is before the body of the constructor.
                    
}


    auto GDSpecialAnimation::getGlobals() -> GDSceneGlobals*{
throw (JavaTemps(), RuntimeException());
}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GDSPECIALANIMATION_CPP
