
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
        



        #ifndef ORG_ALLBINARY_GAME_INIT_GDGAMESTATICINITIALIZERFACTORY_H
        #define ORG_ALLBINARY_GAME_INIT_GDGAMESTATICINITIALIZERFACTORY_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
class ResourceInitialization;
class GDGameJ2MEEarlyResourceInitialization;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #include "org/allbinary/game/init/BasicBuildGameInitializerFactory.h"
#if !__has_include("org/allbinary/game/init/J2MEGDGameStaticInitializer.h") && __has_include("J2MEGDGameStaticInitializer.h")
#include "J2MEGDGameStaticInitializer.h"
#else
class J2MEGDGameStaticInitializer;
#endif
#if !__has_include("org/allbinary/game/init/GDGameResourceInitialization.h") && __has_include("GDGameResourceInitialization.h")
#include "GDGameResourceInitialization.h"
#else
class GDGameResourceInitialization;
#endif
#if !__has_include("org/allbinary/game/init/GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization.h") && __has_include("GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization.h")
#include "GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization.h"
#else
class GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization;
#endif
#if !__has_include("org/allbinary/game/init/GDGameJ2MEAnimationInterfaceFactoryResourceInitialization.h") && __has_include("GDGameJ2MEAnimationInterfaceFactoryResourceInitialization.h")
#include "GDGameJ2MEAnimationInterfaceFactoryResourceInitialization.h"
#else
class GDGameJ2MEAnimationInterfaceFactoryResourceInitialization;
#endif
#if !__has_include("org/allbinary/game/init/GameInitializationInterface.h") && __has_include("GameInitializationInterface.h")
#include "GameInitializationInterface.h"
#else
class GameInitializationInterface;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDGameStaticInitializerFactory: public BasicBuildGameInitializerFactory {

    private: static JavaVar<GameInitializationInterface*> STATIC;


            
    public: GDGameStaticInitializerFactory();
    public: void javaConstruct();
        
    public: using JavaTwoStep = void;
    public: explicit GDGameStaticInitializerFactory(JavaBlank javaBlank);
        
    public: virtual GameInitializationInterface* getInstance();


};

            


        #endif //ORG_ALLBINARY_GAME_INIT_GDGAMESTATICINITIALIZERFACTORY_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_INIT_GDGAMESTATICINITIALIZERFACTORY_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_INIT_GDGAMESTATICINITIALIZERFACTORY_H_COMPLETE
        #if __has_include(<org/allbinary/game/resource/ResourceInitialization.h>)
#include <org/allbinary/game/resource/ResourceInitialization.h>
#endif
#if __has_include(<org/allbinary/game/resource/GDGameJ2MEEarlyResourceInitialization.h>)
#include <org/allbinary/game/resource/GDGameJ2MEEarlyResourceInitialization.h>
#endif
#if __has_include("org/allbinary/game/init/BasicBuildGameInitializerFactory.h")
#include "org/allbinary/game/init/BasicBuildGameInitializerFactory.h"
#endif
#if __has_include("org/allbinary/game/init/J2MEGDGameStaticInitializer.h")
#include "org/allbinary/game/init/J2MEGDGameStaticInitializer.h"
#endif
#if __has_include("org/allbinary/game/init/GDGameResourceInitialization.h")
#include "org/allbinary/game/init/GDGameResourceInitialization.h"
#endif
#if __has_include("org/allbinary/game/init/GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization.h")
#include "org/allbinary/game/init/GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization.h"
#endif
#if __has_include("org/allbinary/game/init/GDGameJ2MEAnimationInterfaceFactoryResourceInitialization.h")
#include "org/allbinary/game/init/GDGameJ2MEAnimationInterfaceFactoryResourceInitialization.h"
#endif
#if __has_include("org/allbinary/game/init/GameInitializationInterface.h")
#include "org/allbinary/game/init/GameInitializationInterface.h"
#endif

        #endif
    
