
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_GDGAMELAYERFACTORY_CPP
        #define ORG_ALLBINARY_GAME_LAYER_GDGAMELAYERFACTORY_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layer/GDGameLayerFactory.h"
        
#include <org/allbinary/game/layer/GDGameLayer.h>
#include <org/allbinary/graphics/form/CommandCurrentSelectionForm.h>
#include <org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.h>
#include <org/allbinary/graphics/form/ScrollSelectionForm.h>
#include <org/allbinary/animation/image/ImageBaseRotationAnimation.h>
#include <org/allbinary/animation/text/CustomTextAnimation.h>
#include <org/allbinary/game/ag/ai/sequence/SequenceAI.h>
#include <org/allbinary/game/layer/CollidableCompositeLayer.h>
#include <org/allbinary/graphics/form/PaintableForm.h>
#include <org/allbinary/animation/text/CustomTextBoxIndexedAnimation.h>
#include <org/allbinary/canvas/GameStatisticsFactory.h>
#include <org/allbinary/game/ag/ai/DiveAndDirectionalTrackingAI.h>
#include <org/allbinary/graphics/displayable/MyCanvas.h>
#include <org/allbinary/util/ImmutableBasicArrayList.h>
#include <org/allbinary/animation/image/BottomToTopImageAnimationFactory.h>
#include <org/allbinary/animation/image/ImageAnimationFactory.h>
#include <org/allbinary/animation/image/ImageRotationAnimationFactory.h>
#include <org/allbinary/animation/image/LeftToRightImageAnimationFactory.h>
#include <org/allbinary/animation/image/RightToLeftImageAnimationFactory.h>
#include <org/allbinary/animation/image/sprite/AllBinarySpriteRotationAnimationFactory.h>
#include <org/allbinary/animation/image/sprite/ColorCompositeSpriteIndexedAnimationFactory.h>
#include <org/allbinary/animation/image/sprite/OneRowSpriteIndexedAnimationFactory.h>
#include <org/allbinary/animation/image/sprite/SpriteIndexedAnimationFactory.h>
#include <org/allbinary/animation/image/TopToBottomImageAnimationFactory.h>
#include <org/allbinary/game/init/GDGameStaticInitializerFactory.h>
#include <org/allbinary/game/input/event/DownGameKeyEventHandlerBase.h>
#include <org/allbinary/game/input/event/DownKeyEventHandlerBase.h>
#include <org/allbinary/game/input/event/UpGameKeyEventHandlerBase.h>
#include <org/allbinary/game/input/event/UpKeyEventHandlerBase.h>
#include <org/allbinary/game/input/GameKey.h>
#include <org/allbinary/game/input/J2MEGameKey.h>
#include <org/allbinary/game/input/PCGameKey.h>
#include <org/allbinary/game/layer/GDIndividualAnimationBehaviorFactory.h>
#include <org/allbinary/game/layer/GDRotationBehaviorFactory.h>
#include <org/allbinary/game/layer/GDSingleAnimationBehaviorFactory.h>
#include <org/allbinary/game/layer/GDSoftJoystickAnimationBehaviorBaseFactory.h>
#include <org/allbinary/game/score/RecordStoreHighScores.h>
#include <org/allbinary/layer/AllBinaryLayer.h>
#include <org/allbinary/layer/AllBinaryLayerManager.h>
#include <org/allbinary/layer/LayerManagerLogging.h>
#include <org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h>

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
#include <org/allbinary/animation/AnimationInterfaceFactoryInterface.h>

      
#include <org/allbinary/animation/BasicAnimationInterfaceFactoryInterface.h>

      
#include <org/allbinary/animation/NullAnimationFactory.h>

      
#include <org/allbinary/animation/ProceduralAnimationInterfaceFactoryInterface.h>

      
#include <org/allbinary/game/layout/GDObject.h>

      
#include <org/allbinary/game/identification/Group.h>

      
#include <org/allbinary/game/layer/special/GDConditionWithGroupActions.h>

      
#include <org/allbinary/game/multiplayer/layer/RemoteInfo.h>

      
#include <org/allbinary/game/physics/velocity/VelocityProperties.h>

      
#include <org/allbinary/graphics/PointFactory.h>

      
#include <org/allbinary/graphics/Rectangle.h>

      
#include <org/allbinary/logic/communication/log/LogUtil.h>

      
#include <org/allbinary/logic/string/StringMaker.h>

      
#include <org/allbinary/util/BasicArrayList.h>

      
#include <org/allbinary/view/ViewPosition.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/layer/GDAnimationBehaviorBaseFactory.h")
#include "org/allbinary/game/layer/GDAnimationBehaviorBaseFactory.h"
#elif __has_include("GDAnimationBehaviorBaseFactory.h")
#include "GDAnimationBehaviorBaseFactory.h"
#endif
#if __has_include("org/allbinary/game/layer/GDGameLayer.h")
#include "org/allbinary/game/layer/GDGameLayer.h"
#elif __has_include("GDGameLayer.h")
#include "GDGameLayer.h"
#endif


GDGameLayerFactory::GDGameLayerFactory(BasicArrayList* gameLayerList, BasicArrayList* gameLayerDestroyedList, std::vector<Group*> groupInterface, BasicArrayList* behaviorList, std::vector<AnimationInterfaceFactoryInterface*> animationInterfaceFactoryInterfaceArray, std::vector<BasicAnimationInterfaceFactoryInterface*> proceduralAnimationInterfaceFactoryInterfaceArray, Rectangle* layerInfo, std::vector<std::vector<Rectangle*>> rectangleArrayOfArrays, GDAnimationBehaviorBaseFactory* animationBehaviorFactory, bool resetAnimationBehavior) : logUtil(LogUtil::getInstance()){
this->groupInterface= groupInterface;
    
this->behaviorList= behaviorList;
    
this->animationInterfaceFactoryInterfaceArray= animationInterfaceFactoryInterfaceArray;
    
this->proceduralAnimationInterfaceFactoryInterfaceArray= proceduralAnimationInterfaceFactoryInterfaceArray;
    
this->layerInfo= layerInfo;
    
this->rectangleArrayOfArrays= rectangleArrayOfArrays;
    
this->animationBehaviorFactory= animationBehaviorFactory;
    
this->gameLayerList= gameLayerList;
    
this->gameLayerDestroyedList= gameLayerDestroyedList;
    
this->resetAnimationBehavior= resetAnimationBehavior;
    
}


                //@Throws(Exception.constructor)
            
    auto GDGameLayerFactory::create(int32_t layoutIndex, std::string name, GDObject* gdObject, float scaleX, float scaleY, GDConditionWithGroupActions* collidableBehavior) -> GDGameLayer*{

                        if(!JavaString::startsWith(name, gdObject->name))
                        
                                    {
                                    
    std::string animationName = static_cast<int32_t>(this->animationInterfaceFactoryInterfaceArray.size()) > 0
                        ?
                                JavaString::valueOf(this->animationInterfaceFactoryInterfaceArray[0])
                                :

                            "empty";;
    
this->logUtil->put(JavaString::valueOf((new StringMaker())->append(name)->append(" GDObject name: ")->append(gdObject->name)->append(" animationInterfaceFactoryInterfaceArray size: ")->appendint(static_cast<int32_t>(this->animationInterfaceFactoryInterfaceArray.size()))->append(" animationInterfaceFactoryInterfaceArray[0]: ")->append(animationName)), this, "create", new Exception());
    

                                    }
                                

    Rectangle* rectangle = new Rectangle(PointFactory::getInstance()->ZERO_ZERO, static_cast<int32_t>((this->layerInfo->getWidth() *scaleX)), static_cast<int32_t>((this->layerInfo->getHeight() *scaleY)));;
    
gdObject->updateScale(scaleX, scaleY);
    

    GDGameLayer* gameLayer = new GDGameLayer(NullAnimationFactory::getFactoryInstance()->getInstance(int32_t(0)), this->gameLayerList, this->gameLayerDestroyedList, this->behaviorList, new VelocityProperties(9600, 9600), RemoteInfo::REMOTE_INFO, this->groupInterface, name, this->animationInterfaceFactoryInterfaceArray, this->proceduralAnimationInterfaceFactoryInterfaceArray, rectangle, this->rectangleArrayOfArrays, ViewPosition::getInstanceD(), gdObject, ([](auto* receiver, auto&&... values) -> decltype(receiver->create(values...)) { if (auto* widget = dynamic_cast<GDIndividualAnimationBehaviorFactory*>(receiver)) return widget->GDIndividualAnimationBehaviorFactory::create(values...); if (auto* widget = dynamic_cast<GDRotationBehaviorFactory*>(receiver)) return widget->GDRotationBehaviorFactory::create(values...); if (auto* widget = dynamic_cast<GDSingleAnimationBehaviorFactory*>(receiver)) return widget->GDSingleAnimationBehaviorFactory::create(values...); if (auto* widget = dynamic_cast<GDSoftJoystickAnimationBehaviorBaseFactory*>(receiver)) return widget->GDSoftJoystickAnimationBehaviorBaseFactory::create(values...); return receiver->create(values...); }(this->animationBehaviorFactory)), this->resetAnimationBehavior);;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return gameLayer;
}




        #endif //ORG_ALLBINARY_GAME_LAYER_GDGAMELAYERFACTORY_CPP
