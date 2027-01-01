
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
        



        #ifndef ORG_ALLBINARY_ANIMATION_IMAGE_GDGAMEEARLYRESOURCESIMAGEBASEDANIMATIONINTERFACEFACTORYINTERFACEFACTORY_H
        #define ORG_ALLBINARY_ANIMATION_IMAGE_GDGAMEEARLYRESOURCESIMAGEBASEDANIMATIONINTERFACEFACTORYINTERFACEFACTORY_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Exception.h"
        
class ResourceLoadingLevelFactory;
class OpenGLFeatureFactory;
#include <org/allbinary/animation/resource/BaseResourceAnimationInterfaceFactoryInterfaceFactory.h>
class Features;
class GraphicsFeatureFactory;
class ImageCache;
class ImageCacheFactory;
class StdUtil;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        
                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory: public BaseResourceAnimationInterfaceFactoryInterfaceFactory {

    public: static inline const /*final*/std::string DEFAULT_EARLY_IMAGE_ANIMATIONS = "Early Image Animations";

    public: using JavaTwoStep = void;
    public: explicit GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(JavaBlank javaBlank);
        
public: GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(std::string name);
public: void javaConstruct(std::string name);

                //@Throws(Exception.constructor)
            
    public: virtual void init(int32_t level);

                //@Throws(Exception.constructor)
            
    /*protected*/ public: virtual void initImageCache(ImageCache* imageCache, int32_t level);

    public: virtual bool isFeature();

    public: virtual bool isLoadingLevel(int32_t level);

                //@Throws(Exception.constructor)
            
    private: void addRectangles();


};

            


        #endif //ORG_ALLBINARY_ANIMATION_IMAGE_GDGAMEEARLYRESOURCESIMAGEBASEDANIMATIONINTERFACEFACTORYINTERFACEFACTORY_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_ANIMATION_IMAGE_GDGAMEEARLYRESOURCESIMAGEBASEDANIMATIONINTERFACEFACTORYINTERFACEFACTORY_H_COMPLETE)
        #define ORG_ALLBINARY_ANIMATION_IMAGE_GDGAMEEARLYRESOURCESIMAGEBASEDANIMATIONINTERFACEFACTORYINTERFACEFACTORY_H_COMPLETE
        #if __has_include(<org/allbinary/game/resource/ResourceLoadingLevelFactory.h>)
#include <org/allbinary/game/resource/ResourceLoadingLevelFactory.h>
#endif
#if __has_include(<org/allbinary/graphics/opengles/OpenGLFeatureFactory.h>)
#include <org/allbinary/graphics/opengles/OpenGLFeatureFactory.h>
#endif
#if __has_include(<org/allbinary/animation/resource/BaseResourceAnimationInterfaceFactoryInterfaceFactory.h>)
#include <org/allbinary/animation/resource/BaseResourceAnimationInterfaceFactoryInterfaceFactory.h>
#endif
#if __has_include(<org/allbinary/game/configuration/feature/Features.h>)
#include <org/allbinary/game/configuration/feature/Features.h>
#endif
#if __has_include(<org/allbinary/game/configuration/feature/GraphicsFeatureFactory.h>)
#include <org/allbinary/game/configuration/feature/GraphicsFeatureFactory.h>
#endif
#if __has_include(<org/allbinary/image/ImageCache.h>)
#include <org/allbinary/image/ImageCache.h>
#endif
#if __has_include(<org/allbinary/image/ImageCacheFactory.h>)
#include <org/allbinary/image/ImageCacheFactory.h>
#endif
#if __has_include(<org/allbinary/logic/StdUtil.h>)
#include <org/allbinary/logic/StdUtil.h>
#endif

        #endif
    
