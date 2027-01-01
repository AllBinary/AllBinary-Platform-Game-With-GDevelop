/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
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
module org_allbinary_animation_compound_SliderAnimation;

import jall;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_J2MEUtil;
static import org_allbinary_animation_Animation;
static import org_allbinary_animation_AnimationBehavior;
static import org_allbinary_animation_IndexedAnimation;
static import org_allbinary_animation_text_CustomTextAnimation;
static import org_allbinary_game_layer_SWTUtil;
static import org_allbinary_logic_math_PrimitiveIntUtil;

//Similar to ScollBar
class SliderAnimation : org_allbinary_animation_IndexedAnimation.IndexedAnimation
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias J2MEUtil = org_allbinary_J2MEUtil.J2MEUtil;
    alias Animation = org_allbinary_animation_Animation.Animation;
    alias AnimationBehavior = org_allbinary_animation_AnimationBehavior.AnimationBehavior;
    alias IndexedAnimation = org_allbinary_animation_IndexedAnimation.IndexedAnimation;
    alias CustomTextAnimation = org_allbinary_animation_text_CustomTextAnimation.CustomTextAnimation;
    alias SWTUtil = org_allbinary_game_layer_SWTUtil.SWTUtil;
    alias PrimitiveIntUtil = org_allbinary_logic_math_PrimitiveIntUtil.PrimitiveIntUtil;
    private IndexedAnimation[] animationInterfaceArray; alias animationInterfaceArray_jfield = animationInterfaceArray;
    private int width; alias width_jfield = width;
    private int height; alias height_jfield = height;
    private int dx; alias dx_jfield = dx;
    private int value; alias value_jfield = value;
    bool hasFocus; alias hasFocus_jfield = hasFocus;
    static if (__traits(hasMember, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "setFrame") && __traits(getOverloads, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "setFrame").length > 0) alias setFrame = org_allbinary_animation_IndexedAnimation.IndexedAnimation.setFrame;
    static if (__traits(hasMember, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "getFrame") && __traits(getOverloads, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "getFrame").length > 0) alias getFrame = org_allbinary_animation_IndexedAnimation.IndexedAnimation.getFrame;
    static if (__traits(hasMember, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "getSize") && __traits(getOverloads, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "getSize").length > 0) alias getSize = org_allbinary_animation_IndexedAnimation.IndexedAnimation.getSize;
    static if (__traits(hasMember, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "previousFrame") && __traits(getOverloads, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "previousFrame").length > 0) alias previousFrame = org_allbinary_animation_IndexedAnimation.IndexedAnimation.previousFrame;
    static if (__traits(hasMember, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "setSequence") && __traits(getOverloads, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "setSequence").length > 0) alias setSequence = org_allbinary_animation_IndexedAnimation.IndexedAnimation.setSequence;
    static if (__traits(hasMember, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "getSequence") && __traits(getOverloads, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "getSequence").length > 0) alias getSequence = org_allbinary_animation_IndexedAnimation.IndexedAnimation.getSequence;
    static if (__traits(hasMember, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "nextFrame") && __traits(getOverloads, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "nextFrame").length > 0) alias nextFrame = org_allbinary_animation_IndexedAnimation.IndexedAnimation.nextFrame;
    static if (__traits(hasMember, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "paintXY") && __traits(getOverloads, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "paintXY").length > 0) alias paintXY = org_allbinary_animation_IndexedAnimation.IndexedAnimation.paintXY;
    static if (__traits(hasMember, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "paintThreedXYZ") && __traits(getOverloads, org_allbinary_animation_IndexedAnimation.IndexedAnimation, "paintThreedXYZ").length > 0) alias paintThreedXYZ = org_allbinary_animation_IndexedAnimation.IndexedAnimation.paintThreedXYZ;
    

    this(IndexedAnimation[] animationInterfaceArray, int width, int height, AnimationBehavior animationBehavior)
    {
        super(animationBehavior);
        this.animationInterfaceArray = animationInterfaceArray;
        this.dx = this.animationInterfaceArray[3].getDx();
        this.width = width;
        this.height = height;
        Animation animation = this.animationInterfaceArray[4];
        if (SWTUtil.isSWT) {
            int h = this.dxhack();
            animation.setDy(-h / 3 * 2);
        } else {
            int h = this.dxhack();
            animation.setDy(-h + (h / 10));
        }
    }
    

    private int dxhack()
    {
        if (J2MEUtil.isHTML()) {
            return this.height * 2 / 3;
        } else {
            return this.height;
        }
        return 0;
    }
    

    override void setFrame(int frameIndex)
    {
        for (int index = cast(int) this.animationInterfaceArray.length; --index >= 0; ) {
            this.animationInterfaceArray[index].setFrame(frameIndex);
        }
    }
    

    override int getFrame()
    {
        return this.animationInterfaceArray[0].getFrame();
    }
    

    override int getSize()
    {
        return this.animationInterfaceArray[0].getSize();
    }
    

    override void previousFrame()
    {
        for (int index = cast(int) this.animationInterfaceArray.length; --index >= 0; ) {
            this.animationInterfaceArray[index].previousFrame();
        }
    }
    

    override void setSequence(int[] sequence)
    {
    }
    

    override int[] getSequence()
    {
        return PrimitiveIntUtil.getArrayInstance();
    }
    

    override void nextFrame()
    {
        for (int index = cast(int) this.animationInterfaceArray.length; --index >= 0; ) {
            this.animationInterfaceArray[index].nextFrame();
        }
    }
    

    override void paintXY(Graphics graphics, int x, int y)
    {
        int size = cast(int) this.animationInterfaceArray.length;
        for (int index = 0; index < size; index++) {
            this.animationInterfaceArray[index].paintXY(graphics, x, y);
        }
    }
    

    override void paintThreedXYZ(Graphics graphics, int x, int y, int z)
    {
        int size = cast(int) this.animationInterfaceArray.length;
        for (int index = 0; index < size; index++) {
            this.animationInterfaceArray[index].paintThreedXYZ(graphics, x, y, z);
        }
    }
    

    IndexedAnimation[] getAnimationInterfaceArray()
    {
        return this.animationInterfaceArray;
    }
    

    void setAnimationInterfaceArray(IndexedAnimation[] animationInterfaceArray)
    {
        this.animationInterfaceArray = animationInterfaceArray;
    }
    

    void setValue(int value)
    {
        if (value >= 0 && value < 101) {
            this.value = value;
            int newDx = this.dx + (value * this.width / 100);
            this.animationInterfaceArray[3].setDx(newDx);
            CustomTextAnimation customTextAnimation = (jcast!(CustomTextAnimation)(this.animationInterfaceArray[4]));
            customTextAnimation.setText(Integer.toString(this.value));
            customTextAnimation.setDx(newDx + (this.getThumbWidth() / 2) - (customTextAnimation.getWidth() / 2));
        }
    }
    

    void setValue2(int thumbX)
    {
        int usedThumbX = thumbX;
        int maxX = this.width;
        if (thumbX >= this.dx && thumbX < this.dx + this.width) {
        } else if (thumbX < 0) {
            usedThumbX = 0;
        } else if (thumbX > maxX) {
            usedThumbX = maxX;
        }
        int value = (jdiv(100 * usedThumbX, this.width));
        if (value > 100) {
            value = 100;
        }
        this.setValue(value);
    }
    

    int getThumbDx()
    {
        return this.animationInterfaceArray[3].getDx();
    }
    

    int getThumbWidth()
    {
        return this.animationInterfaceArray[3].getWidth();
    }
    

    int getValue()
    {
        return this.value;
    }
    

    void setFocus(bool hasFocus)
    {
        this.hasFocus = hasFocus;
    }
}

