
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_GDRECTONLYPRIMITIVEDRAWING_CPP
        #define ORG_ALLBINARY_GAME_LAYER_GDRECTONLYPRIMITIVEDRAWING_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layer/GDRectOnlyPrimitiveDrawing.h"
        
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
#include <org/allbinary/game/displayable/canvas/StartIntermissionPaintable.h>
#include <org/allbinary/game/health/HealthBarTwodAnimation.h>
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
#include <org/allbinary/graphics/paint/SimpleTextPaintable.h>
#include <org/allbinary/graphics/paint/StringLocationPaintable.h>
#include <org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h>

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
#include <javax/microedition/lcdui/Graphics.h>

      
#include <org/allbinary/animation/Animation.h>

      
#include <org/allbinary/animation/vector/ARectangleFilledAnimation.h>

      
#include <org/allbinary/graphics/color/BasicColor.h>

      
#include <org/allbinary/logic/communication/log/LogUtil.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        

GDRectOnlyPrimitiveDrawing::GDRectOnlyPrimitiveDrawing() : logUtil(LogUtil::getInstance()), rectangleFilledAnimation(new ARectangleFilledAnimation()) {
        }
        
    auto GDRectOnlyPrimitiveDrawing::nextFrame() -> void{
}


    auto GDRectOnlyPrimitiveDrawing::addFillColor(BasicColor* basicColor) -> void{
this->rectangleFilledAnimation->setBasicColorP(basicColor);
    
}


    auto GDRectOnlyPrimitiveDrawing::addFillRectangle(int32_t x, int32_t y, int32_t x2, int32_t y2) -> void{
this->rectangleFilledAnimation->x= x;
    
this->rectangleFilledAnimation->y= y;
    
this->rectangleFilledAnimation->setWidth(x2 -x);
    
this->rectangleFilledAnimation->setHeight(y2 -y);
    
}


    auto GDRectOnlyPrimitiveDrawing::paintXY(Graphics* graphics, int32_t x, int32_t y) -> void{
this->rectangleFilledAnimation->paintXY(graphics, this->x, this->y);
    
}


    auto GDRectOnlyPrimitiveDrawing::paintThreedXYZ(Graphics* graphics, int32_t x, int32_t y, int32_t z) -> void{
}




        #endif //ORG_ALLBINARY_GAME_LAYER_GDRECTONLYPRIMITIVEDRAWING_CPP
