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
// package org.allbinary.animation.compound

//Similar to Slider
class ScrollBarAnimation : IndexedAnimation
{
    IndexedAnimation@[]@ animationInterfaceArray_ScrollBarAnimation;
    int width_ScrollBarAnimation;
    int height_ScrollBarAnimation;
    int dy_ScrollBarAnimation;
    int value_ScrollBarAnimation;
    bool hasFocus;
    

    ScrollBarAnimation@ jinit_ScrollBarAnimation(IndexedAnimation@[]@ animationInterfaceArray, int width, int height, AnimationBehavior@ animationBehavior)
    {
        this.jinit_IndexedAnimation(animationBehavior);
        @this.animationInterfaceArray_ScrollBarAnimation = animationInterfaceArray;
        this.dy_ScrollBarAnimation = this.animationInterfaceArray_ScrollBarAnimation[3].getDy();
        this.width_ScrollBarAnimation = width;
        this.height_ScrollBarAnimation = height;
        return this;
    }
    

    int dxhack()
    {
        if (J2MEUtil::isHTML()) {
            return this.height_ScrollBarAnimation * 2 / 3;
        } else {
            return this.height_ScrollBarAnimation;
        }
        return 0;
    }
    

    void setFrame(int frameIndex)
    {
        for (int index = int(this.animationInterfaceArray_ScrollBarAnimation.length()); --index >= 0; ) {
            this.animationInterfaceArray_ScrollBarAnimation[index].setFrame(frameIndex);
        }
    }
    

    int getFrame()
    {
        return this.animationInterfaceArray_ScrollBarAnimation[0].getFrame();
    }
    

    int getSize()
    {
        return this.animationInterfaceArray_ScrollBarAnimation[0].getSize();
    }
    

    void previousFrame()
    {
        for (int index = int(this.animationInterfaceArray_ScrollBarAnimation.length()); --index >= 0; ) {
            this.animationInterfaceArray_ScrollBarAnimation[index].previousFrame();
        }
    }
    

    void setSequence(int[]@ sequence)
    {
    }
    

    int[]@ getSequence()
    {
        return PrimitiveIntUtil::getArrayInstance();
    }
    

    void nextFrame()
    {
        for (int index = int(this.animationInterfaceArray_ScrollBarAnimation.length()); --index >= 0; ) {
            this.animationInterfaceArray_ScrollBarAnimation[index].nextFrame();
        }
    }
    

    void paintXY(Graphics@ graphics, int x, int y)
    {
        int size = int(this.animationInterfaceArray_ScrollBarAnimation.length());
        for (int index = 0; index < size; index++) {
            this.animationInterfaceArray_ScrollBarAnimation[index].paintXY(graphics, x, y);
        }
    }
    

    void paintThreedXYZ(Graphics@ graphics, int x, int y, int z)
    {
        int size = int(this.animationInterfaceArray_ScrollBarAnimation.length());
        for (int index = 0; index < size; index++) {
            this.animationInterfaceArray_ScrollBarAnimation[index].paintThreedXYZ(graphics, x, y, z);
        }
    }
    

    IndexedAnimation@[]@ getAnimationInterfaceArray()
    {
        return this.animationInterfaceArray_ScrollBarAnimation;
    }
    

    void setAnimationInterfaceArray(IndexedAnimation@[]@ animationInterfaceArray)
    {
        @this.animationInterfaceArray_ScrollBarAnimation = animationInterfaceArray;
    }
    

    void setValue(int value)
    {
        if (value >= 0 && value < 101) {
            this.value_ScrollBarAnimation = value;
            int newDy = this.dy_ScrollBarAnimation + (value * this.height_ScrollBarAnimation / 100);
            this.animationInterfaceArray_ScrollBarAnimation[3].setDy(newDy);
        }
    }
    

    void setValue2(int thumbY)
    {
        int usedThumbX = thumbY;
        int maxY = this.height_ScrollBarAnimation;
        if (thumbY >= this.dy_ScrollBarAnimation && thumbY < this.dy_ScrollBarAnimation + this.height_ScrollBarAnimation) {
        } else if (thumbY < 0) {
            usedThumbX = 0;
        } else if (thumbY > maxY) {
            usedThumbX = maxY;
        }
        int value = ((this.height_ScrollBarAnimation == -1 ? jdiv(this.height_ScrollBarAnimation, 100 * usedThumbX) : 100 * usedThumbX / this.height_ScrollBarAnimation));
        if (value > 100) {
            value = 100;
        }
        this.setValue(value);
    }
    

    int getThumbDy()
    {
        return this.animationInterfaceArray_ScrollBarAnimation[3].getDy();
    }
    

    int getThumbHeight()
    {
        return this.animationInterfaceArray_ScrollBarAnimation[3].getHeight();
    }
    

    int getValue()
    {
        return this.value_ScrollBarAnimation;
    }
    

    void setFocus(bool hasFocus)
    {
        this.hasFocus = hasFocus;
    }
}

