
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
        



        #ifndef ORG_ALLBINARY_ANIMATION_COMPOUND_SLIDERANIMATION_CPP
        #define ORG_ALLBINARY_ANIMATION_COMPOUND_SLIDERANIMATION_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/animation/compound/SliderAnimation.h"
        
#include <org/allbinary/game/layer/GDCustomGameLayer.h>
#include <org/allbinary/animation/image/AdjustedLeftToRightImageAnimation.h>
#include <org/allbinary/animation/image/AdjustedRightToLeftImageAnimation.h>
#include <org/allbinary/animation/image/sprite/AllBinaryAdjustedSpriteRotationAnimation.h>
#include <org/allbinary/graphics/form/ScrollCurrentSelectionForm.h>
#include <org/allbinary/animation/image/AdjustedImageBaseRotationAnimation.h>
#include <org/allbinary/animation/image/BottomToTopImageAnimation.h>
#include <org/allbinary/animation/image/LeftToRightImageAnimation.h>
#include <org/allbinary/animation/image/RightToLeftImageAnimation.h>
#include <org/allbinary/animation/image/sprite/AllBinarySpriteRotationAnimation.h>
#include <org/allbinary/animation/image/TopToBottomImageAnimation.h>
#include <org/allbinary/animation/NullRotationAnimation2.h>
#include <org/allbinary/animation/text/AdjustCustomTextAnimation.h>
#include <org/allbinary/animation/VectorRotationAnimation.h>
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
#include <org/allbinary/animation/TimedVectorAnimation.h>
#include <org/allbinary/animation/VectorBaseRotationAnimation.h>
#include <org/allbinary/graphics/form/item/SelectableTextItem.h>
#include <org/allbinary/graphics/form/PaintableForm.h>
#include <org/microemu/graphics/form/item/TextItem.h>
#include <org/allbinary/animation/caption/CaptionAnimationHelper.h>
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
#include <org/allbinary/animation/special/SpecialAnimation.h>
#include <org/allbinary/animation/text/CustomTextBoxIndexedAnimation.h>
#include <org/allbinary/animation/text/TextAnimation.h>
#include <org/allbinary/animation/vector/AdjustedCircleAnimation.h>
#include <org/allbinary/animation/vector/ARectangleFilledAnimation.h>
#include <org/allbinary/animation/vector/RectangleFilledAdjustedAnimation.h>
#include <org/allbinary/animation/VectorAnimation.h>
#include <org/allbinary/game/health/HealthBarTwodAnimation.h>
#include <org/allbinary/graphics/displayable/MyCanvas.h>
#include <org/microemu/graphics/form/item/CustomCustomItem.h>
#include <org/allbinary/animation/caption/CaptionAnimation.h>
#include <org/allbinary/animation/caption/CaptionAnimationHelperBase.h>
#include <org/allbinary/animation/vector/CircleAnimation.h>
#include <org/allbinary/animation/vector/CircleFilledAnimation.h>
#include <org/allbinary/animation/vector/LineAnimation.h>
#include <org/allbinary/animation/vector/RectangleAdjustedAnimation.h>
#include <org/allbinary/animation/vector/RectangleAnimation.h>
#include <org/allbinary/animation/vector/RectangleFilledAnimation.h>
#include <org/allbinary/game/layer/GDPrimitiveDrawing.h>
#include <org/allbinary/game/layer/GDPrimitiveDrawingLinesOnly.h>
#include <org/allbinary/game/layer/GDRectOnlyPrimitiveDrawing.h>
#include <org/allbinary/game/layer/TileLayerItem.h>
#include <org/allbinary/graphics/paint/StringLocationPaintable.h>
#include <org/allbinary/layer/AllBinaryLayer.h>
#include <org/microemu/util/RecordStoreImpl.h>

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Exception.h"
        
            #include "java/lang/Integer.h"
        
#include <javax/microedition/lcdui/Graphics.h>

      
#include <org/allbinary/J2MEUtil.h>

      
#include <org/allbinary/animation/Animation.h>

      
#include <org/allbinary/animation/AnimationBehavior.h>

      
#include <org/allbinary/animation/IndexedAnimation.h>

      
#include <org/allbinary/animation/text/CustomTextAnimation.h>

      
#include <org/allbinary/game/layer/SWTUtil.h>

      
#include <org/allbinary/logic/math/PrimitiveIntUtil.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        //Similar to ScollBar

SliderAnimation::SliderAnimation(std::vector<IndexedAnimation*> animationInterfaceArray, int32_t width, int32_t height, AnimationBehavior* animationBehavior) : IndexedAnimation(animationBehavior){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
this->animationInterfaceArray= animationInterfaceArray;
    
this->dx= ([](auto* receiver, auto&&... values) -> decltype(receiver->getDx(values...)) { if (auto* widget = dynamic_cast<AdjustCustomTextAnimation*>(receiver)) return widget->AdjustCustomTextAnimation::getDx(values...); if (auto* widget = dynamic_cast<AdjustedImageAnimation*>(receiver)) return widget->AdjustedImageAnimation::getDx(values...); if (auto* widget = dynamic_cast<AdjustedImageArrayAnimation*>(receiver)) return widget->AdjustedImageArrayAnimation::getDx(values...); return receiver->getDx(values...); }(this->animationInterfaceArray[3]));
    
this->width= width;
    
this->height= height;
    

    Animation* animation = this->animationInterfaceArray[4];;
    

                        if(SWTUtil::isSWT)
                        
                                    {
                                    
    int32_t h = this->dxhack();;
    
([](auto* receiver, auto&&... values) -> decltype(receiver->setDy(values...)) { if (auto* widget = dynamic_cast<AdjustCustomTextAnimation*>(receiver)) return widget->AdjustCustomTextAnimation::setDy(values...); if (auto* widget = dynamic_cast<AdjustedImageAnimation*>(receiver)) return widget->AdjustedImageAnimation::setDy(values...); if (auto* widget = dynamic_cast<AdjustedImageArrayAnimation*>(receiver)) return widget->AdjustedImageArrayAnimation::setDy(values...); return receiver->setDy(values...); }(animation,  -h /3 *2));;
    

                                    }
                                
                        else {
                            
    int32_t h = this->dxhack();;
    
([](auto* receiver, auto&&... values) -> decltype(receiver->setDy(values...)) { if (auto* widget = dynamic_cast<AdjustCustomTextAnimation*>(receiver)) return widget->AdjustCustomTextAnimation::setDy(values...); if (auto* widget = dynamic_cast<AdjustedImageAnimation*>(receiver)) return widget->AdjustedImageAnimation::setDy(values...); if (auto* widget = dynamic_cast<AdjustedImageArrayAnimation*>(receiver)) return widget->AdjustedImageArrayAnimation::setDy(values...); return receiver->setDy(values...); }(animation,  -h +(h /10)));;
    

                        }
                            
}


    auto SliderAnimation::dxhack() -> int32_t{

                        if(J2MEUtil::isHTML())
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->height *2 /3;

                                    }
                                
                        else {
                            


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->height;

                        }
                            
}


    auto SliderAnimation::setFrame(int32_t frameIndex) -> void{



        
                        for (
    int32_t index = static_cast<int32_t>(this->animationInterfaceArray.size());--index >= 0; )
        {
([](auto* receiver, auto&&... values) -> decltype(receiver->setFrame(values...)) { if (auto* widget = dynamic_cast<BottomToTopImageAnimation*>(receiver)) return widget->BottomToTopImageAnimation::setFrame(values...); if (auto* widget = dynamic_cast<LeftToRightImageAnimation*>(receiver)) return widget->LeftToRightImageAnimation::setFrame(values...); if (auto* widget = dynamic_cast<RightToLeftImageAnimation*>(receiver)) return widget->RightToLeftImageAnimation::setFrame(values...); if (auto* widget = dynamic_cast<AllBinarySpriteRotationAnimation*>(receiver)) return widget->AllBinarySpriteRotationAnimation::setFrame(values...); if (auto* widget = dynamic_cast<TopToBottomImageAnimation*>(receiver)) return widget->TopToBottomImageAnimation::setFrame(values...); if (auto* widget = dynamic_cast<VectorRotationAnimation*>(receiver)) return widget->VectorRotationAnimation::setFrame(values...); if (auto* widget = dynamic_cast<AutoCompoundRotationAnimation*>(receiver)) return widget->AutoCompoundRotationAnimation::setFrame(values...); if (auto* widget = dynamic_cast<CompoundRotationAnimation*>(receiver)) return widget->CompoundRotationAnimation::setFrame(values...); if (auto* widget = dynamic_cast<SimultaneousCompoundRotationAnimation*>(receiver)) return widget->SimultaneousCompoundRotationAnimation::setFrame(values...); if (auto* widget = dynamic_cast<ImageArrayBaseRotationAnimation*>(receiver)) return widget->ImageArrayBaseRotationAnimation::setFrame(values...); if (auto* widget = dynamic_cast<ImageSegmentAnimation*>(receiver)) return widget->ImageSegmentAnimation::setFrame(values...); if (auto* widget = dynamic_cast<HackRotationSpriteIndexedAnimation*>(receiver)) return widget->HackRotationSpriteIndexedAnimation::setFrame(values...); if (auto* widget = dynamic_cast<TitleAnimation*>(receiver)) return widget->TitleAnimation::setFrame(values...); if (auto* widget = dynamic_cast<VectorBaseRotationAnimation*>(receiver)) return widget->VectorBaseRotationAnimation::setFrame(values...); if (auto* widget = dynamic_cast<CaptionIndexedAnimation*>(receiver)) return widget->CaptionIndexedAnimation::setFrame(values...); if (auto* widget = dynamic_cast<CompoundIndexedAnimation*>(receiver)) return widget->CompoundIndexedAnimation::setFrame(values...); if (auto* widget = dynamic_cast<ScrollBarAnimation*>(receiver)) return widget->ScrollBarAnimation::setFrame(values...); if (auto* widget = dynamic_cast<SimultaneousCompoundIndexedAnimation*>(receiver)) return widget->SimultaneousCompoundIndexedAnimation::setFrame(values...); if (auto* widget = dynamic_cast<SliderAnimation*>(receiver)) return widget->SliderAnimation::setFrame(values...); if (auto* widget = dynamic_cast<ImageAnimation*>(receiver)) return widget->ImageAnimation::setFrame(values...); if (auto* widget = dynamic_cast<ImageArrayAnimation*>(receiver)) return widget->ImageArrayAnimation::setFrame(values...); if (auto* widget = dynamic_cast<SpriteIndexedAnimation*>(receiver)) return widget->SpriteIndexedAnimation::setFrame(values...); if (auto* widget = dynamic_cast<TweenedImageAnimation*>(receiver)) return widget->TweenedImageAnimation::setFrame(values...); if (auto* widget = dynamic_cast<RotationAnimation*>(receiver)) return widget->RotationAnimation::setFrame(values...); if (auto* widget = dynamic_cast<VectorAnimation*>(receiver)) return widget->VectorAnimation::setFrame(values...); return receiver->setFrame(values...); }(this->animationInterfaceArray[index], frameIndex));;
    
}

}


    auto SliderAnimation::getFrame() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ([](auto* receiver, auto&&... values) -> decltype(receiver->getFrame(values...)) { if (auto* widget = dynamic_cast<AutoCompoundRotationAnimation*>(receiver)) return widget->AutoCompoundRotationAnimation::getFrame(values...); if (auto* widget = dynamic_cast<CompoundRotationAnimation*>(receiver)) return widget->CompoundRotationAnimation::getFrame(values...); if (auto* widget = dynamic_cast<SimultaneousCompoundRotationAnimation*>(receiver)) return widget->SimultaneousCompoundRotationAnimation::getFrame(values...); if (auto* widget = dynamic_cast<ImageSegmentAnimation*>(receiver)) return widget->ImageSegmentAnimation::getFrame(values...); if (auto* widget = dynamic_cast<HackRotationSpriteIndexedAnimation*>(receiver)) return widget->HackRotationSpriteIndexedAnimation::getFrame(values...); if (auto* widget = dynamic_cast<TitleAnimation*>(receiver)) return widget->TitleAnimation::getFrame(values...); if (auto* widget = dynamic_cast<VectorBaseRotationAnimation*>(receiver)) return widget->VectorBaseRotationAnimation::getFrame(values...); if (auto* widget = dynamic_cast<CaptionIndexedAnimation*>(receiver)) return widget->CaptionIndexedAnimation::getFrame(values...); if (auto* widget = dynamic_cast<CompoundIndexedAnimation*>(receiver)) return widget->CompoundIndexedAnimation::getFrame(values...); if (auto* widget = dynamic_cast<ScrollBarAnimation*>(receiver)) return widget->ScrollBarAnimation::getFrame(values...); if (auto* widget = dynamic_cast<SimultaneousCompoundIndexedAnimation*>(receiver)) return widget->SimultaneousCompoundIndexedAnimation::getFrame(values...); if (auto* widget = dynamic_cast<SliderAnimation*>(receiver)) return widget->SliderAnimation::getFrame(values...); if (auto* widget = dynamic_cast<ImageAnimation*>(receiver)) return widget->ImageAnimation::getFrame(values...); if (auto* widget = dynamic_cast<ImageArrayAnimation*>(receiver)) return widget->ImageArrayAnimation::getFrame(values...); if (auto* widget = dynamic_cast<SpriteIndexedAnimation*>(receiver)) return widget->SpriteIndexedAnimation::getFrame(values...); if (auto* widget = dynamic_cast<TweenedImageAnimation*>(receiver)) return widget->TweenedImageAnimation::getFrame(values...); if (auto* widget = dynamic_cast<RotationAnimation*>(receiver)) return widget->RotationAnimation::getFrame(values...); if (auto* widget = dynamic_cast<VectorAnimation*>(receiver)) return widget->VectorAnimation::getFrame(values...); return receiver->getFrame(values...); }(this->animationInterfaceArray[0]));;
}


    auto SliderAnimation::getSize() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ([](auto* receiver, auto&&... values) -> decltype(receiver->getSize(values...)) { if (auto* widget = dynamic_cast<AutoCompoundRotationAnimation*>(receiver)) return widget->AutoCompoundRotationAnimation::getSize(values...); if (auto* widget = dynamic_cast<CompoundRotationAnimation*>(receiver)) return widget->CompoundRotationAnimation::getSize(values...); if (auto* widget = dynamic_cast<SimultaneousCompoundRotationAnimation*>(receiver)) return widget->SimultaneousCompoundRotationAnimation::getSize(values...); if (auto* widget = dynamic_cast<ImageSegmentAnimation*>(receiver)) return widget->ImageSegmentAnimation::getSize(values...); if (auto* widget = dynamic_cast<HackRotationSpriteIndexedAnimation*>(receiver)) return widget->HackRotationSpriteIndexedAnimation::getSize(values...); if (auto* widget = dynamic_cast<TitleAnimation*>(receiver)) return widget->TitleAnimation::getSize(values...); if (auto* widget = dynamic_cast<VectorBaseRotationAnimation*>(receiver)) return widget->VectorBaseRotationAnimation::getSize(values...); if (auto* widget = dynamic_cast<CaptionIndexedAnimation*>(receiver)) return widget->CaptionIndexedAnimation::getSize(values...); if (auto* widget = dynamic_cast<CompoundIndexedAnimation*>(receiver)) return widget->CompoundIndexedAnimation::getSize(values...); if (auto* widget = dynamic_cast<ScrollBarAnimation*>(receiver)) return widget->ScrollBarAnimation::getSize(values...); if (auto* widget = dynamic_cast<SimultaneousCompoundIndexedAnimation*>(receiver)) return widget->SimultaneousCompoundIndexedAnimation::getSize(values...); if (auto* widget = dynamic_cast<SliderAnimation*>(receiver)) return widget->SliderAnimation::getSize(values...); if (auto* widget = dynamic_cast<ImageAnimation*>(receiver)) return widget->ImageAnimation::getSize(values...); if (auto* widget = dynamic_cast<ImageArrayAnimation*>(receiver)) return widget->ImageArrayAnimation::getSize(values...); if (auto* widget = dynamic_cast<SpriteIndexedAnimation*>(receiver)) return widget->SpriteIndexedAnimation::getSize(values...); if (auto* widget = dynamic_cast<TweenedImageAnimation*>(receiver)) return widget->TweenedImageAnimation::getSize(values...); if (auto* widget = dynamic_cast<RotationAnimation*>(receiver)) return widget->RotationAnimation::getSize(values...); if (auto* widget = dynamic_cast<VectorAnimation*>(receiver)) return widget->VectorAnimation::getSize(values...); return receiver->getSize(values...); }(this->animationInterfaceArray[0]));;
}


    auto SliderAnimation::previousFrame() -> void{



        
                        for (
    int32_t index = static_cast<int32_t>(this->animationInterfaceArray.size());--index >= 0; )
        {
([](auto* receiver, auto&&... values) -> decltype(receiver->previousFrame(values...)) { if (auto* widget = dynamic_cast<BottomToTopImageAnimation*>(receiver)) return widget->BottomToTopImageAnimation::previousFrame(values...); if (auto* widget = dynamic_cast<LeftToRightImageAnimation*>(receiver)) return widget->LeftToRightImageAnimation::previousFrame(values...); if (auto* widget = dynamic_cast<RightToLeftImageAnimation*>(receiver)) return widget->RightToLeftImageAnimation::previousFrame(values...); if (auto* widget = dynamic_cast<TopToBottomImageAnimation*>(receiver)) return widget->TopToBottomImageAnimation::previousFrame(values...); if (auto* widget = dynamic_cast<AutoCompoundRotationAnimation*>(receiver)) return widget->AutoCompoundRotationAnimation::previousFrame(values...); if (auto* widget = dynamic_cast<CompoundRotationAnimation*>(receiver)) return widget->CompoundRotationAnimation::previousFrame(values...); if (auto* widget = dynamic_cast<SimultaneousCompoundRotationAnimation*>(receiver)) return widget->SimultaneousCompoundRotationAnimation::previousFrame(values...); if (auto* widget = dynamic_cast<ImageSegmentAnimation*>(receiver)) return widget->ImageSegmentAnimation::previousFrame(values...); if (auto* widget = dynamic_cast<TitleAnimation*>(receiver)) return widget->TitleAnimation::previousFrame(values...); if (auto* widget = dynamic_cast<VectorBaseRotationAnimation*>(receiver)) return widget->VectorBaseRotationAnimation::previousFrame(values...); if (auto* widget = dynamic_cast<CaptionIndexedAnimation*>(receiver)) return widget->CaptionIndexedAnimation::previousFrame(values...); if (auto* widget = dynamic_cast<CompoundIndexedAnimation*>(receiver)) return widget->CompoundIndexedAnimation::previousFrame(values...); if (auto* widget = dynamic_cast<ScrollBarAnimation*>(receiver)) return widget->ScrollBarAnimation::previousFrame(values...); if (auto* widget = dynamic_cast<SimultaneousCompoundIndexedAnimation*>(receiver)) return widget->SimultaneousCompoundIndexedAnimation::previousFrame(values...); if (auto* widget = dynamic_cast<SliderAnimation*>(receiver)) return widget->SliderAnimation::previousFrame(values...); if (auto* widget = dynamic_cast<ImageAnimation*>(receiver)) return widget->ImageAnimation::previousFrame(values...); if (auto* widget = dynamic_cast<ImageArrayAnimation*>(receiver)) return widget->ImageArrayAnimation::previousFrame(values...); if (auto* widget = dynamic_cast<SpriteIndexedAnimation*>(receiver)) return widget->SpriteIndexedAnimation::previousFrame(values...); if (auto* widget = dynamic_cast<TweenedImageAnimation*>(receiver)) return widget->TweenedImageAnimation::previousFrame(values...); if (auto* widget = dynamic_cast<VectorAnimation*>(receiver)) return widget->VectorAnimation::previousFrame(values...); return receiver->previousFrame(values...); }(this->animationInterfaceArray[index]));;
    
}

}


    auto SliderAnimation::setSequence(std::vector<int32_t> sequence) -> void{
}


    auto SliderAnimation::getSequence() -> std::vector<int32_t>{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return PrimitiveIntUtil::getArrayInstance();;
}


                //@Throws(Exception.constructor)
            
    auto SliderAnimation::nextFrame() -> void{



        
                        for (
    int32_t index = static_cast<int32_t>(this->animationInterfaceArray.size());--index >= 0; )
        {
([](auto* receiver, auto&&... values) -> decltype(receiver->nextFrame(values...)) { if (auto* widget = dynamic_cast<BottomToTopImageAnimation*>(receiver)) return widget->BottomToTopImageAnimation::nextFrame(values...); if (auto* widget = dynamic_cast<LeftToRightImageAnimation*>(receiver)) return widget->LeftToRightImageAnimation::nextFrame(values...); if (auto* widget = dynamic_cast<RightToLeftImageAnimation*>(receiver)) return widget->RightToLeftImageAnimation::nextFrame(values...); if (auto* widget = dynamic_cast<TopToBottomImageAnimation*>(receiver)) return widget->TopToBottomImageAnimation::nextFrame(values...); if (auto* widget = dynamic_cast<AutoCompoundRotationAnimation*>(receiver)) return widget->AutoCompoundRotationAnimation::nextFrame(values...); if (auto* widget = dynamic_cast<CompoundRotationAnimation*>(receiver)) return widget->CompoundRotationAnimation::nextFrame(values...); if (auto* widget = dynamic_cast<SimultaneousCompoundRotationAnimation*>(receiver)) return widget->SimultaneousCompoundRotationAnimation::nextFrame(values...); if (auto* widget = dynamic_cast<ImageArraySpecialAnimation*>(receiver)) return widget->ImageArraySpecialAnimation::nextFrame(values...); if (auto* widget = dynamic_cast<ImageSegmentAnimation*>(receiver)) return widget->ImageSegmentAnimation::nextFrame(values...); if (auto* widget = dynamic_cast<TitleAnimation*>(receiver)) return widget->TitleAnimation::nextFrame(values...); if (auto* widget = dynamic_cast<TimedVectorAnimation*>(receiver)) return widget->TimedVectorAnimation::nextFrame(values...); if (auto* widget = dynamic_cast<VectorBaseRotationAnimation*>(receiver)) return widget->VectorBaseRotationAnimation::nextFrame(values...); if (auto* widget = dynamic_cast<CaptionIndexedAnimation*>(receiver)) return widget->CaptionIndexedAnimation::nextFrame(values...); if (auto* widget = dynamic_cast<CompoundIndexedAnimation*>(receiver)) return widget->CompoundIndexedAnimation::nextFrame(values...); if (auto* widget = dynamic_cast<ScrollBarAnimation*>(receiver)) return widget->ScrollBarAnimation::nextFrame(values...); if (auto* widget = dynamic_cast<SimultaneousCompoundIndexedAnimation*>(receiver)) return widget->SimultaneousCompoundIndexedAnimation::nextFrame(values...); if (auto* widget = dynamic_cast<SliderAnimation*>(receiver)) return widget->SliderAnimation::nextFrame(values...); if (auto* widget = dynamic_cast<ImageAnimation*>(receiver)) return widget->ImageAnimation::nextFrame(values...); if (auto* widget = dynamic_cast<ImageArrayAnimation*>(receiver)) return widget->ImageArrayAnimation::nextFrame(values...); if (auto* widget = dynamic_cast<SpriteIndexedAnimation*>(receiver)) return widget->SpriteIndexedAnimation::nextFrame(values...); if (auto* widget = dynamic_cast<TweenedImageAnimation*>(receiver)) return widget->TweenedImageAnimation::nextFrame(values...); if (auto* widget = dynamic_cast<SpecialAnimation*>(receiver)) return widget->SpecialAnimation::nextFrame(values...); if (auto* widget = dynamic_cast<TextAnimation*>(receiver)) return widget->TextAnimation::nextFrame(values...); if (auto* widget = dynamic_cast<VectorAnimation*>(receiver)) return widget->VectorAnimation::nextFrame(values...); return receiver->nextFrame(values...); }(this->animationInterfaceArray[index]));;
    
}

}


    auto SliderAnimation::paintXY(Graphics* graphics, int32_t x, int32_t y) -> void{

    int32_t size = static_cast<int32_t>(this->animationInterfaceArray.size());;
    



        
                        for (
    int32_t index = 0;index < size; index++)
        {
([](auto* receiver, auto&&... values) -> decltype(receiver->paintXY(values...)) { if (auto* widget = dynamic_cast<AdjustedLeftToRightImageAnimation*>(receiver)) return widget->AdjustedLeftToRightImageAnimation::paintXY(values...); if (auto* widget = dynamic_cast<AdjustedRightToLeftImageAnimation*>(receiver)) return widget->AdjustedRightToLeftImageAnimation::paintXY(values...); if (auto* widget = dynamic_cast<AllBinaryAdjustedSpriteRotationAnimation*>(receiver)) return widget->AllBinaryAdjustedSpriteRotationAnimation::paintXY(values...); if (auto* widget = dynamic_cast<AdjustedImageBaseRotationAnimation*>(receiver)) return widget->AdjustedImageBaseRotationAnimation::paintXY(values...); if (auto* widget = dynamic_cast<BottomToTopImageAnimation*>(receiver)) return widget->BottomToTopImageAnimation::paintXY(values...); if (auto* widget = dynamic_cast<LeftToRightImageAnimation*>(receiver)) return widget->LeftToRightImageAnimation::paintXY(values...); if (auto* widget = dynamic_cast<RightToLeftImageAnimation*>(receiver)) return widget->RightToLeftImageAnimation::paintXY(values...); if (auto* widget = dynamic_cast<TopToBottomImageAnimation*>(receiver)) return widget->TopToBottomImageAnimation::paintXY(values...); if (auto* widget = dynamic_cast<NullRotationAnimation2*>(receiver)) return widget->NullRotationAnimation2::paintXY(values...); if (auto* widget = dynamic_cast<AdjustCustomTextAnimation*>(receiver)) return widget->AdjustCustomTextAnimation::paintXY(values...); if (auto* widget = dynamic_cast<AdjustedVectorAnimation*>(receiver)) return widget->AdjustedVectorAnimation::paintXY(values...); if (auto* widget = dynamic_cast<ColorLessVectorAnimation*>(receiver)) return widget->ColorLessVectorAnimation::paintXY(values...); if (auto* widget = dynamic_cast<AutoCompoundRotationAnimation*>(receiver)) return widget->AutoCompoundRotationAnimation::paintXY(values...); if (auto* widget = dynamic_cast<CompoundRotationAnimation*>(receiver)) return widget->CompoundRotationAnimation::paintXY(values...); if (auto* widget = dynamic_cast<SimultaneousCompoundRotationAnimation*>(receiver)) return widget->SimultaneousCompoundRotationAnimation::paintXY(values...); if (auto* widget = dynamic_cast<AdjustedImageAnimation*>(receiver)) return widget->AdjustedImageAnimation::paintXY(values...); if (auto* widget = dynamic_cast<AdjustedImageArrayAnimation*>(receiver)) return widget->AdjustedImageArrayAnimation::paintXY(values...); if (auto* widget = dynamic_cast<ImageArrayBaseRotationAnimation*>(receiver)) return widget->ImageArrayBaseRotationAnimation::paintXY(values...); if (auto* widget = dynamic_cast<ImageArraySpecialAnimation*>(receiver)) return widget->ImageArraySpecialAnimation::paintXY(values...); if (auto* widget = dynamic_cast<ImageBaseRotationAnimation*>(receiver)) return widget->ImageBaseRotationAnimation::paintXY(values...); if (auto* widget = dynamic_cast<ImageSegmentAnimation*>(receiver)) return widget->ImageSegmentAnimation::paintXY(values...); if (auto* widget = dynamic_cast<AdjustedSpriteIndexedAnimation*>(receiver)) return widget->AdjustedSpriteIndexedAnimation::paintXY(values...); if (auto* widget = dynamic_cast<HackRotationSpriteIndexedAnimation*>(receiver)) return widget->HackRotationSpriteIndexedAnimation::paintXY(values...); if (auto* widget = dynamic_cast<NullIndexedAnimationInner*>(receiver)) return widget->NullIndexedAnimationInner::paintXY(values...); if (auto* widget = dynamic_cast<TitleAnimation*>(receiver)) return widget->TitleAnimation::paintXY(values...); if (auto* widget = dynamic_cast<CustomTextAnimation*>(receiver)) return widget->CustomTextAnimation::paintXY(values...); if (auto* widget = dynamic_cast<VectorBaseRotationAnimation*>(receiver)) return widget->VectorBaseRotationAnimation::paintXY(values...); if (auto* widget = dynamic_cast<CaptionIndexedAnimation*>(receiver)) return widget->CaptionIndexedAnimation::paintXY(values...); if (auto* widget = dynamic_cast<CompoundIndexedAnimation*>(receiver)) return widget->CompoundIndexedAnimation::paintXY(values...); if (auto* widget = dynamic_cast<ScrollBarAnimation*>(receiver)) return widget->ScrollBarAnimation::paintXY(values...); if (auto* widget = dynamic_cast<SimultaneousCompoundIndexedAnimation*>(receiver)) return widget->SimultaneousCompoundIndexedAnimation::paintXY(values...); if (auto* widget = dynamic_cast<SliderAnimation*>(receiver)) return widget->SliderAnimation::paintXY(values...); if (auto* widget = dynamic_cast<ImageAnimation*>(receiver)) return widget->ImageAnimation::paintXY(values...); if (auto* widget = dynamic_cast<ImageArrayAnimation*>(receiver)) return widget->ImageArrayAnimation::paintXY(values...); if (auto* widget = dynamic_cast<SpriteIndexedAnimation*>(receiver)) return widget->SpriteIndexedAnimation::paintXY(values...); if (auto* widget = dynamic_cast<TweenedImageAnimation*>(receiver)) return widget->TweenedImageAnimation::paintXY(values...); if (auto* widget = dynamic_cast<CustomTextBoxIndexedAnimation*>(receiver)) return widget->CustomTextBoxIndexedAnimation::paintXY(values...); if (auto* widget = dynamic_cast<TextAnimation*>(receiver)) return widget->TextAnimation::paintXY(values...); if (auto* widget = dynamic_cast<VectorAnimation*>(receiver)) return widget->VectorAnimation::paintXY(values...); return receiver->paintXY(values...); }(this->animationInterfaceArray[index], graphics, x, y));;
    
}

}


    auto SliderAnimation::paintThreedXYZ(Graphics* graphics, int32_t x, int32_t y, int32_t z) -> void{

    int32_t size = static_cast<int32_t>(this->animationInterfaceArray.size());;
    



        
                        for (
    int32_t index = 0;index < size; index++)
        {
([](auto* receiver, auto&&... values) -> decltype(receiver->paintThreedXYZ(values...)) { if (auto* widget = dynamic_cast<AutoCompoundRotationAnimation*>(receiver)) return widget->AutoCompoundRotationAnimation::paintThreedXYZ(values...); if (auto* widget = dynamic_cast<CompoundRotationAnimation*>(receiver)) return widget->CompoundRotationAnimation::paintThreedXYZ(values...); if (auto* widget = dynamic_cast<SimultaneousCompoundRotationAnimation*>(receiver)) return widget->SimultaneousCompoundRotationAnimation::paintThreedXYZ(values...); if (auto* widget = dynamic_cast<CaptionIndexedAnimation*>(receiver)) return widget->CaptionIndexedAnimation::paintThreedXYZ(values...); if (auto* widget = dynamic_cast<CompoundIndexedAnimation*>(receiver)) return widget->CompoundIndexedAnimation::paintThreedXYZ(values...); if (auto* widget = dynamic_cast<ScrollBarAnimation*>(receiver)) return widget->ScrollBarAnimation::paintThreedXYZ(values...); if (auto* widget = dynamic_cast<SimultaneousCompoundIndexedAnimation*>(receiver)) return widget->SimultaneousCompoundIndexedAnimation::paintThreedXYZ(values...); if (auto* widget = dynamic_cast<SliderAnimation*>(receiver)) return widget->SliderAnimation::paintThreedXYZ(values...); if (auto* widget = dynamic_cast<CustomTextBoxIndexedAnimation*>(receiver)) return widget->CustomTextBoxIndexedAnimation::paintThreedXYZ(values...); return receiver->paintThreedXYZ(values...); }(this->animationInterfaceArray[index], graphics, x, y, z));;
    
}

}


    auto SliderAnimation::getAnimationInterfaceArray() -> std::vector<IndexedAnimation*>&{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->animationInterfaceArray;
}


    auto SliderAnimation::setAnimationInterfaceArray(std::vector<IndexedAnimation*> animationInterfaceArray) -> void{
this->animationInterfaceArray= animationInterfaceArray;
    
}


    auto SliderAnimation::setValue(int32_t value) -> void{

                        if(value >= 0 && value < 101)
                        
                                    {
                                    this->value= value;
    

    int32_t newDx = this->dx +(value *this->width /100);;
    
([](auto* receiver, auto&&... values) -> decltype(receiver->setDx(values...)) { if (auto* widget = dynamic_cast<AdjustCustomTextAnimation*>(receiver)) return widget->AdjustCustomTextAnimation::setDx(values...); if (auto* widget = dynamic_cast<AdjustedImageAnimation*>(receiver)) return widget->AdjustedImageAnimation::setDx(values...); if (auto* widget = dynamic_cast<AdjustedImageArrayAnimation*>(receiver)) return widget->AdjustedImageArrayAnimation::setDx(values...); return receiver->setDx(values...); }(this->animationInterfaceArray[3], newDx));;
    

    CustomTextAnimation* customTextAnimation = (dynamic_cast<CustomTextAnimation*>(this->animationInterfaceArray[4]));;
    
customTextAnimation->setText(std::to_string(this->value));
    
([](auto* receiver, auto&&... values) -> decltype(receiver->setDx(values...)) { if (auto* widget = dynamic_cast<AdjustCustomTextAnimation*>(receiver)) return widget->AdjustCustomTextAnimation::setDx(values...); return receiver->setDx(values...); }(customTextAnimation, newDx +(this->getThumbWidth() /2) -(customTextAnimation->getWidth() /2)));;
    

                                    }
                                
}


    auto SliderAnimation::setValue2(int32_t thumbX) -> void{

    int32_t usedThumbX = thumbX;;
    

    int32_t maxX = this->width;;
    

                        if(thumbX >= this->dx && thumbX < this->dx +this->width)
                        
                                    {
                                    
                                    }
                                
                             else 
                        if(thumbX < 0)
                        
                                    {
                                    usedThumbX= 0;
    

                                    }
                                
                             else 
                        if(thumbX > maxX)
                        
                                    {
                                    usedThumbX= maxX;
    

                                    }
                                

    int32_t value = (100 *usedThumbX /this->width);;
    

                        if(value > 100)
                        
                                    {
                                    value= 100;
    

                                    }
                                
this->setValue(value);
    
}


    auto SliderAnimation::getThumbDx() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ([](auto* receiver, auto&&... values) -> decltype(receiver->getDx(values...)) { if (auto* widget = dynamic_cast<AdjustCustomTextAnimation*>(receiver)) return widget->AdjustCustomTextAnimation::getDx(values...); if (auto* widget = dynamic_cast<AdjustedImageAnimation*>(receiver)) return widget->AdjustedImageAnimation::getDx(values...); if (auto* widget = dynamic_cast<AdjustedImageArrayAnimation*>(receiver)) return widget->AdjustedImageArrayAnimation::getDx(values...); return receiver->getDx(values...); }(this->animationInterfaceArray[3]));;
}


    auto SliderAnimation::getThumbWidth() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ([](auto* receiver, auto&&... values) -> decltype(receiver->getWidth(values...)) { if (auto* widget = dynamic_cast<ImageBaseRotationAnimation*>(receiver)) return widget->ImageBaseRotationAnimation::getWidth(values...); if (auto* widget = dynamic_cast<CustomTextAnimation*>(receiver)) return widget->CustomTextAnimation::getWidth(values...); if (auto* widget = dynamic_cast<CustomTextBoxIndexedAnimation*>(receiver)) return widget->CustomTextBoxIndexedAnimation::getWidth(values...); return receiver->getWidth(values...); }(this->animationInterfaceArray[3]));;
}


    auto SliderAnimation::getValue() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->value;
}


    auto SliderAnimation::setFocus(bool hasFocus) -> void{
this->hasFocus= hasFocus;
    
}




        #endif //ORG_ALLBINARY_ANIMATION_COMPOUND_SLIDERANIMATION_CPP
