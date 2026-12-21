
        /*
                *  
                *  AllBinary Open License Version 1 
                *  Copyright (c) 2025 AllBinary 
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_RESETROTATIONANIMATIONBEHAVIOR_CPP
        #define ORG_ALLBINARY_GAME_LAYER_RESETROTATIONANIMATIONBEHAVIOR_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layer/ResetRotationAnimationBehavior.h"
        
#include <org/allbinary/animation/image/BottomToTopImageAnimation.h>
#include <org/allbinary/animation/image/LeftToRightImageAnimation.h>
#include <org/allbinary/animation/image/RightToLeftImageAnimation.h>
#include <org/allbinary/animation/image/sprite/AllBinarySpriteRotationAnimation.h>
#include <org/allbinary/animation/image/TopToBottomImageAnimation.h>
#include <org/allbinary/animation/VectorRotationAnimation.h>
#include <org/allbinary/animation/compound/AutoCompoundRotationAnimation.h>
#include <org/allbinary/animation/compound/CompoundRotationAnimation.h>
#include <org/allbinary/animation/compound/SimultaneousCompoundRotationAnimation.h>
#include <org/allbinary/animation/image/ImageArrayBaseRotationAnimation.h>
#include <org/allbinary/animation/image/ImageSegmentAnimation.h>
#include <org/allbinary/animation/image/sprite/HackRotationSpriteIndexedAnimation.h>
#include <org/allbinary/animation/special/TitleAnimation.h>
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
#include <org/allbinary/animation/RotationAnimation.h>
#include <org/allbinary/animation/VectorAnimation.h>
#include <org/allbinary/game/init/GDGameStaticInitializerFactory.h>
#include <org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h>

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
#include <org/allbinary/animation/IndexedAnimation.h>

      
#include <org/allbinary/math/FrameUtil.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/layer/ResetAnimationBehavior.h")
#include "org/allbinary/game/layer/ResetAnimationBehavior.h"
#elif __has_include("ResetAnimationBehavior.h")
#include "ResetAnimationBehavior.h"
#endif


ResetRotationAnimationBehavior::ResetRotationAnimationBehavior() : frameUtil(FrameUtil::getInstance()) {
        }
        auto ResetRotationAnimationBehavior::instance_owner() -> ResetRotationAnimationBehavior* { static std::unique_ptr<ResetRotationAnimationBehavior> value(new ResetRotationAnimationBehavior()); return value.get(); }
ResetRotationAnimationBehavior* ResetRotationAnimationBehavior::instance = nullptr;

    auto ResetRotationAnimationBehavior::getInstance() -> ResetRotationAnimationBehavior* { return instance_owner(); }


    auto ResetRotationAnimationBehavior::resetAnimation(std::vector<IndexedAnimation*> indexedAnimationInterfaceArray, int32_t animationIndex) -> void{
([](auto* receiver, auto&&... values) -> decltype(receiver->setFrame(values...)) { if (auto* widget = dynamic_cast<BottomToTopImageAnimation*>(receiver)) return widget->BottomToTopImageAnimation::setFrame(values...); if (auto* widget = dynamic_cast<LeftToRightImageAnimation*>(receiver)) return widget->LeftToRightImageAnimation::setFrame(values...); if (auto* widget = dynamic_cast<RightToLeftImageAnimation*>(receiver)) return widget->RightToLeftImageAnimation::setFrame(values...); if (auto* widget = dynamic_cast<AllBinarySpriteRotationAnimation*>(receiver)) return widget->AllBinarySpriteRotationAnimation::setFrame(values...); if (auto* widget = dynamic_cast<TopToBottomImageAnimation*>(receiver)) return widget->TopToBottomImageAnimation::setFrame(values...); if (auto* widget = dynamic_cast<VectorRotationAnimation*>(receiver)) return widget->VectorRotationAnimation::setFrame(values...); if (auto* widget = dynamic_cast<AutoCompoundRotationAnimation*>(receiver)) return widget->AutoCompoundRotationAnimation::setFrame(values...); if (auto* widget = dynamic_cast<CompoundRotationAnimation*>(receiver)) return widget->CompoundRotationAnimation::setFrame(values...); if (auto* widget = dynamic_cast<SimultaneousCompoundRotationAnimation*>(receiver)) return widget->SimultaneousCompoundRotationAnimation::setFrame(values...); if (auto* widget = dynamic_cast<ImageArrayBaseRotationAnimation*>(receiver)) return widget->ImageArrayBaseRotationAnimation::setFrame(values...); if (auto* widget = dynamic_cast<ImageSegmentAnimation*>(receiver)) return widget->ImageSegmentAnimation::setFrame(values...); if (auto* widget = dynamic_cast<HackRotationSpriteIndexedAnimation*>(receiver)) return widget->HackRotationSpriteIndexedAnimation::setFrame(values...); if (auto* widget = dynamic_cast<TitleAnimation*>(receiver)) return widget->TitleAnimation::setFrame(values...); if (auto* widget = dynamic_cast<VectorBaseRotationAnimation*>(receiver)) return widget->VectorBaseRotationAnimation::setFrame(values...); if (auto* widget = dynamic_cast<CaptionIndexedAnimation*>(receiver)) return widget->CaptionIndexedAnimation::setFrame(values...); if (auto* widget = dynamic_cast<CompoundIndexedAnimation*>(receiver)) return widget->CompoundIndexedAnimation::setFrame(values...); if (auto* widget = dynamic_cast<ScrollBarAnimation*>(receiver)) return widget->ScrollBarAnimation::setFrame(values...); if (auto* widget = dynamic_cast<SimultaneousCompoundIndexedAnimation*>(receiver)) return widget->SimultaneousCompoundIndexedAnimation::setFrame(values...); if (auto* widget = dynamic_cast<SliderAnimation*>(receiver)) return widget->SliderAnimation::setFrame(values...); if (auto* widget = dynamic_cast<ImageAnimation*>(receiver)) return widget->ImageAnimation::setFrame(values...); if (auto* widget = dynamic_cast<ImageArrayAnimation*>(receiver)) return widget->ImageArrayAnimation::setFrame(values...); if (auto* widget = dynamic_cast<SpriteIndexedAnimation*>(receiver)) return widget->SpriteIndexedAnimation::setFrame(values...); if (auto* widget = dynamic_cast<TweenedImageAnimation*>(receiver)) return widget->TweenedImageAnimation::setFrame(values...); if (auto* widget = dynamic_cast<RotationAnimation*>(receiver)) return widget->RotationAnimation::setFrame(values...); if (auto* widget = dynamic_cast<VectorAnimation*>(receiver)) return widget->VectorAnimation::setFrame(values...); return receiver->setFrame(values...); }(indexedAnimationInterfaceArray[animationIndex], this->frameUtil->getFrameForAngle(static_cast<int16_t>(0), 1)));;
    
}




        #endif //ORG_ALLBINARY_GAME_LAYER_RESETROTATIONANIMATIONBEHAVIOR_CPP
