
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_GDANIMATIONBEHAVIORBASE_CPP
        #define ORG_ALLBINARY_GAME_LAYER_GDANIMATIONBEHAVIORBASE_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layer/GDAnimationBehaviorBase.h"
        
#include <org/allbinary/game/layer/GDGameLayer.h>
#include <org/allbinary/graphics/form/CommandCurrentSelectionForm.h>
#include <org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.h>
#include <org/allbinary/graphics/form/ScrollSelectionForm.h>
#include <org/allbinary/game/ag/ai/sequence/SequenceAI.h>
#include <org/allbinary/game/layer/CollidableCompositeLayer.h>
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

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
#include <org/allbinary/animation/AnimationInterfaceFactoryInterface.h>

      
#include <org/allbinary/animation/IndexedAnimation.h>

      
#include <org/allbinary/game/layout/GDObject.h>

      
#include <org/allbinary/string/CommonStrings.h>

      
#include <org/allbinary/logic/string/StringMaker.h>

      
#include <org/allbinary/logic/communication/log/LogUtil.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/layer/GDGameLayer.h")
#include "org/allbinary/game/layer/GDGameLayer.h"
#elif __has_include("GDGameLayer.h")
#include "GDGameLayer.h"
#endif


GDAnimationBehaviorBase::GDAnimationBehaviorBase() : logUtil(LogUtil::getInstance()) {
        }
        auto GDAnimationBehaviorBase::instance_owner() -> GDAnimationBehaviorBase* { static std::unique_ptr<GDAnimationBehaviorBase> value(new GDAnimationBehaviorBase()); return value.get(); }
GDAnimationBehaviorBase* GDAnimationBehaviorBase::instance = nullptr;

    auto GDAnimationBehaviorBase::getInstance() -> GDAnimationBehaviorBase* { return instance_owner(); }


    auto GDAnimationBehaviorBase::init(GDObject* gdObject, std::vector<AnimationInterfaceFactoryInterface*> animationInterfaceFactoryInterfaceArray) -> std::vector<IndexedAnimation*>{

    int32_t size = static_cast<int32_t>(animationInterfaceFactoryInterfaceArray.size());;
    

    std::vector<IndexedAnimation*> initIndexedAnimationInterfaceArray = std::vector<IndexedAnimation*>(size);;
    



        
                        for (
    int32_t index = 0;index < size; index++)
        {

        try {
            initIndexedAnimationInterfaceArray[index]= dynamic_cast<IndexedAnimation*>(animationInterfaceFactoryInterfaceArray[index]->getInstance(gdObject->hashCode()));
    

                //: 
} catch(Exception& e) 
            {

    CommonStrings* commonStrings = CommonStrings::getInstance();;
    
this->logUtil->put(JavaString::valueOf((new StringMaker())->append(JavaString::valueOf(animationInterfaceFactoryInterfaceArray[index]))->append(" index: ")->appendint(index)), this, commonStrings->CONSTRUCTOR, &e);
    
this->logUtil->put(JavaString::valueOf(gdObject), this, commonStrings->CONSTRUCTOR, &e);
    
}

}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return initIndexedAnimationInterfaceArray;
}


    auto GDAnimationBehaviorBase::setAnimationArray(std::vector<IndexedAnimation*> rotationAnimationInterfaceArray) -> void{
}


    auto GDAnimationBehaviorBase::add(GDGameLayer* gameLayer) -> void{
}


                //@Throws(Exception.constructor)
            
    auto GDAnimationBehaviorBase::set(GDGameLayer* gameLayer, GDObject* gdObject) -> void{
}


    auto GDAnimationBehaviorBase::setRotation(GDGameLayer* gameLayer, int16_t angleAdjustment) -> void{
}


    auto GDAnimationBehaviorBase::animate(GDObject* gdObject, std::vector<IndexedAnimation*> initIndexedAnimationInterfaceArray, int64_t timeDelta) -> void{
}


    auto GDAnimationBehaviorBase::toString(GDObject* gdObject, StringMaker* stringBuffer) -> void{
}




        #endif //ORG_ALLBINARY_GAME_LAYER_GDANIMATIONBEHAVIORBASE_CPP
