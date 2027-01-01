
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_GDANIMATIONBEHAVIORBASEFACTORY_CPP
        #define ORG_ALLBINARY_GAME_LAYER_GDANIMATIONBEHAVIORBASEFACTORY_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layer/GDAnimationBehaviorBaseFactory.h"
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/layer/GDAnimationBehaviorBase.h")
#include "org/allbinary/game/layer/GDAnimationBehaviorBase.h"
#elif __has_include("GDAnimationBehaviorBase.h")
#include "GDAnimationBehaviorBase.h"
#endif


GDAnimationBehaviorBaseFactory::GDAnimationBehaviorBaseFactory() : GDAnimationBehaviorBaseFactory(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDAnimationBehaviorBaseFactory::javaConstruct() -> void {
        }
        
GDAnimationBehaviorBaseFactory::GDAnimationBehaviorBaseFactory(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        auto GDAnimationBehaviorBaseFactory::instance_owner() -> JavaVar<GDAnimationBehaviorBaseFactory*>& { static JavaOnce<JavaVar<GDAnimationBehaviorBaseFactory*>> value; return value.get([](JavaVar<GDAnimationBehaviorBaseFactory*>& made) { made = (JavaTemps(), javaFresh(JavaNew<GDAnimationBehaviorBaseFactory>().get())); }); }
/*final*/JavaFin<GDAnimationBehaviorBaseFactory*> GDAnimationBehaviorBaseFactory::instance = std::move(GDAnimationBehaviorBaseFactory::instance_owner());

    auto GDAnimationBehaviorBaseFactory::getInstance() -> GDAnimationBehaviorBaseFactory* { return JavaTemps().keep(instance != nullptr ? javaRaw(javaRaw(instance)) : javaRaw(JavaTemps().keep(instance_owner()))); }


    auto GDAnimationBehaviorBaseFactory::create() -> GDAnimationBehaviorBase*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(GDAnimationBehaviorBase::getInstance());;
}




        #endif //ORG_ALLBINARY_GAME_LAYER_GDANIMATIONBEHAVIORBASEFACTORY_CPP
