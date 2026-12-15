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

namespace org.allbinary.game.layer.form;

public class GDSliderAnimationBehavior : GDItemAnimationBehavior, GDGameLayerItemStateListener
{
    public GDSliderAnimationBehavior()
    {
    }

    public override IndexedAnimation[] init(GDObject gdObject, AnimationInterfaceFactoryInterface[] animationInterfaceFactoryInterfaceArray)
    {
        throw new SystemException();
    }

    public override void setAnimationArray(IndexedAnimation[] animationArray)
    {
    }

    public virtual void setValue(int value)
    {
    }

    public override void add(GDGameLayer gameLayer)
    {
    }

    public virtual void itemStateChanged(GDGameLayer gameLayerAsItem)
    {
    }

    public virtual int Value()
    {
        throw new SystemException();
    }

}

