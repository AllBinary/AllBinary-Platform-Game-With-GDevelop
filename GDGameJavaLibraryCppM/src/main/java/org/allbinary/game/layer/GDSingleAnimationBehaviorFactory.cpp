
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_GDSINGLEANIMATIONBEHAVIORFACTORY_CPP
        #define ORG_ALLBINARY_GAME_LAYER_GDSINGLEANIMATIONBEHAVIORFACTORY_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layer/GDSingleAnimationBehaviorFactory.h"
        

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
#if __has_include("org/allbinary/game/layer/GDSingleAnimationBehavior.h")
#include "org/allbinary/game/layer/GDSingleAnimationBehavior.h"
#elif __has_include("GDSingleAnimationBehavior.h")
#include "GDSingleAnimationBehavior.h"
#endif
#if __has_include("org/allbinary/game/layer/GDAnimationBehaviorBase.h")
#include "org/allbinary/game/layer/GDAnimationBehaviorBase.h"
#elif __has_include("GDAnimationBehaviorBase.h")
#include "GDAnimationBehaviorBase.h"
#endif


GDSingleAnimationBehaviorFactory::GDSingleAnimationBehaviorFactory() : GDSingleAnimationBehaviorFactory(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDSingleAnimationBehaviorFactory::javaConstruct() -> void {
        (JavaTemps(), JavaSuper<GDAnimationBehaviorBaseFactory>{this});
        }
        
GDSingleAnimationBehaviorFactory::GDSingleAnimationBehaviorFactory(JavaBlank javaBlank) : GDAnimationBehaviorBaseFactory(javaBlank) {
            (void) javaBlank;
        }

        auto GDSingleAnimationBehaviorFactory::instance_owner() -> JavaVar<GDSingleAnimationBehaviorFactory*>& { static JavaOnce<JavaVar<GDSingleAnimationBehaviorFactory*>> value; return value.get([](JavaVar<GDSingleAnimationBehaviorFactory*>& made) { made = (JavaTemps(), javaFresh(JavaNew<GDSingleAnimationBehaviorFactory>().get())); }); }
/*final*/JavaFin<GDSingleAnimationBehaviorFactory*> GDSingleAnimationBehaviorFactory::instance = std::move(GDSingleAnimationBehaviorFactory::instance_owner());

    auto GDSingleAnimationBehaviorFactory::getInstance() -> GDAnimationBehaviorBaseFactory* { return JavaTemps().keep(instance != nullptr ? javaRaw(javaRaw(instance)) : javaRaw(JavaTemps().keep(instance_owner()))); }


    auto GDSingleAnimationBehaviorFactory::create() -> GDAnimationBehaviorBase*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaNew<GDSingleAnimationBehavior>().get());
}




        #endif //ORG_ALLBINARY_GAME_LAYER_GDSINGLEANIMATIONBEHAVIORFACTORY_CPP
