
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
        



        #ifndef ORG_ALLBINARY_GAME_INIT_J2MEGDGAMESTATICINITIALIZER_CPP
        #define ORG_ALLBINARY_GAME_INIT_J2MEGDGAMESTATICINITIALIZER_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/init/J2MEGDGameStaticInitializer.h"
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Exception.h"
        
#include <org/allbinary/animation/image/GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.h>

      
#include <org/allbinary/animation/FeaturedAnimationInterfaceFactoryInterfaceFactory.h>

      
#include <org/allbinary/game/resource/ResourceInitialization.h>

      
#include <org/allbinary/game/init/GDGameStaticInitializer.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        

J2MEGDGameStaticInitializer::J2MEGDGameStaticInitializer(JavaBlank javaBlank) : GDGameStaticInitializer(javaBlank) {
            (void) javaBlank;
        }

        
J2MEGDGameStaticInitializer::J2MEGDGameStaticInitializer(JavaArray<ResourceInitialization*> resourceInitializationArray, int32_t portion) : J2MEGDGameStaticInitializer(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(resourceInitializationArray, portion));
        }
        
auto J2MEGDGameStaticInitializer::javaConstruct(JavaArray<ResourceInitialization*> resourceInitializationArray, int32_t portion) -> void
            {
        (JavaTemps(), JavaSuper<GDGameStaticInitializer>{this, resourceInitializationArray, portion});


                            //For kotlin this is before the body of the constructor.
                    
}


                //@Throws(Exception.constructor)
            
    auto J2MEGDGameStaticInitializer::initFeatureResources() -> void{
(JavaTemps(), javaHere(JavaTemps().keep(FeaturedAnimationInterfaceFactoryInterfaceFactory::getInstance()))->add(JavaTemps().keep(JavaNew<GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory>(javaRaw(GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory::DEFAULT_IMAGE_ANIMATIONS)).get())));
    
}




        #endif //ORG_ALLBINARY_GAME_INIT_J2MEGDGAMESTATICINITIALIZER_CPP
