/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
 *  
 * By agreeing to this license you and any business entity you represent are 
 * legally bound to the AllBinary Open License Version 1 legal agreement. 
 *  
 * You may obtain the AllBinary Open License Version 1 legal agreement from 
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
 *  
 * Created By: Travis Berthelot 
 *   
 */
// Generated Code Do Not Modify
// package org.allbinary.game.layer

class GDPrimitiveDrawingAnimationFactory : JObjectBase, AnimationInterfaceFactoryInterface, ProceduralAnimationInterfaceFactoryInterface
{
    bool clearBetweenFrames_GDPrimitiveDrawingAnimationFactory;
    bool absolute_GDPrimitiveDrawingAnimationFactory;
    bool filled_GDPrimitiveDrawingAnimationFactory;
    int outlineSize_GDPrimitiveDrawingAnimationFactory;
    int outlineColor_GDPrimitiveDrawingAnimationFactory;
    int fillColor_GDPrimitiveDrawingAnimationFactory;
    

    GDPrimitiveDrawingAnimationFactory@ jinit_GDPrimitiveDrawingAnimationFactory()
    {
        this.jinit_GDPrimitiveDrawingAnimationFactory(false, true, 1, 0, int(0xffffff));
        return this;
    }
    

    GDPrimitiveDrawingAnimationFactory@ jinit_GDPrimitiveDrawingAnimationFactory(bool absolute, bool filled, int outlineSize, int outlineColor, int fillColor)
    {
        this.jinit_GDPrimitiveDrawingAnimationFactory(absolute, filled, outlineSize, outlineColor, fillColor, true);
        return this;
    }
    

    GDPrimitiveDrawingAnimationFactory@ jinit_GDPrimitiveDrawingAnimationFactory(bool absolute, bool filled, int outlineSize, int outlineColor, int fillColor, bool clearBetweenFrames)
    {
        this.clearBetweenFrames_GDPrimitiveDrawingAnimationFactory = clearBetweenFrames;
        this.absolute_GDPrimitiveDrawingAnimationFactory = absolute;
        this.filled_GDPrimitiveDrawingAnimationFactory = filled;
        this.outlineSize_GDPrimitiveDrawingAnimationFactory = Math::max(0, outlineSize);
        this.outlineColor_GDPrimitiveDrawingAnimationFactory = outlineColor;
        this.fillColor_GDPrimitiveDrawingAnimationFactory = fillColor;
        return this;
    }
    

    GDPrimitiveDrawing@ drawing()
    {
        GDPrimitiveDrawing@ drawing = GDPrimitiveDrawing().jinit_GDPrimitiveDrawing();
        drawing.clearBetweenFrames = this.clearBetweenFrames_GDPrimitiveDrawingAnimationFactory;
        drawing.absolute = this.absolute_GDPrimitiveDrawingAnimationFactory;
        drawing.filled = this.filled_GDPrimitiveDrawingAnimationFactory;
        drawing.outlineSize = this.outlineSize_GDPrimitiveDrawingAnimationFactory;
        drawing.color(false, this.outlineColor_GDPrimitiveDrawingAnimationFactory);
        drawing.color(true, this.fillColor_GDPrimitiveDrawingAnimationFactory);
        return drawing;
    }
    

    Animation@ getInstance(int instanceId)
    {
        return this.drawing();
    }
    

    Animation@ getInstanceAnimation(Animation@ animationInterface)
    {
        return this.drawing();
    }
    

    void setInitialScale(ScaleProperties@ scaleProperties)
    {
    }
}

