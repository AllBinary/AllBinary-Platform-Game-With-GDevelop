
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
        



        #ifndef ORG_ALLBINARY_ANIMATION_IMAGE_GDGAMEEARLYRESOURCESIMAGEBASEDANIMATIONINTERFACEFACTORYINTERFACEFACTORY_CPP
        #define ORG_ALLBINARY_ANIMATION_IMAGE_GDGAMEEARLYRESOURCESIMAGEBASEDANIMATIONINTERFACEFACTORYINTERFACEFACTORY_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/animation/image/GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h"
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Exception.h"
        
#include <org/allbinary/game/resource/ResourceLoadingLevelFactory.h>

      
#include <org/allbinary/graphics/opengles/OpenGLFeatureFactory.h>

      
#include <org/allbinary/animation/resource/BaseResourceAnimationInterfaceFactoryInterfaceFactory.h>

      
#include <org/allbinary/game/configuration/feature/Features.h>

      
#include <org/allbinary/game/configuration/feature/GraphicsFeatureFactory.h>

      
#include <org/allbinary/image/ImageCache.h>

      
#include <org/allbinary/image/ImageCacheFactory.h>

      
#include <org/allbinary/logic/StdUtil.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        

GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(JavaBlank javaBlank) : BaseResourceAnimationInterfaceFactoryInterfaceFactory(javaBlank) {
            (void) javaBlank;
        }

        
GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(std::string name) : GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(name));
        }
        
auto GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::javaConstruct(std::string name) -> void
            {
        (JavaTemps(), JavaSuper<BaseResourceAnimationInterfaceFactoryInterfaceFactory>{this,javaOrdered( name), JavaTemps().keep(javaHere(JavaTemps().keep(StdUtil::getInstance()))->createHashtable()), JavaTemps().keep(javaHere(JavaTemps().keep(StdUtil::getInstance()))->createHashtable()), JavaTemps().keep(javaHere(JavaTemps().keep(StdUtil::getInstance()))->createHashtable())});


                            //For kotlin this is before the body of the constructor.
                    
}


                //@Throws(Exception.constructor)
            
    auto GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::init(int32_t level) -> void{
(JavaTemps(), this->initImageCache(JavaTemps().keep(ImageCacheFactory::getInstance()), level));
    
}


                //@Throws(Exception.constructor)
            
    auto GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::initImageCache(ImageCache* imageCache, int32_t level) -> void{

                        if((JavaTemps(), this->isInitialized()))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                
(JavaTemps(), BaseResourceAnimationInterfaceFactoryInterfaceFactory::init(level));
    
}


    auto GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::isFeature() -> bool{

    JavaFin<Features*> features = (JavaTemps(), javaFresh(Features::getInstance()));;
    

                        if((JavaTemps(), features->isFeature(JavaTemps().keep(javaHere(JavaTemps().keep(GraphicsFeatureFactory::getInstance()))->IMAGE_GRAPHICS)) && features->isFeature(JavaTemps().keep(javaHere(JavaTemps().keep(GraphicsFeatureFactory::getInstance()))->IMAGE_TO_ARRAY_GRAPHICS)) && !features->isDefault(JavaTemps().keep(javaHere(JavaTemps().keep(OpenGLFeatureFactory::getInstance()))->OPENGL))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                
                        else {
                            


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                        }
                            
}


    auto GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::isLoadingLevel(int32_t level) -> bool{

                        if((JavaTemps(), level == javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(ResourceLoadingLevelFactory::getInstance()))->LOAD_EARLY))->getLevel()))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                
                        else {
                            


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(BaseResourceAnimationInterfaceFactoryInterfaceFactory::isLoadingLevel(level));;

                        }
                            
}


                //@Throws(Exception.constructor)
            
    auto GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::addRectangles() -> void{
}




        #endif //ORG_ALLBINARY_ANIMATION_IMAGE_GDGAMEEARLYRESOURCESIMAGEBASEDANIMATIONINTERFACEFACTORYINTERFACEFACTORY_CPP
