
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
        



        #ifndef ORG_ALLBINARY_ANIMATION_IMAGE_GDGAMEEARLYRESOURCESOPENGLESIMAGEBASEDANIMATIONINTERFACEFACTORYINTERFACEFACTORY_CPP
        #define ORG_ALLBINARY_ANIMATION_IMAGE_GDGAMEEARLYRESOURCESOPENGLESIMAGEBASEDANIMATIONINTERFACEFACTORYINTERFACEFACTORY_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/animation/image/GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory.h"
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Exception.h"
        
#include <org/allbinary/graphics/opengles/OpenGLFeatureFactory.h>

      
#include <org/allbinary/image/opengles/OpenGLImageCacheFactory.h>

      
#include <org/allbinary/game/configuration/feature/Features.h>

      
#include <org/allbinary/game/configuration/feature/GraphicsFeatureFactory.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/animation/image/GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h")
#include "org/allbinary/animation/image/GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h"
#elif __has_include("GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h")
#include "GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h"
#endif


GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory::GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory(JavaBlank javaBlank) : GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(javaBlank) {
            (void) javaBlank;
        }

        
GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory::GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory() : GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory::javaConstruct() -> void
            {
        (JavaTemps(), JavaSuper<GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory>{this, "Early OpenGL Image Animations"});


                            //For kotlin this is before the body of the constructor.
                    
}


                //@Throws(Exception.constructor)
            
    auto GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory::init(int32_t level) -> void{
(JavaTemps(), GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::initImageCache(JavaTemps().keep(OpenGLImageCacheFactory::getInstance()), level));
    
}


    auto GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory::isFeature() -> bool{

    JavaFin<Features*> features = (JavaTemps(), javaFresh(Features::getInstance()));;
    

                        if((JavaTemps(), features->isFeature(JavaTemps().keep(javaHere(JavaTemps().keep(GraphicsFeatureFactory::getInstance()))->IMAGE_GRAPHICS)) && features->isFeature(JavaTemps().keep(javaHere(JavaTemps().keep(GraphicsFeatureFactory::getInstance()))->IMAGE_TO_ARRAY_GRAPHICS)) && features->isDefault(JavaTemps().keep(javaHere(JavaTemps().keep(OpenGLFeatureFactory::getInstance()))->OPENGL))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                
                        else {
                            


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                        }
                            
}




        #endif //ORG_ALLBINARY_ANIMATION_IMAGE_GDGAMEEARLYRESOURCESOPENGLESIMAGEBASEDANIMATIONINTERFACEFACTORYINTERFACEFACTORY_CPP
