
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
        



        #ifndef ORG_ALLBINARY_ANIMATION_IMAGE_GDGAMEOPENGLESIMAGEBASEDANIMATIONINTERFACEFACTORYINTERFACEFACTORY_CPP
        #define ORG_ALLBINARY_ANIMATION_IMAGE_GDGAMEOPENGLESIMAGEBASEDANIMATIONINTERFACEFACTORYINTERFACEFACTORY_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/animation/image/GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory.h"
        
#include <org/allbinary/animation/image/GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h>
#include <org/allbinary/animation/image/GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.h>
#include <org/allbinary/game/init/GDGameStaticInitializerFactory.h>
#include <org/allbinary/input/motion/button/TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.h>
#include <org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h>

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
        #if __has_include("org/allbinary/animation/image/GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.h")
#include "org/allbinary/animation/image/GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.h"
#elif __has_include("GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.h")
#include "GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.h"
#endif


GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory::GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory() : GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory("OpenGL Image Animations"){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


                //@Throws(Exception.constructor)
            
    auto GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory::init(int32_t level) -> void{
GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory::initImageCache(OpenGLImageCacheFactory::getInstance(), level);
    
}


    auto GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory::isFeature() -> bool{

    Features* features = Features::getInstance();;
    

                        if(features->isFeature(GraphicsFeatureFactory::getInstance()->IMAGE_GRAPHICS) && features->isFeature(GraphicsFeatureFactory::getInstance()->IMAGE_TO_ARRAY_GRAPHICS) && features->isDefault(OpenGLFeatureFactory::getInstance()->OPENGL))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                
                        else {
                            


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                        }
                            
}




        #endif //ORG_ALLBINARY_ANIMATION_IMAGE_GDGAMEOPENGLESIMAGEBASEDANIMATIONINTERFACEFACTORYINTERFACEFACTORY_CPP
