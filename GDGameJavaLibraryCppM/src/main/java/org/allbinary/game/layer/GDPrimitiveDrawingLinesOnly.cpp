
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_GDPRIMITIVEDRAWINGLINESONLY_CPP
        #define ORG_ALLBINARY_GAME_LAYER_GDPRIMITIVEDRAWINGLINESONLY_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layer/GDPrimitiveDrawingLinesOnly.h"
        
#include <org/allbinary/animation/image/AdjustedLeftToRightImageAnimation.h>
#include <org/allbinary/animation/image/AdjustedRightToLeftImageAnimation.h>
#include <org/allbinary/animation/image/sprite/AllBinaryAdjustedSpriteRotationAnimation.h>
#include <org/allbinary/animation/image/AdjustedImageBaseRotationAnimation.h>
#include <org/allbinary/animation/image/BottomToTopImageAnimation.h>
#include <org/allbinary/animation/image/LeftToRightImageAnimation.h>
#include <org/allbinary/animation/image/RightToLeftImageAnimation.h>
#include <org/allbinary/animation/image/TopToBottomImageAnimation.h>
#include <org/allbinary/animation/NullRotationAnimation2.h>
#include <org/allbinary/animation/text/AdjustCustomTextAnimation.h>
#include <org/allbinary/animation/AdjustedVectorAnimation.h>
#include <org/allbinary/animation/ColorLessVectorAnimation.h>
#include <org/allbinary/animation/compound/AutoCompoundRotationAnimation.h>
#include <org/allbinary/animation/compound/CompoundRotationAnimation.h>
#include <org/allbinary/animation/compound/SimultaneousCompoundRotationAnimation.h>
#include <org/allbinary/animation/image/AdjustedImageAnimation.h>
#include <org/allbinary/animation/image/AdjustedImageArrayAnimation.h>
#include <org/allbinary/animation/image/ImageArrayBaseRotationAnimation.h>
#include <org/allbinary/animation/image/ImageArraySpecialAnimation.h>
#include <org/allbinary/animation/image/ImageBaseRotationAnimation.h>
#include <org/allbinary/animation/image/ImageSegmentAnimation.h>
#include <org/allbinary/animation/image/sprite/AdjustedSpriteIndexedAnimation.h>
#include <org/allbinary/animation/image/sprite/HackRotationSpriteIndexedAnimation.h>
#include <org/allbinary/animation/NullIndexedAnimationInner.h>
#include <org/allbinary/animation/special/TitleAnimation.h>
#include <org/allbinary/animation/text/CustomTextAnimation.h>
#include <org/allbinary/animation/VectorBaseRotationAnimation.h>
#include <org/allbinary/graphics/form/item/SelectableTextItem.h>
#include <org/microemu/graphics/form/item/TextItem.h>
#include <org/allbinary/animation/caption/CaptionAnimationHelper.h>
#include <org/allbinary/animation/caption/CaptionIndexedAnimation.h>
#include <org/allbinary/animation/compound/CompoundIndexedAnimation.h>
#include <org/allbinary/animation/compound/ScrollBarAnimation.h>
#include <org/allbinary/animation/compound/SimultaneousCompoundIndexedAnimation.h>
#include <org/allbinary/animation/compound/SliderAnimation.h>
#include <org/allbinary/animation/FillAnimation.h>
#include <org/allbinary/animation/image/ImageAnimation.h>
#include <org/allbinary/animation/image/ImageArrayAnimation.h>
#include <org/allbinary/animation/image/sprite/SpriteIndexedAnimation.h>
#include <org/allbinary/animation/image/TweenedImageAnimation.h>
#include <org/allbinary/animation/text/CustomTextBoxIndexedAnimation.h>
#include <org/allbinary/animation/text/TextAnimation.h>
#include <org/allbinary/animation/vector/AdjustedCircleAnimation.h>
#include <org/allbinary/animation/vector/ARectangleFilledAnimation.h>
#include <org/allbinary/animation/vector/RectangleFilledAdjustedAnimation.h>
#include <org/allbinary/animation/VectorAnimation.h>
#include <org/allbinary/canvas/GameStatisticsFactory.h>
#include <org/allbinary/game/ag/layer/hud/basic/PlayerGameNotificationHud.h>
#include <org/allbinary/game/combat/damage/AnimationDamageFloaters.h>
#include <org/allbinary/game/combat/damage/PtsDamageFloaters.h>
#include <org/allbinary/game/displayable/canvas/StartIntermissionPaintable.h>
#include <org/allbinary/game/health/HealthBarTwodAnimation.h>
#include <org/allbinary/game/input/PlayerInput.h>
#include <org/allbinary/logic/util/cache/KeylessBasicArrayListCache.h>
#include <org/allbinary/util/ImmutableBasicArrayList.h>
#include <org/microemu/graphics/form/item/CustomCustomItem.h>
#include <org/allbinary/animation/caption/CaptionAnimation.h>
#include <org/allbinary/animation/caption/CaptionAnimationHelperBase.h>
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
#include <org/allbinary/game/layer/TileLayerItem.h>
#include <org/allbinary/game/paint/ColorFillBasePaintable.h>
#include <org/allbinary/game/paint/OwnershipPaintable.h>
#include <org/allbinary/game/score/HighScoresPaintable.h>
#include <org/allbinary/graphics/form/LockablePaintable.h>
#include <org/allbinary/graphics/paint/SimpleTextPaintable.h>
#include <org/allbinary/graphics/paint/StringLocationPaintable.h>
#include <org/allbinary/input/motion/button/CurrentlyPressedTouchButtonSingletonDebug.h>
#include <org/allbinary/layer/LayerManagerLogging.h>
#include <org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h>

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
#include <javax/microedition/lcdui/Graphics.h>

      
#include <org/allbinary/animation/Animation.h>

      
#include <org/allbinary/graphics/GPoint.h>

      
#include <org/allbinary/graphics/PointFactory.h>

      
#include <org/allbinary/graphics/color/BasicColor.h>

      
#include <org/allbinary/layer/AllBinaryLayer.h>

      
#include <org/allbinary/logic/communication/log/LogUtil.h>

      
#include <org/allbinary/util/BasicArrayList.h>

      
#include <org/allbinary/util/BasicArrayListD.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/layer/LinePathAnimation.h")
#include "org/allbinary/game/layer/LinePathAnimation.h"
#elif __has_include("LinePathAnimation.h")
#include "LinePathAnimation.h"
#endif


GDPrimitiveDrawingLinesOnly::GDPrimitiveDrawingLinesOnly() : logUtil(LogUtil::getInstance()), pointFactory(PointFactory::getInstance()), NULL_ALLBINARY_LAYER(AllBinaryLayer::NULL_ALLBINARY_LAYER), colorAnimation(new Animation()), linePathAnimation(new LinePathAnimation()), pointList(new BasicArrayListD()) {
        }
        
    auto GDPrimitiveDrawingLinesOnly::nextFrame() -> void{
}


    auto GDPrimitiveDrawingLinesOnly::clear() -> void{
this->pointList->clear();
    
}


    auto GDPrimitiveDrawingLinesOnly::addFillColor(BasicColor* basicColor) -> void{
([](auto* receiver, auto&&... values) -> decltype(receiver->setBasicColorP(values...)) { if (auto* widget = dynamic_cast<VectorBaseRotationAnimation*>(receiver)) return widget->VectorBaseRotationAnimation::setBasicColorP(values...); if (auto* widget = dynamic_cast<FillAnimation*>(receiver)) return widget->FillAnimation::setBasicColorP(values...); if (auto* widget = dynamic_cast<SpriteIndexedAnimation*>(receiver)) return widget->SpriteIndexedAnimation::setBasicColorP(values...); if (auto* widget = dynamic_cast<CustomTextBoxIndexedAnimation*>(receiver)) return widget->CustomTextBoxIndexedAnimation::setBasicColorP(values...); if (auto* widget = dynamic_cast<RectangleFilledAdjustedAnimation*>(receiver)) return widget->RectangleFilledAdjustedAnimation::setBasicColorP(values...); if (auto* widget = dynamic_cast<VectorAnimation*>(receiver)) return widget->VectorAnimation::setBasicColorP(values...); if (auto* widget = dynamic_cast<CircleAnimation*>(receiver)) return widget->CircleAnimation::setBasicColorP(values...); if (auto* widget = dynamic_cast<CircleFilledAnimation*>(receiver)) return widget->CircleFilledAnimation::setBasicColorP(values...); if (auto* widget = dynamic_cast<LineAnimation*>(receiver)) return widget->LineAnimation::setBasicColorP(values...); if (auto* widget = dynamic_cast<RectangleAdjustedAnimation*>(receiver)) return widget->RectangleAdjustedAnimation::setBasicColorP(values...); if (auto* widget = dynamic_cast<RectangleAnimation*>(receiver)) return widget->RectangleAnimation::setBasicColorP(values...); if (auto* widget = dynamic_cast<RectangleFilledAnimation*>(receiver)) return widget->RectangleFilledAnimation::setBasicColorP(values...); return receiver->setBasicColorP(values...); }(this->colorAnimation, basicColor));;
    
}


    auto GDPrimitiveDrawingLinesOnly::addLineV2(int32_t x, int32_t y, int32_t x2, int32_t y2, int32_t thickness) -> void{
([](auto* receiver, auto&&... values) -> decltype(receiver->add(values...)) { if (auto* widget = dynamic_cast<ImmutableBasicArrayList*>(receiver)) return widget->ImmutableBasicArrayList::add(values...); return receiver->add(values...); }(this->pointList, this->pointFactory->createXY(x, y)));;
    
([](auto* receiver, auto&&... values) -> decltype(receiver->add(values...)) { if (auto* widget = dynamic_cast<ImmutableBasicArrayList*>(receiver)) return widget->ImmutableBasicArrayList::add(values...); return receiver->add(values...); }(this->pointList, this->pointFactory->createXY(x2, y2)));;
    
}


    auto GDPrimitiveDrawingLinesOnly::paintXY(Graphics* graphics, int32_t x, int32_t y) -> void{
([](auto* receiver, auto&&... values) -> decltype(receiver->paintXY(values...)) { if (auto* widget = dynamic_cast<AdjustedLeftToRightImageAnimation*>(receiver)) return widget->AdjustedLeftToRightImageAnimation::paintXY(values...); if (auto* widget = dynamic_cast<AdjustedRightToLeftImageAnimation*>(receiver)) return widget->AdjustedRightToLeftImageAnimation::paintXY(values...); if (auto* widget = dynamic_cast<AllBinaryAdjustedSpriteRotationAnimation*>(receiver)) return widget->AllBinaryAdjustedSpriteRotationAnimation::paintXY(values...); if (auto* widget = dynamic_cast<AdjustedImageBaseRotationAnimation*>(receiver)) return widget->AdjustedImageBaseRotationAnimation::paintXY(values...); if (auto* widget = dynamic_cast<BottomToTopImageAnimation*>(receiver)) return widget->BottomToTopImageAnimation::paintXY(values...); if (auto* widget = dynamic_cast<LeftToRightImageAnimation*>(receiver)) return widget->LeftToRightImageAnimation::paintXY(values...); if (auto* widget = dynamic_cast<RightToLeftImageAnimation*>(receiver)) return widget->RightToLeftImageAnimation::paintXY(values...); if (auto* widget = dynamic_cast<TopToBottomImageAnimation*>(receiver)) return widget->TopToBottomImageAnimation::paintXY(values...); if (auto* widget = dynamic_cast<NullRotationAnimation2*>(receiver)) return widget->NullRotationAnimation2::paintXY(values...); if (auto* widget = dynamic_cast<AdjustCustomTextAnimation*>(receiver)) return widget->AdjustCustomTextAnimation::paintXY(values...); if (auto* widget = dynamic_cast<AdjustedVectorAnimation*>(receiver)) return widget->AdjustedVectorAnimation::paintXY(values...); if (auto* widget = dynamic_cast<ColorLessVectorAnimation*>(receiver)) return widget->ColorLessVectorAnimation::paintXY(values...); if (auto* widget = dynamic_cast<AutoCompoundRotationAnimation*>(receiver)) return widget->AutoCompoundRotationAnimation::paintXY(values...); if (auto* widget = dynamic_cast<CompoundRotationAnimation*>(receiver)) return widget->CompoundRotationAnimation::paintXY(values...); if (auto* widget = dynamic_cast<SimultaneousCompoundRotationAnimation*>(receiver)) return widget->SimultaneousCompoundRotationAnimation::paintXY(values...); if (auto* widget = dynamic_cast<AdjustedImageAnimation*>(receiver)) return widget->AdjustedImageAnimation::paintXY(values...); if (auto* widget = dynamic_cast<AdjustedImageArrayAnimation*>(receiver)) return widget->AdjustedImageArrayAnimation::paintXY(values...); if (auto* widget = dynamic_cast<ImageArrayBaseRotationAnimation*>(receiver)) return widget->ImageArrayBaseRotationAnimation::paintXY(values...); if (auto* widget = dynamic_cast<ImageArraySpecialAnimation*>(receiver)) return widget->ImageArraySpecialAnimation::paintXY(values...); if (auto* widget = dynamic_cast<ImageBaseRotationAnimation*>(receiver)) return widget->ImageBaseRotationAnimation::paintXY(values...); if (auto* widget = dynamic_cast<ImageSegmentAnimation*>(receiver)) return widget->ImageSegmentAnimation::paintXY(values...); if (auto* widget = dynamic_cast<AdjustedSpriteIndexedAnimation*>(receiver)) return widget->AdjustedSpriteIndexedAnimation::paintXY(values...); if (auto* widget = dynamic_cast<HackRotationSpriteIndexedAnimation*>(receiver)) return widget->HackRotationSpriteIndexedAnimation::paintXY(values...); if (auto* widget = dynamic_cast<NullIndexedAnimationInner*>(receiver)) return widget->NullIndexedAnimationInner::paintXY(values...); if (auto* widget = dynamic_cast<TitleAnimation*>(receiver)) return widget->TitleAnimation::paintXY(values...); if (auto* widget = dynamic_cast<CustomTextAnimation*>(receiver)) return widget->CustomTextAnimation::paintXY(values...); if (auto* widget = dynamic_cast<VectorBaseRotationAnimation*>(receiver)) return widget->VectorBaseRotationAnimation::paintXY(values...); if (auto* widget = dynamic_cast<CaptionAnimationHelper*>(receiver)) return widget->CaptionAnimationHelper::paintXY(values...); if (auto* widget = dynamic_cast<CaptionIndexedAnimation*>(receiver)) return widget->CaptionIndexedAnimation::paintXY(values...); if (auto* widget = dynamic_cast<CompoundIndexedAnimation*>(receiver)) return widget->CompoundIndexedAnimation::paintXY(values...); if (auto* widget = dynamic_cast<ScrollBarAnimation*>(receiver)) return widget->ScrollBarAnimation::paintXY(values...); if (auto* widget = dynamic_cast<SimultaneousCompoundIndexedAnimation*>(receiver)) return widget->SimultaneousCompoundIndexedAnimation::paintXY(values...); if (auto* widget = dynamic_cast<SliderAnimation*>(receiver)) return widget->SliderAnimation::paintXY(values...); if (auto* widget = dynamic_cast<ImageAnimation*>(receiver)) return widget->ImageAnimation::paintXY(values...); if (auto* widget = dynamic_cast<ImageArrayAnimation*>(receiver)) return widget->ImageArrayAnimation::paintXY(values...); if (auto* widget = dynamic_cast<SpriteIndexedAnimation*>(receiver)) return widget->SpriteIndexedAnimation::paintXY(values...); if (auto* widget = dynamic_cast<TweenedImageAnimation*>(receiver)) return widget->TweenedImageAnimation::paintXY(values...); if (auto* widget = dynamic_cast<CustomTextBoxIndexedAnimation*>(receiver)) return widget->CustomTextBoxIndexedAnimation::paintXY(values...); if (auto* widget = dynamic_cast<TextAnimation*>(receiver)) return widget->TextAnimation::paintXY(values...); if (auto* widget = dynamic_cast<AdjustedCircleAnimation*>(receiver)) return widget->AdjustedCircleAnimation::paintXY(values...); if (auto* widget = dynamic_cast<ARectangleFilledAnimation*>(receiver)) return widget->ARectangleFilledAnimation::paintXY(values...); if (auto* widget = dynamic_cast<RectangleFilledAdjustedAnimation*>(receiver)) return widget->RectangleFilledAdjustedAnimation::paintXY(values...); if (auto* widget = dynamic_cast<VectorAnimation*>(receiver)) return widget->VectorAnimation::paintXY(values...); if (auto* widget = dynamic_cast<HealthBarTwodAnimation*>(receiver)) return widget->HealthBarTwodAnimation::paintXY(values...); if (auto* widget = dynamic_cast<CaptionAnimation*>(receiver)) return widget->CaptionAnimation::paintXY(values...); if (auto* widget = dynamic_cast<CaptionAnimationHelperBase*>(receiver)) return widget->CaptionAnimationHelperBase::paintXY(values...); if (auto* widget = dynamic_cast<CircleAnimation*>(receiver)) return widget->CircleAnimation::paintXY(values...); if (auto* widget = dynamic_cast<CircleFilledAnimation*>(receiver)) return widget->CircleFilledAnimation::paintXY(values...); if (auto* widget = dynamic_cast<LineAnimation*>(receiver)) return widget->LineAnimation::paintXY(values...); if (auto* widget = dynamic_cast<RectangleAdjustedAnimation*>(receiver)) return widget->RectangleAdjustedAnimation::paintXY(values...); if (auto* widget = dynamic_cast<RectangleAnimation*>(receiver)) return widget->RectangleAnimation::paintXY(values...); if (auto* widget = dynamic_cast<RectangleFilledAnimation*>(receiver)) return widget->RectangleFilledAnimation::paintXY(values...); if (auto* widget = dynamic_cast<GDPrimitiveDrawing*>(receiver)) return widget->GDPrimitiveDrawing::paintXY(values...); if (auto* widget = dynamic_cast<GDPrimitiveDrawingLinesOnly*>(receiver)) return widget->GDPrimitiveDrawingLinesOnly::paintXY(values...); if (auto* widget = dynamic_cast<GDRectOnlyPrimitiveDrawing*>(receiver)) return widget->GDRectOnlyPrimitiveDrawing::paintXY(values...); return receiver->paintXY(values...); }(this->colorAnimation, graphics, x, y));;
    

    int32_t size = this->pointList->size();;
    

    GPoint* point;;
    

    GPoint* nextPoint;;
    



        
                        for (
    int32_t index = 1;index < size; index += 2)
        {
point= dynamic_cast<GPoint*>(this->pointList->get(index -1));
    
nextPoint= dynamic_cast<GPoint*>(this->pointList->get(index));
    
this->linePathAnimation->paint(graphics, point, nextPoint, this->NULL_ALLBINARY_LAYER);
    
}

}


    auto GDPrimitiveDrawingLinesOnly::paintThreedXYZ(Graphics* graphics, int32_t x, int32_t y, int32_t z) -> void{
}




        #endif //ORG_ALLBINARY_GAME_LAYER_GDPRIMITIVEDRAWINGLINESONLY_CPP
