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
using AnimationInterfaceFactoryInterface = org.allbinary.animation.AnimationInterfaceFactoryInterface;
using IndexedAnimation = org.allbinary.animation.IndexedAnimation;
using NullRotationAnimationFactory = org.allbinary.animation.NullRotationAnimationFactory;
using RotationAnimation = org.allbinary.animation.RotationAnimation;
using GDObject = org.allbinary.game.layout.GDObject;
using GraphicsStrings = org.allbinary.graphics.GraphicsStrings;
using CommonStrings = org.allbinary.@string.CommonStrings;
using StringMaker = org.allbinary.logic.@string.StringMaker;
using FrameUtil = org.allbinary.math.FrameUtil;

namespace org.allbinary.game.layer;

public class GDRotationBehavior : GDAnimationBehaviorBase
{
    public readonly FrameUtil frameUtil;
    public RotationAnimation[] rotationAnimationInterfaceArrayP;
    public override IndexedAnimation[] init(GDObject gdObject, AnimationInterfaceFactoryInterface[] animationInterfaceFactoryInterfaceArray)
    {
        int size = animationInterfaceFactoryInterfaceArray.Length;
        RotationAnimation[] initIndexedAnimationInterfaceArray = new RotationAnimation[size];
        for (int index = 0; index < size; index++) {
            try {
                initIndexedAnimationInterfaceArray[index] = ((RotationAnimation) animationInterfaceFactoryInterfaceArray[index].getInstance(0));
            } catch (Exception e) when (e.isException()) {
                CommonStrings commonStrings = CommonStrings.getInstance();
                this.logUtil.put(new StringMaker().append(JavaText.toString(animationInterfaceFactoryInterfaceArray[index])).append(" index: ").appendint(index).ToString(), this, commonStrings.CONSTRUCTOR, e);
                this.logUtil.put(gdObject.ToString(), this, commonStrings.CONSTRUCTOR, e);
            }
        }
        this.rotationAnimationInterfaceArrayP = initIndexedAnimationInterfaceArray;
        return initIndexedAnimationInterfaceArray;
    }

    public override void setAnimationArray(IndexedAnimation[] rotationAnimationInterfaceArray)
    {
        this.rotationAnimationInterfaceArrayP = ((RotationAnimation[]) rotationAnimationInterfaceArray);
    }

    public virtual RotationAnimation[] getRotationAnimationInterfaceArray()
    {
        return this.rotationAnimationInterfaceArrayP;
    }

    // throws Exception
    public override void set(GDGameLayer gameLayer, GDObject gdObject)
    {
        int size = this.rotationAnimationInterfaceArrayP.Length;
        for (int index = 0; index < size; index++) {
            this.rotationAnimationInterfaceArrayP[index].setFrame(this.frameUtil.getFrameForAngle(unchecked(((short) 0)), 1));
        }
    }

    public override void setRotation(GDGameLayer gameLayer, short angleAdjustment)
    {
        GDObject gdObject = gameLayer.gdObject;
        RotationAnimation rotationAnimation = null;
        rotationAnimation = this.rotationAnimationInterfaceArrayP[gdObject.animation];
        if (unchecked(((int) angleAdjustment)) > 0) {
            short value_swtLocal1 = angleAdjustment;
            while (unchecked(((int) value_swtLocal1)) > 0) {
                rotationAnimation.nextRotation();
                value_swtLocal1--;
            }
        } else {
            short value_swtLocal0 = angleAdjustment;
            while (unchecked(((int) value_swtLocal0)) < 0) {
                rotationAnimation.previousRotation();
                value_swtLocal0++;
            }
        }
    }

    public override void toString(GDObject gdObject, StringMaker stringBuffer)
    {
        RotationAnimation rotationAnimation = this.rotationAnimationInterfaceArrayP[gdObject.animation];
        stringBuffer.append(GraphicsStrings.getInstance().ANGLE).appendint(((int) rotationAnimation.getAngleInfoP().getAngle()));
    }

    public GDRotationBehavior()
    {
        this.frameUtil = FrameUtil.getInstance();
        this.rotationAnimationInterfaceArrayP = NullRotationAnimationFactory.getFactoryInstance().NULL_ROTATION_ANIMATION_ARRAY;
    }

}

