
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
        



        #ifndef ORG_ALLBINARY_GAME_INIT_GDGAMEJ2MEANIMATIONINTERFACEFACTORYRESOURCEINITIALIZATION_CPP
        #define ORG_ALLBINARY_GAME_INIT_GDGAMEJ2MEANIMATIONINTERFACEFACTORYRESOURCEINITIALIZATION_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/init/GDGameJ2MEAnimationInterfaceFactoryResourceInitialization.h"
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Exception.h"
        
#include <org/allbinary/animation/image/GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.h>

      
#include <org/allbinary/animation/image/GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory.h>

      
#include <org/allbinary/animation/FeaturedAnimationInterfaceFactoryInterfaceFactory.h>

      
#include <org/allbinary/game/resource/ResourceInitialization.h>

      
#include <org/allbinary/input/motion/button/TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.h>

      
#include <org/allbinary/input/motion/button/TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        

GDGameJ2MEAnimationInterfaceFactoryResourceInitialization::GDGameJ2MEAnimationInterfaceFactoryResourceInitialization(JavaBlank javaBlank) : ResourceInitialization(javaBlank) {
            (void) javaBlank;
        }

        
GDGameJ2MEAnimationInterfaceFactoryResourceInitialization::GDGameJ2MEAnimationInterfaceFactoryResourceInitialization() : GDGameJ2MEAnimationInterfaceFactoryResourceInitialization(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDGameJ2MEAnimationInterfaceFactoryResourceInitialization::javaConstruct() -> void
            {
        (JavaTemps(), JavaSuper<ResourceInitialization>{this});
}


                //@Throws(Exception.constructor)
            
    auto GDGameJ2MEAnimationInterfaceFactoryResourceInitialization::init() -> void{

    JavaFin<FeaturedAnimationInterfaceFactoryInterfaceFactory*> featuredAnimationInterfaceFactoryInterfaceFactory = (JavaTemps(), javaFresh(FeaturedAnimationInterfaceFactoryInterfaceFactory::getInstance()));;
    
(JavaTemps(), featuredAnimationInterfaceFactoryInterfaceFactory->add(JavaTemps().keep(JavaNew<GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory>(javaRaw(GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory::DEFAULT_IMAGE_ANIMATIONS)).get())));
    
(JavaTemps(), featuredAnimationInterfaceFactoryInterfaceFactory->add(JavaTemps().keep(JavaNew<GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory>().get())));
    
}




        #endif //ORG_ALLBINARY_GAME_INIT_GDGAMEJ2MEANIMATIONINTERFACEFACTORYRESOURCEINITIALIZATION_CPP
