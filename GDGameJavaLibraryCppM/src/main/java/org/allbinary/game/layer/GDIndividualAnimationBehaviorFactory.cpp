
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_GDINDIVIDUALANIMATIONBEHAVIORFACTORY_CPP
        #define ORG_ALLBINARY_GAME_LAYER_GDINDIVIDUALANIMATIONBEHAVIORFACTORY_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layer/GDIndividualAnimationBehaviorFactory.h"
        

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
#if __has_include("org/allbinary/game/layer/GDIndividualAnimationBehavior.h")
#include "org/allbinary/game/layer/GDIndividualAnimationBehavior.h"
#elif __has_include("GDIndividualAnimationBehavior.h")
#include "GDIndividualAnimationBehavior.h"
#endif
#if __has_include("org/allbinary/game/layer/GDAnimationBehaviorBase.h")
#include "org/allbinary/game/layer/GDAnimationBehaviorBase.h"
#elif __has_include("GDAnimationBehaviorBase.h")
#include "GDAnimationBehaviorBase.h"
#endif


GDIndividualAnimationBehaviorFactory::GDIndividualAnimationBehaviorFactory() : GDIndividualAnimationBehaviorFactory(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDIndividualAnimationBehaviorFactory::javaConstruct() -> void {
        (JavaTemps(), JavaSuper<GDAnimationBehaviorBaseFactory>{this});
        }
        
GDIndividualAnimationBehaviorFactory::GDIndividualAnimationBehaviorFactory(JavaBlank javaBlank) : GDAnimationBehaviorBaseFactory(javaBlank) {
            (void) javaBlank;
        }

        auto GDIndividualAnimationBehaviorFactory::instance_owner() -> JavaVar<GDIndividualAnimationBehaviorFactory*>& { static JavaOnce<JavaVar<GDIndividualAnimationBehaviorFactory*>> value; return value.get([](JavaVar<GDIndividualAnimationBehaviorFactory*>& made) { made = (JavaTemps(), javaFresh(JavaNew<GDIndividualAnimationBehaviorFactory>().get())); }); }
/*final*/JavaFin<GDIndividualAnimationBehaviorFactory*> GDIndividualAnimationBehaviorFactory::instance = std::move(GDIndividualAnimationBehaviorFactory::instance_owner());

    auto GDIndividualAnimationBehaviorFactory::getInstance() -> GDAnimationBehaviorBaseFactory* { return JavaTemps().keep(instance != nullptr ? javaRaw(javaRaw(instance)) : javaRaw(JavaTemps().keep(instance_owner()))); }


    auto GDIndividualAnimationBehaviorFactory::create() -> GDAnimationBehaviorBase*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaNew<GDIndividualAnimationBehavior>().get());
}




        #endif //ORG_ALLBINARY_GAME_LAYER_GDINDIVIDUALANIMATIONBEHAVIORFACTORY_CPP
