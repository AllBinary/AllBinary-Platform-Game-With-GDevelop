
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
        



        #ifndef ORG_ALLBINARY_ANIMATION_IMAGE_GDGAMEIMAGEBASEDANIMATIONINTERFACEFACTORYINTERFACEFACTORY_CPP
        #define ORG_ALLBINARY_ANIMATION_IMAGE_GDGAMEIMAGEBASEDANIMATIONINTERFACEFACTORYINTERFACEFACTORY_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/animation/image/GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.h"
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Exception.h"
        
            #include "java/lang/Integer.h"
        
#include <org/allbinary/graphics/opengles/OpenGLFeatureFactory.h>

      
#include <org/allbinary/animation/resource/BaseResourceAnimationInterfaceFactoryInterfaceFactory.h>

      
#include <org/allbinary/game/configuration/feature/Features.h>

      
#include <org/allbinary/game/configuration/feature/GraphicsFeatureFactory.h>

      
#include <org/allbinary/graphics/canvas/transition/progress/ProgressCanvas.h>

      
#include <org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory.h>

      
#include <org/allbinary/image/ImageCache.h>

      
#include <org/allbinary/image/ImageCacheFactory.h>

      
#include <org/allbinary/logic/StdUtil.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        

GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory::GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory(JavaBlank javaBlank) : BaseResourceAnimationInterfaceFactoryInterfaceFactory(javaBlank) {
            (void) javaBlank;
        }

        
GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory::GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory(std::string name) : GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(name));
        }
        
auto GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory::javaConstruct(std::string name) -> void
            {
        (JavaTemps(), JavaSuper<BaseResourceAnimationInterfaceFactoryInterfaceFactory>{this,javaOrdered( name), JavaTemps().keep(javaHere(JavaTemps().keep(StdUtil::getInstance()))->createHashtable()), JavaTemps().keep(javaHere(JavaTemps().keep(StdUtil::getInstance()))->createHashtable()), JavaTemps().keep(javaHere(JavaTemps().keep(StdUtil::getInstance()))->createHashtable())});


                            //For kotlin this is before the body of the constructor.
                    
}


                //@Throws(Exception.constructor)
            
    auto GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory::init(int32_t level) -> void{
(JavaTemps(), this->initImageCache(JavaTemps().keep(ImageCacheFactory::getInstance()), level));
    
}


                //@Throws(Exception.constructor)
            
    auto GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory::initImageCache(ImageCache* imageCache, int32_t level) -> void{

                        if((JavaTemps(), this->isInitialized()))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    int32_t portion = 120;;
    

    std::string loadingString = (JavaTemps(), JavaString::valueOf(JavaTemps().keep(JavaString::valueOf(this))) +JavaString::valueOf(" Loading: "));;
    

    int32_t index = 0;;
    

    JavaFin<ProgressCanvas*> progressCanvas = (JavaTemps(), javaFresh(ProgressCanvasFactory::getInstance()));;
    
(JavaTemps(), progressCanvas->addNormalPortion(portion, JavaTemps().keep(JavaString::valueOf(loadingString) +JavaString::valueOf(index++))));
    
(JavaTemps(), this->addRectangles());
    
(JavaTemps(), progressCanvas->addNormalPortion(portion, JavaTemps().keep(JavaString::valueOf(loadingString) +JavaString::valueOf(index++))));
    
(JavaTemps(), BaseResourceAnimationInterfaceFactoryInterfaceFactory::init(level));
    
}


    auto GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory::isLoadingLevel(int32_t level) -> bool{

                        if(level > 0 && level < Integer.MAX_VALUE -100)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                
                        else {
                            


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(BaseResourceAnimationInterfaceFactoryInterfaceFactory::isLoadingLevel(level));;

                        }
                            
}


    auto GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory::isFeature() -> bool{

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


                //@Throws(Exception.constructor)
            
    auto GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory::addRectangles() -> void{
}




        #endif //ORG_ALLBINARY_ANIMATION_IMAGE_GDGAMEIMAGEBASEDANIMATIONINTERFACEFACTORYINTERFACEFACTORY_CPP
