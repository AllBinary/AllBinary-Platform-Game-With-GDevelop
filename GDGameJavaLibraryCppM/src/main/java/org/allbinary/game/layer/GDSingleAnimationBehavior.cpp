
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_GDSINGLEANIMATIONBEHAVIOR_CPP
        #define ORG_ALLBINARY_GAME_LAYER_GDSINGLEANIMATIONBEHAVIOR_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layer/GDSingleAnimationBehavior.h"
        
#include <org/allbinary/animation/image/BottomToTopImageAnimation.h>
#include <org/allbinary/animation/image/LeftToRightImageAnimation.h>
#include <org/allbinary/animation/image/RightToLeftImageAnimation.h>
#include <org/allbinary/animation/image/TopToBottomImageAnimation.h>
#include <org/allbinary/animation/compound/AutoCompoundRotationAnimation.h>
#include <org/allbinary/animation/compound/CompoundRotationAnimation.h>
#include <org/allbinary/animation/compound/SimultaneousCompoundRotationAnimation.h>
#include <org/allbinary/animation/image/ImageArraySpecialAnimation.h>
#include <org/allbinary/animation/image/ImageSegmentAnimation.h>
#include <org/allbinary/animation/special/TitleAnimation.h>
#include <org/allbinary/animation/TimedVectorAnimation.h>
#include <org/allbinary/animation/VectorBaseRotationAnimation.h>
#include <org/allbinary/animation/caption/CaptionIndexedAnimation.h>
#include <org/allbinary/animation/compound/CompoundIndexedAnimation.h>
#include <org/allbinary/animation/compound/ScrollBarAnimation.h>
#include <org/allbinary/animation/compound/SimultaneousCompoundIndexedAnimation.h>
#include <org/allbinary/animation/compound/SliderAnimation.h>
#include <org/allbinary/animation/image/ImageAnimation.h>
#include <org/allbinary/animation/image/ImageArrayAnimation.h>
#include <org/allbinary/animation/image/sprite/SpriteIndexedAnimation.h>
#include <org/allbinary/animation/image/TweenedImageAnimation.h>
#include <org/allbinary/animation/special/SpecialAnimation.h>
#include <org/allbinary/animation/text/TextAnimation.h>
#include <org/allbinary/animation/vector/ARectangleFilledAnimation.h>
#include <org/allbinary/animation/vector/RectangleFilledAdjustedAnimation.h>
#include <org/allbinary/animation/VectorAnimation.h>
#include <org/allbinary/animation/caption/CaptionAnimation.h>
#include <org/allbinary/animation/vector/CircleAnimation.h>
#include <org/allbinary/animation/vector/CircleFilledAnimation.h>
#include <org/allbinary/animation/vector/LineAnimation.h>
#include <org/allbinary/animation/vector/RectangleAdjustedAnimation.h>
#include <org/allbinary/animation/vector/RectangleAnimation.h>
#include <org/allbinary/animation/vector/RectangleFilledAnimation.h>
#include <org/allbinary/game/init/GDGameStaticInitializerFactory.h>
#include <org/allbinary/game/layer/GDPrimitiveDrawing.h>
#include <org/allbinary/game/layer/GDPrimitiveDrawingLinesOnly.h>
#include <org/allbinary/game/layer/GDRectOnlyPrimitiveDrawing.h>
#include <org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h>

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Exception.h"
        
#include <org/allbinary/animation/IndexedAnimation.h>

      
#include <org/allbinary/game/layout/GDObject.h>

      
#include <org/allbinary/string/CommonStrings.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/layer/GDAnimationBehaviorBase.h")
#include "org/allbinary/game/layer/GDAnimationBehaviorBase.h"
#elif __has_include("GDAnimationBehaviorBase.h")
#include "GDAnimationBehaviorBase.h"
#endif


GDSingleAnimationBehavior::GDSingleAnimationBehavior() {
        }
        auto GDSingleAnimationBehavior::instance_owner() -> GDSingleAnimationBehavior* { static std::unique_ptr<GDSingleAnimationBehavior> value(new GDSingleAnimationBehavior()); return value.get(); }
GDSingleAnimationBehavior* GDSingleAnimationBehavior::instance = nullptr;

    auto GDSingleAnimationBehavior::getInstance() -> GDSingleAnimationBehavior* { return instance_owner(); }


    auto GDSingleAnimationBehavior::animate(GDObject* gdObject, std::vector<IndexedAnimation*> initIndexedAnimationInterfaceArray, int64_t timeDelta) -> void{

        try {
            this->elapsedTime += timeDelta;
    

                        if(this->elapsedTime > 200)
                        
                                    {
                                    this->elapsedTime= this->elapsedTime -200;
    
([](auto* receiver, auto&&... values) -> decltype(receiver->nextFrame(values...)) { if (auto* widget = dynamic_cast<BottomToTopImageAnimation*>(receiver)) return widget->BottomToTopImageAnimation::nextFrame(values...); if (auto* widget = dynamic_cast<LeftToRightImageAnimation*>(receiver)) return widget->LeftToRightImageAnimation::nextFrame(values...); if (auto* widget = dynamic_cast<RightToLeftImageAnimation*>(receiver)) return widget->RightToLeftImageAnimation::nextFrame(values...); if (auto* widget = dynamic_cast<TopToBottomImageAnimation*>(receiver)) return widget->TopToBottomImageAnimation::nextFrame(values...); if (auto* widget = dynamic_cast<AutoCompoundRotationAnimation*>(receiver)) return widget->AutoCompoundRotationAnimation::nextFrame(values...); if (auto* widget = dynamic_cast<CompoundRotationAnimation*>(receiver)) return widget->CompoundRotationAnimation::nextFrame(values...); if (auto* widget = dynamic_cast<SimultaneousCompoundRotationAnimation*>(receiver)) return widget->SimultaneousCompoundRotationAnimation::nextFrame(values...); if (auto* widget = dynamic_cast<ImageArraySpecialAnimation*>(receiver)) return widget->ImageArraySpecialAnimation::nextFrame(values...); if (auto* widget = dynamic_cast<ImageSegmentAnimation*>(receiver)) return widget->ImageSegmentAnimation::nextFrame(values...); if (auto* widget = dynamic_cast<TitleAnimation*>(receiver)) return widget->TitleAnimation::nextFrame(values...); if (auto* widget = dynamic_cast<TimedVectorAnimation*>(receiver)) return widget->TimedVectorAnimation::nextFrame(values...); if (auto* widget = dynamic_cast<VectorBaseRotationAnimation*>(receiver)) return widget->VectorBaseRotationAnimation::nextFrame(values...); if (auto* widget = dynamic_cast<CaptionIndexedAnimation*>(receiver)) return widget->CaptionIndexedAnimation::nextFrame(values...); if (auto* widget = dynamic_cast<CompoundIndexedAnimation*>(receiver)) return widget->CompoundIndexedAnimation::nextFrame(values...); if (auto* widget = dynamic_cast<ScrollBarAnimation*>(receiver)) return widget->ScrollBarAnimation::nextFrame(values...); if (auto* widget = dynamic_cast<SimultaneousCompoundIndexedAnimation*>(receiver)) return widget->SimultaneousCompoundIndexedAnimation::nextFrame(values...); if (auto* widget = dynamic_cast<SliderAnimation*>(receiver)) return widget->SliderAnimation::nextFrame(values...); if (auto* widget = dynamic_cast<ImageAnimation*>(receiver)) return widget->ImageAnimation::nextFrame(values...); if (auto* widget = dynamic_cast<ImageArrayAnimation*>(receiver)) return widget->ImageArrayAnimation::nextFrame(values...); if (auto* widget = dynamic_cast<SpriteIndexedAnimation*>(receiver)) return widget->SpriteIndexedAnimation::nextFrame(values...); if (auto* widget = dynamic_cast<TweenedImageAnimation*>(receiver)) return widget->TweenedImageAnimation::nextFrame(values...); if (auto* widget = dynamic_cast<SpecialAnimation*>(receiver)) return widget->SpecialAnimation::nextFrame(values...); if (auto* widget = dynamic_cast<TextAnimation*>(receiver)) return widget->TextAnimation::nextFrame(values...); if (auto* widget = dynamic_cast<VectorAnimation*>(receiver)) return widget->VectorAnimation::nextFrame(values...); return receiver->nextFrame(values...); }(initIndexedAnimationInterfaceArray[gdObject->animation]));;
    

                                    }
                                

                //: 
} catch(Exception& e) 
            {

    CommonStrings* commonStrings = CommonStrings::getInstance();;
    
this->logUtil->put(commonStrings->EXCEPTION, this, "animate", &e);
    
}

}




        #endif //ORG_ALLBINARY_GAME_LAYER_GDSINGLEANIMATIONBEHAVIOR_CPP
