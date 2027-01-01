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

using System;
using System.Linq;
using Animation = org.allbinary.animation.Animation;
using AnimationInterfaceFactoryInterface = org.allbinary.animation.AnimationInterfaceFactoryInterface;
using ProceduralAnimationInterfaceFactoryInterface = org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface;
using ScaleProperties = org.allbinary.media.ScaleProperties;

namespace org.allbinary.game.layer;

public class GDPrimitiveDrawingAnimationFactory : AnimationInterfaceFactoryInterface, ProceduralAnimationInterfaceFactoryInterface
{
    private readonly bool clearBetweenFrames;
    private readonly bool absolute;
    private readonly bool filled;
    private readonly int outlineSize;
    private readonly int outlineColor;
    private readonly int fillColor;
    public GDPrimitiveDrawingAnimationFactory() : this(false, true, 1, 0, 0xffffff)
    {
        // Constructor invocation emitted in the initializer.
    }

    public GDPrimitiveDrawingAnimationFactory(bool absolute, bool filled, int outlineSize, int outlineColor, int fillColor) : this(absolute, filled, outlineSize, outlineColor, fillColor, true)
    {
        // Constructor invocation emitted in the initializer.
    }

    public GDPrimitiveDrawingAnimationFactory(bool absolute, bool filled, int outlineSize, int outlineColor, int fillColor, bool clearBetweenFrames)
    {
        this.clearBetweenFrames = clearBetweenFrames;
        this.absolute = absolute;
        this.filled = filled;
        this.outlineSize = Math.Max(0, outlineSize);
        this.outlineColor = outlineColor;
        this.fillColor = fillColor;
    }

    private GDPrimitiveDrawing drawing()
    {
        GDPrimitiveDrawing drawing = new GDPrimitiveDrawing();
        drawing.clearBetweenFrames = this.clearBetweenFrames;
        drawing.absolute = this.absolute;
        drawing.filled = this.filled;
        drawing.outlineSize = this.outlineSize;
        drawing.color(false, this.outlineColor);
        drawing.color(true, this.fillColor);
        return drawing;
    }

    // throws Exception
    public virtual Animation getInstance(int instanceId)
    {
        return this.drawing();
    }

    // throws Exception
    public virtual Animation getInstanceAnimation(Animation animationInterface)
    {
        return this.drawing();
    }

    public virtual void setInitialScale(ScaleProperties scaleProperties)
    {
    }

}

