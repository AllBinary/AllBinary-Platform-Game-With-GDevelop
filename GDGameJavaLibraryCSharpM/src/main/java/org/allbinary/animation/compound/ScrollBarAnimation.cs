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
using AnimationBehavior = org.allbinary.animation.AnimationBehavior;
using IndexedAnimation = org.allbinary.animation.IndexedAnimation;
using PrimitiveIntUtil = org.allbinary.logic.math.PrimitiveIntUtil;

namespace org.allbinary.animation.compound;

//Similar to Slider
public class ScrollBarAnimation : IndexedAnimation
{
    private IndexedAnimation[] animationInterfaceArray;
    private readonly int width;
    private readonly int height;
    private int dy;
    private int value = 0;
    public bool hasFocus = false;
    public ScrollBarAnimation(IndexedAnimation[] animationInterfaceArray, int width, int height, AnimationBehavior animationBehavior) : base(animationBehavior)
    {
        // Constructor invocation emitted in the initializer.
        this.animationInterfaceArray = animationInterfaceArray;
        this.dy = this.animationInterfaceArray[3].getDy();
        this.width = width;
        this.height = height;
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
            int newDy = this.dy + (value * this.height / 100);
            this.animationInterfaceArray[3].setDy(newDy);
        }
    }

    public virtual void setValue2(int thumbY)
    {
        int usedThumbX = thumbY;
        int maxY = this.height;
        if (thumbY >= this.dy && thumbY < this.dy + this.height) {
        } else if (thumbY < 0) {
            usedThumbX = 0;
        } else if (thumbY > maxY) {
            usedThumbX = maxY;
        }
        int value = (JavaOps.div(100 * usedThumbX, this.height));
        if (value > 100) {
            value = 100;
        }
        this.setValue(value);
    }

    public virtual int getThumbDy()
    {
        return this.animationInterfaceArray[3].getDy();
    }

    public virtual int getThumbHeight()
    {
        return this.animationInterfaceArray[3].getHeight();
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

