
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
        



        #ifndef ORG_ALLBINARY_ANIMATION_IMAGE_GDGAMEEARLYRESOURCESOPENGLESIMAGEBASEDANIMATIONINTERFACEFACTORYINTERFACEFACTORY_H
        #define ORG_ALLBINARY_ANIMATION_IMAGE_GDGAMEEARLYRESOURCESOPENGLESIMAGEBASEDANIMATIONINTERFACEFACTORYINTERFACEFACTORY_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Exception.h"
        
class OpenGLFeatureFactory;
class OpenGLImageCacheFactory;
class Features;
class GraphicsFeatureFactory;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #include "org/allbinary/animation/image/GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h"

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory: public GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory {

    public: using JavaTwoStep = void;
    public: explicit GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory(JavaBlank javaBlank);
        
public: GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory();
public: void javaConstruct();

                //@Throws(Exception.constructor)
            
    public: virtual void init(int32_t level);

    public: virtual bool isFeature();


};

            


        #endif //ORG_ALLBINARY_ANIMATION_IMAGE_GDGAMEEARLYRESOURCESOPENGLESIMAGEBASEDANIMATIONINTERFACEFACTORYINTERFACEFACTORY_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_ANIMATION_IMAGE_GDGAMEEARLYRESOURCESOPENGLESIMAGEBASEDANIMATIONINTERFACEFACTORYINTERFACEFACTORY_H_COMPLETE)
        #define ORG_ALLBINARY_ANIMATION_IMAGE_GDGAMEEARLYRESOURCESOPENGLESIMAGEBASEDANIMATIONINTERFACEFACTORYINTERFACEFACTORY_H_COMPLETE
        #if __has_include(<org/allbinary/graphics/opengles/OpenGLFeatureFactory.h>)
#include <org/allbinary/graphics/opengles/OpenGLFeatureFactory.h>
#endif
#if __has_include(<org/allbinary/image/opengles/OpenGLImageCacheFactory.h>)
#include <org/allbinary/image/opengles/OpenGLImageCacheFactory.h>
#endif
#if __has_include(<org/allbinary/game/configuration/feature/Features.h>)
#include <org/allbinary/game/configuration/feature/Features.h>
#endif
#if __has_include(<org/allbinary/game/configuration/feature/GraphicsFeatureFactory.h>)
#include <org/allbinary/game/configuration/feature/GraphicsFeatureFactory.h>
#endif
#if __has_include("org/allbinary/animation/image/GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h")
#include "org/allbinary/animation/image/GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h"
#endif

        #endif
    
