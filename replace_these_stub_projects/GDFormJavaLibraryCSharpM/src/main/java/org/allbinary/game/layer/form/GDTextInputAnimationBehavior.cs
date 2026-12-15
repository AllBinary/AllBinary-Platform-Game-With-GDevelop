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
using GDGameLayer = org.allbinary.game.layer.GDGameLayer;
using GDObject = org.allbinary.game.layout.GDObject;
using MotionGestureEvent = org.allbinary.input.motion.gesture.observer.MotionGestureEvent;

namespace org.allbinary.game.layer.form;

public class GDTextInputAnimationBehavior : GDItemAnimationBehavior, GDGameLayerItemStateListener
{
    public GDTextInputAnimationBehavior()
    {
    }

    public override IndexedAnimation[] init(GDObject gdObject, AnimationInterfaceFactoryInterface[] animationInterfaceFactoryInterfaceArray)
    {
        throw new SystemException();
    }

    public override void setAnimationArray(IndexedAnimation[] animationArray)
    {
    }

    public override void add(GDGameLayer gameLayer)
    {
    }

    public virtual void itemStateChanged(GDGameLayer gameLayerAsItem)
    {
    }

    public override void onMotionGestureEvent(MotionGestureEvent motionGestureEvent)
    {
    }

    public override void keyPressed(int keyCode)
    {
    }

    public override void setFocus(bool hasFocus)
    {
    }

}

