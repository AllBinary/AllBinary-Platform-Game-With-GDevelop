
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_FORM_GDSLIDERANIMATIONBEHAVIORFACTORY_CPP
        #define ORG_ALLBINARY_GAME_LAYER_FORM_GDSLIDERANIMATIONBEHAVIORFACTORY_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layer/form/GDSliderAnimationBehaviorFactory.h"
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
#include <org/allbinary/game/layer/GDAnimationBehaviorBase.h>

      
#include <org/allbinary/game/layer/GDAnimationBehaviorBaseFactory.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/layer/form/GDSliderAnimationBehavior.h")
#include "org/allbinary/game/layer/form/GDSliderAnimationBehavior.h"
#elif __has_include("GDSliderAnimationBehavior.h")
#include "GDSliderAnimationBehavior.h"
#endif


GDSliderAnimationBehaviorFactory::GDSliderAnimationBehaviorFactory() {
        }
        auto GDSliderAnimationBehaviorFactory::instance_owner() -> GDSliderAnimationBehaviorFactory* { static std::unique_ptr<GDSliderAnimationBehaviorFactory> value(new GDSliderAnimationBehaviorFactory()); return value.get(); }
GDSliderAnimationBehaviorFactory* GDSliderAnimationBehaviorFactory::instance = nullptr;

    auto GDSliderAnimationBehaviorFactory::getInstance() -> GDSliderAnimationBehaviorFactory* { return instance_owner(); }


    auto GDSliderAnimationBehaviorFactory::create() -> GDAnimationBehaviorBase*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return new GDSliderAnimationBehavior();
}




        #endif //ORG_ALLBINARY_GAME_LAYER_FORM_GDSLIDERANIMATIONBEHAVIORFACTORY_CPP
