/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
using IndexedAnimation = org.allbinary.animation.IndexedAnimation;
using SimultaneousCompoundIndexedAnimation = org.allbinary.animation.compound.SimultaneousCompoundIndexedAnimation;
using GDConfig = org.allbinary.game.layout.GDConfig;
using GDObject = org.allbinary.game.layout.GDObject;
using GPoint = org.allbinary.graphics.GPoint;
using PointFactory = org.allbinary.graphics.PointFactory;
using TouchMotionGestureFactory = org.allbinary.input.motion.gesture.TouchMotionGestureFactory;

namespace org.allbinary.game.layer;

public class GDSoftJoystickAnimationBehavior : GDAnimationBehaviorBase
{
    private readonly TouchMotionGestureFactory touchMotionGestureFactory = TouchMotionGestureFactory.getInstance();
    private int initialX = 0;
    private int initialY = 0;
    public override IndexedAnimation[] init(GDObject gdObject, AnimationInterfaceFactoryInterface[] animationInterfaceFactoryInterfaceArray)
    {
        IndexedAnimation[] indexedAnimationArray = base.init(gdObject, animationInterfaceFactoryInterfaceArray);
        SimultaneousCompoundIndexedAnimation simultaneousCompoundIndexedAnimation = ((SimultaneousCompoundIndexedAnimation) indexedAnimationArray[0]);
        Animation animation = simultaneousCompoundIndexedAnimation.getAnimationInterfaceArray()[1];
        if (GDConfig.getInstance().isFingerControls()) {
            animation.setDx(gdObject.width >> 2);
            animation.setDy(gdObject.height >> 2);
        }
        this.initialX = animation.getDx();
        this.initialY = animation.getDy();
        return indexedAnimationArray;
    }

    // throws Exception
    public override void set(GDGameLayer gameLayer, GDObject gdObject)
    {
        SimultaneousCompoundIndexedAnimation simultaneousCompoundIndexedAnimation = ((SimultaneousCompoundIndexedAnimation) gameLayer.getIndexedAnimationInterfaceArray()[0]);
        Animation animation = simultaneousCompoundIndexedAnimation.getAnimationInterfaceArray()[1];
        SoftJoystickInterface softJoystickInterface = ((SoftJoystickInterface) gdObject);
        GPoint point = softJoystickInterface.getPoint();
        if (point == PointFactory.getInstance().ZERO_ZERO) {
            animation.setDx(this.initialX);
            animation.setDy(this.initialY);
        } else {
            animation.setDx(point.getX() - gameLayer.getXP() - (gameLayer.getWidth() >> 2));
            animation.setDy(point.getY() - gameLayer.getYP() - (gameLayer.getHeight() >> 2));
        }
    }

}

