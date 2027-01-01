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
// package org.allbinary.game.layer

class GDSoftJoystickAnimationBehavior : GDAnimationBehaviorBase
{
    TouchMotionGestureFactory@ touchMotionGestureFactory_GDSoftJoystickAnimationBehavior;
    int initialX_GDSoftJoystickAnimationBehavior;
    int initialY_GDSoftJoystickAnimationBehavior;

    // Java field initializers run after the super constructor
    void jfields_GDSoftJoystickAnimationBehavior()
    {
    @this.touchMotionGestureFactory_GDSoftJoystickAnimationBehavior = TouchMotionGestureFactory::getInstance();
    
    
    }

    GDSoftJoystickAnimationBehavior@ jinit_GDSoftJoystickAnimationBehavior()
    {
        this.jinit_GDAnimationBehaviorBase();
        this.jfields_GDSoftJoystickAnimationBehavior();
        return this;
    }
    

    IndexedAnimation@[]@ init(GDObject@ gdObject, AnimationInterfaceFactoryInterface@[]@ animationInterfaceFactoryInterfaceArray)
    {
        IndexedAnimation@[]@ indexedAnimationArray = GDAnimationBehaviorBase::init(gdObject, animationInterfaceFactoryInterfaceArray);
        SimultaneousCompoundIndexedAnimation@ simultaneousCompoundIndexedAnimation = cast<SimultaneousCompoundIndexedAnimation>(indexedAnimationArray[0]);
        Animation@ animation = simultaneousCompoundIndexedAnimation.getAnimationInterfaceArray()[1];
        if (GDConfig::getInstance().isFingerControls()) {
            animation.setDx(gdObject.width >>> 2);
            animation.setDy(gdObject.height >>> 2);
        }
        this.initialX_GDSoftJoystickAnimationBehavior = animation.getDx();
        this.initialY_GDSoftJoystickAnimationBehavior = animation.getDy();
        return indexedAnimationArray;
    }
    

    void set(GDGameLayer@ gameLayer, GDObject@ gdObject)
    {
        SimultaneousCompoundIndexedAnimation@ simultaneousCompoundIndexedAnimation = cast<SimultaneousCompoundIndexedAnimation>(gameLayer.getIndexedAnimationInterfaceArray()[0]);
        Animation@ animation = simultaneousCompoundIndexedAnimation.getAnimationInterfaceArray()[1];
        SoftJoystickInterface@ softJoystickInterface = cast<SoftJoystickInterface>(gdObject);
        GPoint@ point = softJoystickInterface.getPoint();
        if (point is PointFactory::getInstance().ZERO_ZERO) {
            animation.setDx(this.initialX_GDSoftJoystickAnimationBehavior);
            animation.setDy(this.initialY_GDSoftJoystickAnimationBehavior);
        } else {
            animation.setDx(point.getX() - gameLayer.getXP() - (gameLayer.getWidth() >>> 2));
            animation.setDy(point.getY() - gameLayer.getYP() - (gameLayer.getHeight() >>> 2));
        }
    }
}

