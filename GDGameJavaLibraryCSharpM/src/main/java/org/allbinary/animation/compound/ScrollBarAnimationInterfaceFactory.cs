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
using Animation = org.allbinary.animation.Animation;
using AnimationBehaviorFactory = org.allbinary.animation.AnimationBehaviorFactory;
using AnimationInterfaceFactoryInterface = org.allbinary.animation.AnimationInterfaceFactoryInterface;
using IndexedAnimation = org.allbinary.animation.IndexedAnimation;
using ScaleProperties = org.allbinary.media.ScaleProperties;

namespace org.allbinary.animation.compound;

public class ScrollBarAnimationInterfaceFactory : CompoundAnimationInterfaceFactory
{
    private int width;
    private int height;
    public ScaleProperties scaleProperties = ScaleProperties.instance;
    public ScrollBarAnimationInterfaceFactory(AnimationInterfaceFactoryInterface[] basicAnimationInterfaceFactoryInterfaceArray, int width, int height, AnimationBehaviorFactory animationBehaviorFactory) : base(basicAnimationInterfaceFactoryInterfaceArray, animationBehaviorFactory)
    {
        // Constructor invocation emitted in the initializer.
        this.width = width;
        this.height = height;
    }

    public override Animation[] createArray(int size)
    {
        return new IndexedAnimation[size];
    }

    public override Animation createAnimation(Animation[] animationInterfaceArray)
    {
        return new ScrollBarAnimation(((IndexedAnimation[]) animationInterfaceArray), this.scaleProperties.scaleWidth, this.scaleProperties.scaleHeight, this.animationBehaviorFactory.getOrCreateInstance());
    }

    public override void setInitialScale(ScaleProperties scaleProperties)
    {
        this.scaleProperties = scaleProperties;
    }

}

