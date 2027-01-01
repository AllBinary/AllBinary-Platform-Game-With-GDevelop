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
module org_allbinary_game_layer_GDPrimitiveDrawingAnimationFactory;

import jall;
static import org_allbinary_animation_Animation;
static import org_allbinary_animation_AnimationInterfaceFactoryInterface;
static import org_allbinary_animation_ProceduralAnimationInterfaceFactoryInterface;
static import org_allbinary_media_ScaleProperties;
static import org_allbinary_game_layer_GDPrimitiveDrawing;

class GDPrimitiveDrawingAnimationFactory : JObjectBase, org_allbinary_animation_AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface, org_allbinary_animation_ProceduralAnimationInterfaceFactoryInterface.ProceduralAnimationInterfaceFactoryInterface
{
    alias Animation = org_allbinary_animation_Animation.Animation;
    alias AnimationInterfaceFactoryInterface = org_allbinary_animation_AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface;
    alias ProceduralAnimationInterfaceFactoryInterface = org_allbinary_animation_ProceduralAnimationInterfaceFactoryInterface.ProceduralAnimationInterfaceFactoryInterface;
    alias ScaleProperties = org_allbinary_media_ScaleProperties.ScaleProperties;
    alias GDPrimitiveDrawing = org_allbinary_game_layer_GDPrimitiveDrawing.GDPrimitiveDrawing;
    private bool clearBetweenFrames; alias clearBetweenFrames_jfield = clearBetweenFrames;
    private bool absolute; alias absolute_jfield = absolute;
    private bool filled; alias filled_jfield = filled;
    private int outlineSize; alias outlineSize_jfield = outlineSize;
    private int outlineColor; alias outlineColor_jfield = outlineColor;
    private int fillColor; alias fillColor_jfield = fillColor;
    

    this()
    {
        this(false, true, 1, 0, 0xffffff);
    }
    

    this(bool absolute, bool filled, int outlineSize, int outlineColor, int fillColor)
    {
        this(absolute, filled, outlineSize, outlineColor, fillColor, true);
    }
    

    this(bool absolute, bool filled, int outlineSize, int outlineColor, int fillColor, bool clearBetweenFrames)
    {
        this.clearBetweenFrames = clearBetweenFrames;
        this.absolute = absolute;
        this.filled = filled;
        this.outlineSize = Math.max(0, outlineSize);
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
    

    Animation getInstance(int instanceId)
    {
        return this.drawing();
    }
    

    Animation getInstanceAnimation(Animation animationInterface)
    {
        return this.drawing();
    }
    

    void setInitialScale(ScaleProperties scaleProperties)
    {
    }
}

