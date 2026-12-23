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

using System;
using System.Linq;
using Graphics = javax.microedition.lcdui.Graphics;
using J2MEUtil = org.allbinary.J2MEUtil;
using Animation = org.allbinary.animation.Animation;
using AnimationBehavior = org.allbinary.animation.AnimationBehavior;
using IndexedAnimation = org.allbinary.animation.IndexedAnimation;
using CustomTextAnimation = org.allbinary.animation.text.CustomTextAnimation;
using SWTUtil = org.allbinary.game.layer.SWTUtil;
using PrimitiveIntUtil = org.allbinary.logic.math.PrimitiveIntUtil;

namespace org.allbinary.animation.compound;

//Similar to ScollBar
public class SliderAnimation : IndexedAnimation
{
    private IndexedAnimation[] animationInterfaceArray;
    private readonly int width;
    private readonly int height;
    private int dx;
    private int value = 0;
    public bool hasFocus = false;
    public SliderAnimation(IndexedAnimation[] animationInterfaceArray, int width, int height, AnimationBehavior animationBehavior) : base(animationBehavior)
    {
        // Constructor invocation emitted in the initializer.
        this.animationInterfaceArray = animationInterfaceArray;
        this.dx = this.animationInterfaceArray[3].getDx();
        this.width = width;
        this.height = height;
        Animation animation = this.animationInterfaceArray[4];
        if (SWTUtil.isSWT) {
            int h_swtLocal1 = this.dxhack();
            animation.setDy(-h_swtLocal1 / 3 * 2);
        } else {
            int h_swtLocal0 = this.dxhack();
            animation.setDy(-h_swtLocal0 + (h_swtLocal0 / 10));
        }
    }

    private int dxhack()
    {
        if (J2MEUtil.isHTML()) {
            return this.height * 2 / 3;
        } else {
            return this.height;
        }
    }

    public override void setFrame(int frameIndex)
    {
        for (int index = this.animationInterfaceArray.Length; --index >= 0; ) {
            this.animationInterfaceArray[index].setFrame(frameIndex);
        }
    }

    public override int getFrame()
    {
        return this.animationInterfaceArray[0].getFrame();
    }

    public override int getSize()
    {
        return this.animationInterfaceArray[0].getSize();
    }

    public override void previousFrame()
    {
        for (int index = this.animationInterfaceArray.Length; --index >= 0; ) {
            this.animationInterfaceArray[index].previousFrame();
        }
    }

    public override void setSequence(int[] sequence)
    {
    }

    public override int[] getSequence()
    {
        return PrimitiveIntUtil.getArrayInstance();
    }

    // throws Exception
    public override void nextFrame()
    {
        for (int index = this.animationInterfaceArray.Length; --index >= 0; ) {
            this.animationInterfaceArray[index].nextFrame();
        }
    }

    public override void paintXY(Graphics graphics, int x, int y)
    {
        int size = this.animationInterfaceArray.Length;
        for (int index = 0; index < size; index++) {
            this.animationInterfaceArray[index].paintXY(graphics, x, y);
        }
    }

    public override void paintThreedXYZ(Graphics graphics, int x, int y, int z)
    {
        int size = this.animationInterfaceArray.Length;
        for (int index = 0; index < size; index++) {
            this.animationInterfaceArray[index].paintThreedXYZ(graphics, x, y, z);
        }
    }

    public virtual IndexedAnimation[] getAnimationInterfaceArray()
    {
        return this.animationInterfaceArray;
    }

    public virtual void setAnimationInterfaceArray(IndexedAnimation[] animationInterfaceArray)
    {
        this.animationInterfaceArray = animationInterfaceArray;
    }

    public virtual void setValue(int value)
    {
        if (value >= 0 && value < 101) {
            this.value = value;
            int newDx = this.dx + (value * this.width / 100);
            this.animationInterfaceArray[3].setDx(newDx);
            CustomTextAnimation customTextAnimation = (((CustomTextAnimation) this.animationInterfaceArray[4]));
            customTextAnimation.setText((this.value).ToString());
            customTextAnimation.setDx(newDx + (this.getThumbWidth() / 2) - (customTextAnimation.getWidth() / 2));
        }
    }

    public virtual void setValue2(int thumbX)
    {
        int usedThumbX = thumbX;
        int maxX = this.width;
        if (thumbX >= this.dx && thumbX < this.dx + this.width) {
        } else if (thumbX < 0) {
            usedThumbX = 0;
        } else if (thumbX > maxX) {
            usedThumbX = maxX;
        }
        int value = (JavaOps.div(100 * usedThumbX, this.width));
        if (value > 100) {
            value = 100;
        }
        this.setValue(value);
    }

    public virtual int getThumbDx()
    {
        return this.animationInterfaceArray[3].getDx();
    }

    public virtual int getThumbWidth()
    {
        return this.animationInterfaceArray[3].getWidth();
    }

    public virtual int getValue()
    {
        return this.value;
    }

    public virtual void setFocus(bool hasFocus)
    {
        this.hasFocus = hasFocus;
    }

}

