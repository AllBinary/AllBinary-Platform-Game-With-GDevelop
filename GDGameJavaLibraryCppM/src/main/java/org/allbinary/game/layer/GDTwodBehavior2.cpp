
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_GDTWODBEHAVIOR2_CPP
        #define ORG_ALLBINARY_GAME_LAYER_GDTWODBEHAVIOR2_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layer/GDTwodBehavior2.h"
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/layer/GDTwodBehavior.h")
#include "org/allbinary/game/layer/GDTwodBehavior.h"
#elif __has_include("GDTwodBehavior.h")
#include "GDTwodBehavior.h"
#endif
#if __has_include("org/allbinary/game/layer/GDAnimationBehaviorBase.h")
#include "org/allbinary/game/layer/GDAnimationBehaviorBase.h"
#elif __has_include("GDAnimationBehaviorBase.h")
#include "GDAnimationBehaviorBase.h"
#endif


GDTwodBehavior2::GDTwodBehavior2(JavaBlank javaBlank) : GDTwodBehavior(javaBlank) {
            (void) javaBlank;
        }

        
GDTwodBehavior2::GDTwodBehavior2(GDAnimationBehaviorBase* animationBehavior) : GDTwodBehavior2(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(animationBehavior));
        }
        
auto GDTwodBehavior2::javaConstruct(GDAnimationBehaviorBase* animationBehavior) -> void
            {
        (JavaTemps(), JavaSuper<GDTwodBehavior>{this, animationBehavior});


                            //For kotlin this is before the body of the constructor.
                    
}




        #endif //ORG_ALLBINARY_GAME_LAYER_GDTWODBEHAVIOR2_CPP
