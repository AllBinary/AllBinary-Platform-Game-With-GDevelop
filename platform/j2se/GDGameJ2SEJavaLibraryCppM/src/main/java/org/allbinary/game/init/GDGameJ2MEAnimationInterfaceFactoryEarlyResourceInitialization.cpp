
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
        



        #ifndef ORG_ALLBINARY_GAME_INIT_GDGAMEJ2MEANIMATIONINTERFACEFACTORYEARLYRESOURCEINITIALIZATION_CPP
        #define ORG_ALLBINARY_GAME_INIT_GDGAMEJ2MEANIMATIONINTERFACEFACTORYEARLYRESOURCEINITIALIZATION_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/init/GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization.h"
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Exception.h"
        
#include <org/allbinary/animation/image/GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h>

      
#include <org/allbinary/animation/image/GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory.h>

      
#include <org/allbinary/animation/FeaturedAnimationInterfaceFactoryInterfaceFactory.h>

      
#include <org/allbinary/game/resource/ResourceInitialization.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        

GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization::GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization(JavaBlank javaBlank) : ResourceInitialization(javaBlank) {
            (void) javaBlank;
        }

        
GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization::GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization() : GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization::javaConstruct() -> void
            {
        (JavaTemps(), JavaSuper<ResourceInitialization>{this});
}


                //@Throws(Exception.constructor)
            
    auto GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization::init() -> void{

    JavaFin<FeaturedAnimationInterfaceFactoryInterfaceFactory*> featuredAnimationInterfaceFactoryInterfaceFactory = (JavaTemps(), javaFresh(FeaturedAnimationInterfaceFactoryInterfaceFactory::getInstance()));;
    
(JavaTemps(), featuredAnimationInterfaceFactoryInterfaceFactory->add(JavaTemps().keep(JavaNew<GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory>(javaRaw(GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::DEFAULT_EARLY_IMAGE_ANIMATIONS)).get())));
    
(JavaTemps(), featuredAnimationInterfaceFactoryInterfaceFactory->add(JavaTemps().keep(JavaNew<GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory>().get())));
    
}




        #endif //ORG_ALLBINARY_GAME_INIT_GDGAMEJ2MEANIMATIONINTERFACEFACTORYEARLYRESOURCEINITIALIZATION_CPP
