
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
        
#include <org/allbinary/game/layer/GDGameLayer.h>
#include <org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.h>
#include <org/allbinary/game/ag/ai/sequence/SequenceAI.h>
#include <org/allbinary/game/layer/CollidableCompositeLayer.h>
#include <org/allbinary/animation/image/GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory.h>
#include <org/allbinary/animation/image/GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory.h>
#include <org/allbinary/canvas/GameStatisticsFactory.h>
#include <org/allbinary/game/ag/ai/DiveAndDirectionalTrackingAI.h>
#include <org/allbinary/input/motion/button/TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory.h>
#include <org/allbinary/util/ImmutableBasicArrayList.h>
#include <org/allbinary/animation/image/GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h>
#include <org/allbinary/animation/image/GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h>
#include <org/allbinary/animation/image/GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h>
#include <org/allbinary/animation/image/GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h>
#include <org/allbinary/animation/image/GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h>
#include <org/allbinary/animation/image/GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.h>
#include <org/allbinary/animation/image/GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.h>
#include <org/allbinary/game/init/GDGameStaticInitializerFactory.h>
#include <org/allbinary/game/input/event/DownGameKeyEventHandlerBase.h>
#include <org/allbinary/game/input/event/DownKeyEventHandlerBase.h>
#include <org/allbinary/game/input/event/UpGameKeyEventHandlerBase.h>
#include <org/allbinary/game/input/event/UpKeyEventHandlerBase.h>
#include <org/allbinary/game/input/GameKey.h>
#include <org/allbinary/game/input/J2MEGameInputMapping.h>
#include <org/allbinary/game/input/J2MEGameKey.h>
#include <org/allbinary/game/input/PCGameInputMapping.h>
#include <org/allbinary/game/input/PCGameKey.h>
#include <org/allbinary/game/score/RecordStoreHighScores.h>
#include <org/allbinary/input/motion/button/TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.h>
#include <org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h>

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
        

GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory::GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory(std::string name) : BaseResourceAnimationInterfaceFactoryInterfaceFactory(name, StdUtil::getInstance()->createHashtable(), StdUtil::getInstance()->createHashtable(), StdUtil::getInstance()->createHashtable()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


                //@Throws(Exception.constructor)
            
    auto GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory::init(int32_t level) -> void{
this->initImageCache(ImageCacheFactory::getInstance(), level);
    
}


                //@Throws(Exception.constructor)
            
    auto GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory::initImageCache(ImageCache* imageCache, int32_t level) -> void{

                        if(this->isInitialized())
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    int32_t portion = 120;;
    

    std::string loadingString = JavaString::valueOf(JavaString::valueOf(this)) +JavaString::valueOf(" Loading: ");;
    

    int32_t index = 0;;
    

    ProgressCanvas* progressCanvas = ProgressCanvasFactory::getInstance();;
    
progressCanvas->addNormalPortion(portion, JavaString::valueOf(loadingString) +JavaString::valueOf(index++));
    
this->addRectangles();
    
progressCanvas->addNormalPortion(portion, JavaString::valueOf(loadingString) +JavaString::valueOf(index++));
    
BaseResourceAnimationInterfaceFactoryInterfaceFactory::init(level);
    
}


    auto GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory::isLoadingLevel(int32_t level) -> bool{

                        if(level > 0 && level < Integer.MAX_VALUE -100)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                
                        else {
                            


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return BaseResourceAnimationInterfaceFactoryInterfaceFactory::isLoadingLevel(level);;

                        }
                            
}


    auto GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory::isFeature() -> bool{

    Features* features = Features::getInstance();;
    

                        if(features->isFeature(GraphicsFeatureFactory::getInstance()->IMAGE_GRAPHICS) && features->isFeature(GraphicsFeatureFactory::getInstance()->IMAGE_TO_ARRAY_GRAPHICS) && !features->isDefault(OpenGLFeatureFactory::getInstance()->OPENGL))
                        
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
