
        /*
                * 
                *  AllBinary Open License Version 1
                *  Copyright (c) 2011 AllBinary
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
        



        #ifndef ORG_ALLBINARY_GAME_INIT_GDGAMESTATICINITIALIZERFACTORY_CPP
        #define ORG_ALLBINARY_GAME_INIT_GDGAMESTATICINITIALIZERFACTORY_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/init/GDGameStaticInitializerFactory.h"
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
#include <org/allbinary/game/resource/ResourceInitialization.h>

      
#include <org/allbinary/game/resource/GDGameJ2MEEarlyResourceInitialization.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/init/BasicBuildGameInitializerFactory.h")
#include "org/allbinary/game/init/BasicBuildGameInitializerFactory.h"
#elif __has_include("BasicBuildGameInitializerFactory.h")
#include "BasicBuildGameInitializerFactory.h"
#endif
#if __has_include("org/allbinary/game/init/J2MEGDGameStaticInitializer.h")
#include "org/allbinary/game/init/J2MEGDGameStaticInitializer.h"
#elif __has_include("J2MEGDGameStaticInitializer.h")
#include "J2MEGDGameStaticInitializer.h"
#endif
#if __has_include("org/allbinary/game/init/GDGameResourceInitialization.h")
#include "org/allbinary/game/init/GDGameResourceInitialization.h"
#elif __has_include("GDGameResourceInitialization.h")
#include "GDGameResourceInitialization.h"
#endif
#if __has_include("org/allbinary/game/init/GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization.h")
#include "org/allbinary/game/init/GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization.h"
#elif __has_include("GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization.h")
#include "GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization.h"
#endif
#if __has_include("org/allbinary/game/init/GDGameJ2MEAnimationInterfaceFactoryResourceInitialization.h")
#include "org/allbinary/game/init/GDGameJ2MEAnimationInterfaceFactoryResourceInitialization.h"
#elif __has_include("GDGameJ2MEAnimationInterfaceFactoryResourceInitialization.h")
#include "GDGameJ2MEAnimationInterfaceFactoryResourceInitialization.h"
#endif
#if __has_include("org/allbinary/game/init/GameInitializationInterface.h")
#include "org/allbinary/game/init/GameInitializationInterface.h"
#elif __has_include("GameInitializationInterface.h")
#include "GameInitializationInterface.h"
#endif


GDGameStaticInitializerFactory::GDGameStaticInitializerFactory() : GDGameStaticInitializerFactory(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDGameStaticInitializerFactory::javaConstruct() -> void {
        (JavaTemps(), JavaSuper<BasicBuildGameInitializerFactory>{this});
        }
        
GDGameStaticInitializerFactory::GDGameStaticInitializerFactory(JavaBlank javaBlank) : BasicBuildGameInitializerFactory(javaBlank) {
            (void) javaBlank;
        }

        decltype(GDGameStaticInitializerFactory::STATIC) GDGameStaticInitializerFactory::STATIC = (JavaTemps(), JavaNew<J2MEGDGameStaticInitializer>(JavaTemps().keep((JavaArray<ResourceInitialization*>
                                                {
                                                    JavaTemps().keep(JavaNew<GDGameJ2MEEarlyResourceInitialization>().get()),JavaTemps().keep(JavaNew<GDGameResourceInitialization>().get()),JavaTemps().keep(JavaNew<GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization>().get()),JavaTemps().keep(JavaNew<GDGameJ2MEAnimationInterfaceFactoryResourceInitialization>().get())
                                                })), 15).get());

    auto GDGameStaticInitializerFactory::getInstance() -> GameInitializationInterface*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return GDGameStaticInitializerFactory::STATIC;
}




        #endif //ORG_ALLBINARY_GAME_INIT_GDGAMESTATICINITIALIZERFACTORY_CPP
