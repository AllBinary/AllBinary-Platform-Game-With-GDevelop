
        /*
                *  
                *  AllBinary Open License Version 1 
                *  Copyright (c) 2022 AllBinary 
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_GDROTATIONBEHAVIOR_CPP
        #define ORG_ALLBINARY_GAME_LAYER_GDROTATIONBEHAVIOR_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layer/GDRotationBehavior.h"
        
#include <org/allbinary/game/layer/GDGameLayer.h>
#include <org/allbinary/graphics/form/CommandCurrentSelectionForm.h>
#include <org/allbinary/animation/image/BottomToTopImageAnimation.h>
#include <org/allbinary/animation/image/LeftToRightImageAnimation.h>
#include <org/allbinary/animation/image/RightToLeftImageAnimation.h>
#include <org/allbinary/animation/image/sprite/AllBinarySpriteRotationAnimation.h>
#include <org/allbinary/animation/image/TopToBottomImageAnimation.h>
#include <org/allbinary/animation/VectorRotationAnimation.h>
#include <org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.h>
#include <org/allbinary/graphics/form/ScrollSelectionForm.h>
#include <org/allbinary/animation/compound/AutoCompoundRotationAnimation.h>
#include <org/allbinary/animation/compound/CompoundRotationAnimation.h>
#include <org/allbinary/animation/compound/SimultaneousCompoundRotationAnimation.h>
#include <org/allbinary/animation/image/ImageArrayBaseRotationAnimation.h>
#include <org/allbinary/animation/image/ImageSegmentAnimation.h>
#include <org/allbinary/animation/image/sprite/HackRotationSpriteIndexedAnimation.h>
#include <org/allbinary/animation/special/TitleAnimation.h>
#include <org/allbinary/animation/VectorBaseRotationAnimation.h>
#include <org/allbinary/game/ag/ai/sequence/SequenceAI.h>
#include <org/allbinary/game/layer/CollidableCompositeLayer.h>
#include <org/allbinary/animation/caption/CaptionIndexedAnimation.h>
#include <org/allbinary/animation/compound/CompoundIndexedAnimation.h>
#include <org/allbinary/animation/compound/ScrollBarAnimation.h>
#include <org/allbinary/animation/compound/SimultaneousCompoundIndexedAnimation.h>
#include <org/allbinary/animation/compound/SliderAnimation.h>
#include <org/allbinary/animation/image/ImageAnimation.h>
#include <org/allbinary/animation/image/ImageArrayAnimation.h>
#include <org/allbinary/animation/image/sprite/SpriteIndexedAnimation.h>
#include <org/allbinary/animation/image/TweenedImageAnimation.h>
#include <org/allbinary/animation/RotationAnimation.h>
#include <org/allbinary/animation/VectorAnimation.h>
#include <org/allbinary/canvas/GameStatisticsFactory.h>
#include <org/allbinary/game/ag/ai/DiveAndDirectionalTrackingAI.h>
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
#include <org/allbinary/game/score/RecordStoreHighScores.h>
#include <org/allbinary/layer/AllBinaryLayerManager.h>
#include <org/allbinary/layer/LayerManagerLogging.h>
#include <org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h>

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Exception.h"
        
#include <org/allbinary/animation/AnimationInterfaceFactoryInterface.h>

      
#include <org/allbinary/animation/IndexedAnimation.h>

      
#include <org/allbinary/animation/NullRotationAnimationFactory.h>

      
#include <org/allbinary/animation/RotationAnimation.h>

      
#include <org/allbinary/game/layout/GDObject.h>

      
#include <org/allbinary/graphics/GraphicsStrings.h>

      
#include <org/allbinary/string/CommonStrings.h>

      
#include <org/allbinary/logic/string/StringMaker.h>

      
#include <org/allbinary/math/FrameUtil.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/layer/GDAnimationBehaviorBase.h")
#include "org/allbinary/game/layer/GDAnimationBehaviorBase.h"
#elif __has_include("GDAnimationBehaviorBase.h")
#include "GDAnimationBehaviorBase.h"
#endif
#if __has_include("org/allbinary/game/layer/GDGameLayer.h")
#include "org/allbinary/game/layer/GDGameLayer.h"
#elif __has_include("GDGameLayer.h")
#include "GDGameLayer.h"
#endif


GDRotationBehavior::GDRotationBehavior() : frameUtil(FrameUtil::getInstance()), rotationAnimationInterfaceArrayP(NullRotationAnimationFactory::getFactoryInstance()->NULL_ROTATION_ANIMATION_ARRAY) {
        }
        
    auto GDRotationBehavior::init(GDObject* gdObject, std::vector<AnimationInterfaceFactoryInterface*> animationInterfaceFactoryInterfaceArray) -> std::vector<IndexedAnimation*>{

    int32_t size = static_cast<int32_t>(animationInterfaceFactoryInterfaceArray.size());;
    

    std::vector<RotationAnimation*> initIndexedAnimationInterfaceArray = std::vector<RotationAnimation*>(size);;
    



        
                        for (
    int32_t index = 0;index < size; index++)
        {

        try {
            initIndexedAnimationInterfaceArray[index]= dynamic_cast<RotationAnimation*>(animationInterfaceFactoryInterfaceArray[index]->getInstance(int32_t(0)));
    

                //: 
} catch(Exception& e) 
            {

    CommonStrings* commonStrings = CommonStrings::getInstance();;
    
this->logUtil->put(JavaString::valueOf((new StringMaker())->append(JavaString::valueOf(animationInterfaceFactoryInterfaceArray[index]))->append(" index: ")->appendint(index)), this, commonStrings->CONSTRUCTOR, &e);
    
this->logUtil->put(JavaString::valueOf(gdObject), this, commonStrings->CONSTRUCTOR, &e);
    
}

}

this->rotationAnimationInterfaceArrayP= initIndexedAnimationInterfaceArray;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return initIndexedAnimationInterfaceArray;
}


    auto GDRotationBehavior::setAnimationArray(std::vector<IndexedAnimation*> rotationAnimationInterfaceArray) -> void{
this->rotationAnimationInterfaceArrayP= JavaBoxes::unbox<std::vector<RotationAnimation*>>(rotationAnimationInterfaceArray);
    
}


    auto GDRotationBehavior::getRotationAnimationInterfaceArray() -> std::vector<RotationAnimation*>&{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->rotationAnimationInterfaceArrayP;
}


                //@Throws(Exception.constructor)
            
    auto GDRotationBehavior::set(GDGameLayer* gameLayer, GDObject* gdObject) -> void{

    int32_t size = static_cast<int32_t>(this->rotationAnimationInterfaceArrayP.size());;
    



        
                        for (
    int32_t index = 0;index < size; index++)
        {
([](auto* receiver, auto&&... values) -> decltype(receiver->setFrame(values...)) { if (auto* widget = dynamic_cast<AllBinarySpriteRotationAnimation*>(receiver)) return widget->AllBinarySpriteRotationAnimation::setFrame(values...); if (auto* widget = dynamic_cast<VectorRotationAnimation*>(receiver)) return widget->VectorRotationAnimation::setFrame(values...); if (auto* widget = dynamic_cast<AutoCompoundRotationAnimation*>(receiver)) return widget->AutoCompoundRotationAnimation::setFrame(values...); if (auto* widget = dynamic_cast<CompoundRotationAnimation*>(receiver)) return widget->CompoundRotationAnimation::setFrame(values...); if (auto* widget = dynamic_cast<SimultaneousCompoundRotationAnimation*>(receiver)) return widget->SimultaneousCompoundRotationAnimation::setFrame(values...); if (auto* widget = dynamic_cast<ImageArrayBaseRotationAnimation*>(receiver)) return widget->ImageArrayBaseRotationAnimation::setFrame(values...); if (auto* widget = dynamic_cast<HackRotationSpriteIndexedAnimation*>(receiver)) return widget->HackRotationSpriteIndexedAnimation::setFrame(values...); if (auto* widget = dynamic_cast<VectorBaseRotationAnimation*>(receiver)) return widget->VectorBaseRotationAnimation::setFrame(values...); return receiver->setFrame(values...); }(this->rotationAnimationInterfaceArrayP[index], this->frameUtil->getFrameForAngle(static_cast<int16_t>(0), 1)));;
    
}

}


    auto GDRotationBehavior::setRotation(GDGameLayer* gameLayer, int16_t angleAdjustment) -> void{

    GDObject* gdObject = gameLayer->gdObject;;
    

    RotationAnimation* rotationAnimation;;
    
rotationAnimation= this->rotationAnimationInterfaceArrayP[gdObject->animation];
    

                        if(angleAdjustment > 0)
                        
                                    {
                                    
    int16_t value = angleAdjustment;;
    

        while(value > 0)
        {
([](auto* receiver, auto&&... values) -> decltype(receiver->nextRotation(values...)) { if (auto* widget = dynamic_cast<AllBinarySpriteRotationAnimation*>(receiver)) return widget->AllBinarySpriteRotationAnimation::nextRotation(values...); if (auto* widget = dynamic_cast<AutoCompoundRotationAnimation*>(receiver)) return widget->AutoCompoundRotationAnimation::nextRotation(values...); if (auto* widget = dynamic_cast<CompoundRotationAnimation*>(receiver)) return widget->CompoundRotationAnimation::nextRotation(values...); if (auto* widget = dynamic_cast<SimultaneousCompoundRotationAnimation*>(receiver)) return widget->SimultaneousCompoundRotationAnimation::nextRotation(values...); if (auto* widget = dynamic_cast<ImageArrayBaseRotationAnimation*>(receiver)) return widget->ImageArrayBaseRotationAnimation::nextRotation(values...); if (auto* widget = dynamic_cast<HackRotationSpriteIndexedAnimation*>(receiver)) return widget->HackRotationSpriteIndexedAnimation::nextRotation(values...); return receiver->nextRotation(values...); }(rotationAnimation));;
    
value--;
    
}


                                    }
                                
                        else {
                            
    int16_t value = angleAdjustment;;
    

        while(value < 0)
        {
([](auto* receiver, auto&&... values) -> decltype(receiver->previousRotation(values...)) { if (auto* widget = dynamic_cast<AllBinarySpriteRotationAnimation*>(receiver)) return widget->AllBinarySpriteRotationAnimation::previousRotation(values...); if (auto* widget = dynamic_cast<AutoCompoundRotationAnimation*>(receiver)) return widget->AutoCompoundRotationAnimation::previousRotation(values...); if (auto* widget = dynamic_cast<CompoundRotationAnimation*>(receiver)) return widget->CompoundRotationAnimation::previousRotation(values...); if (auto* widget = dynamic_cast<SimultaneousCompoundRotationAnimation*>(receiver)) return widget->SimultaneousCompoundRotationAnimation::previousRotation(values...); if (auto* widget = dynamic_cast<ImageArrayBaseRotationAnimation*>(receiver)) return widget->ImageArrayBaseRotationAnimation::previousRotation(values...); if (auto* widget = dynamic_cast<HackRotationSpriteIndexedAnimation*>(receiver)) return widget->HackRotationSpriteIndexedAnimation::previousRotation(values...); return receiver->previousRotation(values...); }(rotationAnimation));;
    
value++;
    
}


                        }
                            
}


    auto GDRotationBehavior::toString(GDObject* gdObject, StringMaker* stringBuffer) -> void{

    RotationAnimation* rotationAnimation = this->rotationAnimationInterfaceArrayP[gdObject->animation];;
    
stringBuffer->append(GraphicsStrings::getInstance()->ANGLE)->appendint(([](auto* receiver, auto&&... values) -> decltype(receiver->getAngleInfoP(values...)) { if (auto* widget = dynamic_cast<AutoCompoundRotationAnimation*>(receiver)) return widget->AutoCompoundRotationAnimation::getAngleInfoP(values...); if (auto* widget = dynamic_cast<CompoundRotationAnimation*>(receiver)) return widget->CompoundRotationAnimation::getAngleInfoP(values...); if (auto* widget = dynamic_cast<SimultaneousCompoundRotationAnimation*>(receiver)) return widget->SimultaneousCompoundRotationAnimation::getAngleInfoP(values...); return receiver->getAngleInfoP(values...); }(rotationAnimation))->getAngle());
    
}




        #endif //ORG_ALLBINARY_GAME_LAYER_GDROTATIONBEHAVIOR_CPP
