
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_FORM_GDTEXTINPUTANIMATIONBEHAVIORFACTORY_CPP
        #define ORG_ALLBINARY_GAME_LAYER_FORM_GDTEXTINPUTANIMATIONBEHAVIORFACTORY_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layer/form/GDTextInputAnimationBehaviorFactory.h"
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
#include <org/allbinary/game/layer/GDAnimationBehaviorBase.h>

      
#include <org/allbinary/game/layer/GDAnimationBehaviorBaseFactory.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/layer/form/GDTextInputAnimationBehavior.h")
#include "org/allbinary/game/layer/form/GDTextInputAnimationBehavior.h"
#elif __has_include("GDTextInputAnimationBehavior.h")
#include "GDTextInputAnimationBehavior.h"
#endif


GDTextInputAnimationBehaviorFactory::GDTextInputAnimationBehaviorFactory() {
        }
        auto GDTextInputAnimationBehaviorFactory::instance_owner() -> GDTextInputAnimationBehaviorFactory* { static std::unique_ptr<GDTextInputAnimationBehaviorFactory> value(new GDTextInputAnimationBehaviorFactory()); return value.get(); }
GDTextInputAnimationBehaviorFactory* GDTextInputAnimationBehaviorFactory::instance = nullptr;

    auto GDTextInputAnimationBehaviorFactory::getInstance() -> GDTextInputAnimationBehaviorFactory* { return instance_owner(); }


    auto GDTextInputAnimationBehaviorFactory::create() -> GDAnimationBehaviorBase*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return new GDTextInputAnimationBehavior();
}




        #endif //ORG_ALLBINARY_GAME_LAYER_FORM_GDTEXTINPUTANIMATIONBEHAVIORFACTORY_CPP
