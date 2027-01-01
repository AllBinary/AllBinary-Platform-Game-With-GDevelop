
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_GDROTATIONBEHAVIORFACTORY_CPP
        #define ORG_ALLBINARY_GAME_LAYER_GDROTATIONBEHAVIORFACTORY_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layer/GDRotationBehaviorFactory.h"
        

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
#if __has_include("org/allbinary/game/layer/GDRotationBehavior.h")
#include "org/allbinary/game/layer/GDRotationBehavior.h"
#elif __has_include("GDRotationBehavior.h")
#include "GDRotationBehavior.h"
#endif
#if __has_include("org/allbinary/game/layer/GDAnimationBehaviorBase.h")
#include "org/allbinary/game/layer/GDAnimationBehaviorBase.h"
#elif __has_include("GDAnimationBehaviorBase.h")
#include "GDAnimationBehaviorBase.h"
#endif


GDRotationBehaviorFactory::GDRotationBehaviorFactory() : GDRotationBehaviorFactory(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDRotationBehaviorFactory::javaConstruct() -> void {
        (JavaTemps(), JavaSuper<GDAnimationBehaviorBaseFactory>{this});
        }
        
GDRotationBehaviorFactory::GDRotationBehaviorFactory(JavaBlank javaBlank) : GDAnimationBehaviorBaseFactory(javaBlank) {
            (void) javaBlank;
        }

        auto GDRotationBehaviorFactory::instance_owner() -> JavaVar<GDRotationBehaviorFactory*>& { static JavaOnce<JavaVar<GDRotationBehaviorFactory*>> value; return value.get([](JavaVar<GDRotationBehaviorFactory*>& made) { made = (JavaTemps(), javaFresh(JavaNew<GDRotationBehaviorFactory>().get())); }); }
/*final*/JavaFin<GDRotationBehaviorFactory*> GDRotationBehaviorFactory::instance = std::move(GDRotationBehaviorFactory::instance_owner());

    auto GDRotationBehaviorFactory::getInstance() -> GDAnimationBehaviorBaseFactory* { return JavaTemps().keep(instance != nullptr ? javaRaw(javaRaw(instance)) : javaRaw(JavaTemps().keep(instance_owner()))); }


    auto GDRotationBehaviorFactory::create() -> GDAnimationBehaviorBase*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaNew<GDRotationBehavior>().get());
}




        #endif //ORG_ALLBINARY_GAME_LAYER_GDROTATIONBEHAVIORFACTORY_CPP
