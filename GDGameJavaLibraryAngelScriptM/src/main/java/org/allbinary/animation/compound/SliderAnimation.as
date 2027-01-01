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

//Similar to ScollBar
class SliderAnimation : IndexedAnimation
{
    IndexedAnimation@[]@ animationInterfaceArray_SliderAnimation;
    int width_SliderAnimation;
    int height_SliderAnimation;
    int dx_SliderAnimation;
    int value_SliderAnimation;
    bool hasFocus;
    

    SliderAnimation@ jinit_SliderAnimation(IndexedAnimation@[]@ animationInterfaceArray, int width, int height, AnimationBehavior@ animationBehavior)
    {
        this.jinit_IndexedAnimation(animationBehavior);
        @this.animationInterfaceArray_SliderAnimation = animationInterfaceArray;
        this.dx_SliderAnimation = this.animationInterfaceArray_SliderAnimation[3].getDx();
        this.width_SliderAnimation = width;
        this.height_SliderAnimation = height;
        Animation@ animation = this.animationInterfaceArray_SliderAnimation[4];
        if (SWTUtil::isSWT) {
            int h = this.dxhack();
            animation.setDy(-h / 3 * 2);
        } else {
            int h = this.dxhack();
            animation.setDy(-h + (h / 10));
        }
        return this;
    }
    

    int dxhack()
    {
        if (J2MEUtil::isHTML()) {
            return this.height_SliderAnimation * 2 / 3;
        } else {
            return this.height_SliderAnimation;
        }
        return 0;
    }
    

    void setFrame(int frameIndex)
    {
        for (int index = int(this.animationInterfaceArray_SliderAnimation.length()); --index >= 0; ) {
            this.animationInterfaceArray_SliderAnimation[index].setFrame(frameIndex);
        }
    }
    

    int getFrame()
    {
        return this.animationInterfaceArray_SliderAnimation[0].getFrame();
    }
    

    int getSize()
    {
        return this.animationInterfaceArray_SliderAnimation[0].getSize();
    }
    

    void previousFrame()
    {
        for (int index = int(this.animationInterfaceArray_SliderAnimation.length()); --index >= 0; ) {
            this.animationInterfaceArray_SliderAnimation[index].previousFrame();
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
        for (int index = int(this.animationInterfaceArray_SliderAnimation.length()); --index >= 0; ) {
            this.animationInterfaceArray_SliderAnimation[index].nextFrame();
        }
    }
    

    void paintXY(Graphics@ graphics, int x, int y)
    {
        int size = int(this.animationInterfaceArray_SliderAnimation.length());
        for (int index = 0; index < size; index++) {
            this.animationInterfaceArray_SliderAnimation[index].paintXY(graphics, x, y);
        }
    }
    

    void paintThreedXYZ(Graphics@ graphics, int x, int y, int z)
    {
        int size = int(this.animationInterfaceArray_SliderAnimation.length());
        for (int index = 0; index < size; index++) {
            this.animationInterfaceArray_SliderAnimation[index].paintThreedXYZ(graphics, x, y, z);
        }
    }
    

    IndexedAnimation@[]@ getAnimationInterfaceArray()
    {
        return this.animationInterfaceArray_SliderAnimation;
    }
    

    void setAnimationInterfaceArray(IndexedAnimation@[]@ animationInterfaceArray)
    {
        @this.animationInterfaceArray_SliderAnimation = animationInterfaceArray;
    }
    

    void setValue(int value)
    {
        if (value >= 0 && value < 101) {
            this.value_SliderAnimation = value;
            int newDx = this.dx_SliderAnimation + (value * this.width_SliderAnimation / 100);
            this.animationInterfaceArray_SliderAnimation[3].setDx(newDx);
            CustomTextAnimation@ customTextAnimation = (cast<CustomTextAnimation>(this.animationInterfaceArray_SliderAnimation[4]));
            customTextAnimation.setText(Integer::toString(this.value_SliderAnimation));
            customTextAnimation.setDx(newDx + (this.getThumbWidth() / 2) - (customTextAnimation.getWidth() / 2));
        }
    }
    

    void setValue2(int thumbX)
    {
        int usedThumbX = thumbX;
        int maxX = this.width_SliderAnimation;
        if (thumbX >= this.dx_SliderAnimation && thumbX < this.dx_SliderAnimation + this.width_SliderAnimation) {
        } else if (thumbX < 0) {
            usedThumbX = 0;
        } else if (thumbX > maxX) {
            usedThumbX = maxX;
        }
        int value = ((this.width_SliderAnimation == -1 ? jdiv(this.width_SliderAnimation, 100 * usedThumbX) : 100 * usedThumbX / this.width_SliderAnimation));
        if (value > 100) {
            value = 100;
        }
        this.setValue(value);
    }
    

    int getThumbDx()
    {
        return this.animationInterfaceArray_SliderAnimation[3].getDx();
    }
    

    int getThumbWidth()
    {
        return this.animationInterfaceArray_SliderAnimation[3].getWidth();
    }
    

    int getValue()
    {
        return this.value_SliderAnimation;
    }
    

    void setFocus(bool hasFocus)
    {
        this.hasFocus = hasFocus;
    }
}

