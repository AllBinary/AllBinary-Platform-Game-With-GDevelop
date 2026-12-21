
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_GDSOFTJOYSTICKANIMATIONBEHAVIORBASEFACTORY_CPP
        #define ORG_ALLBINARY_GAME_LAYER_GDSOFTJOYSTICKANIMATIONBEHAVIORBASEFACTORY_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layer/GDSoftJoystickAnimationBehaviorBaseFactory.h"
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/layer/GDAnimationBehaviorBaseFactory.h")
#include "org/allbinary/game/layer/GDAnimationBehaviorBaseFactory.h"
#elif __has_include("GDAnimationBehaviorBaseFactory.h")
#include "GDAnimationBehaviorBaseFactory.h"
#endif
#if __has_include("org/allbinary/game/layer/GDSoftJoystickAnimationBehavior.h")
#include "org/allbinary/game/layer/GDSoftJoystickAnimationBehavior.h"
#elif __has_include("GDSoftJoystickAnimationBehavior.h")
#include "GDSoftJoystickAnimationBehavior.h"
#endif
#if __has_include("org/allbinary/game/layer/GDAnimationBehaviorBase.h")
#include "org/allbinary/game/layer/GDAnimationBehaviorBase.h"
#elif __has_include("GDAnimationBehaviorBase.h")
#include "GDAnimationBehaviorBase.h"
#endif


GDSoftJoystickAnimationBehaviorBaseFactory::GDSoftJoystickAnimationBehaviorBaseFactory() {
        }
        auto GDSoftJoystickAnimationBehaviorBaseFactory::instance_owner() -> GDSoftJoystickAnimationBehaviorBaseFactory* { static std::unique_ptr<GDSoftJoystickAnimationBehaviorBaseFactory> value(new GDSoftJoystickAnimationBehaviorBaseFactory()); return value.get(); }
GDSoftJoystickAnimationBehaviorBaseFactory* GDSoftJoystickAnimationBehaviorBaseFactory::instance = nullptr;

    auto GDSoftJoystickAnimationBehaviorBaseFactory::getInstance() -> GDAnimationBehaviorBaseFactory* { return instance_owner(); }


    auto GDSoftJoystickAnimationBehaviorBaseFactory::create() -> GDAnimationBehaviorBase*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return new GDSoftJoystickAnimationBehavior();
}




        #endif //ORG_ALLBINARY_GAME_LAYER_GDSOFTJOYSTICKANIMATIONBEHAVIORBASEFACTORY_CPP
