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
using GDObject = org.allbinary.game.layout.GDObject;
using CommonStrings = org.allbinary.@string.CommonStrings;
using StringMaker = org.allbinary.logic.@string.StringMaker;
using LogUtil = org.allbinary.logic.communication.log.LogUtil;

namespace org.allbinary.game.layer;

public class GDAnimationBehaviorBase
{
    public readonly LogUtil logUtil = LogUtil.getInstance();
    private static readonly GDAnimationBehaviorBase instance = new GDAnimationBehaviorBase();
    public static GDAnimationBehaviorBase getInstance()
    {
        return GDAnimationBehaviorBase.instance;
    }

    public virtual IndexedAnimation[] init(GDObject gdObject, AnimationInterfaceFactoryInterface[] animationInterfaceFactoryInterfaceArray)
    {
        int size = animationInterfaceFactoryInterfaceArray.Length;
        IndexedAnimation[] initIndexedAnimationInterfaceArray = new IndexedAnimation[size];
        for (int index = 0; index < size; index++) {
            try {
                initIndexedAnimationInterfaceArray[index] = ((IndexedAnimation) animationInterfaceFactoryInterfaceArray[index].getInstance(gdObject.GetHashCode()));
            } catch (Exception e) when (e.isException()) {
                CommonStrings commonStrings = CommonStrings.getInstance();
                this.logUtil.put(new StringMaker().append(JavaText.toString(animationInterfaceFactoryInterfaceArray[index])).append(" index: ").appendint(index).ToString(), this, commonStrings.CONSTRUCTOR, e);
                this.logUtil.put(gdObject.ToString(), this, commonStrings.CONSTRUCTOR, e);
            }
        }
        return initIndexedAnimationInterfaceArray;
    }

    public virtual void setAnimationArray(IndexedAnimation[] rotationAnimationInterfaceArray)
    {
    }

    public virtual bool hasFocus()
    {
        return false;
    }

    public virtual void setFocus(bool focused)
    {
    }

    public virtual void add(GDGameLayer gameLayer)
    {
    }

    // throws Exception
    public virtual void set(GDGameLayer gameLayer, GDObject gdObject)
    {
    }

    public virtual void setRotation(GDGameLayer gameLayer, short angleAdjustment)
    {
    }

    public virtual void animate(GDObject gdObject, IndexedAnimation[] initIndexedAnimationInterfaceArray, long timeDelta)
    {
    }

    public virtual void toString(GDObject gdObject, StringMaker stringBuffer)
    {
    }

}

