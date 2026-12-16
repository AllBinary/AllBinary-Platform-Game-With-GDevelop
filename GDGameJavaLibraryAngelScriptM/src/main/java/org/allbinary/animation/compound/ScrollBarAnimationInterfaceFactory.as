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

class ScrollBarAnimationInterfaceFactory : CompoundAnimationInterfaceFactory
{
    int width_ScrollBarAnimationInterfaceFactory;
    int height_ScrollBarAnimationInterfaceFactory;
    ScaleProperties@ scaleProperties;

    // Java field initializers run after the super constructor
    void jfields_ScrollBarAnimationInterfaceFactory()
    {
    
    
    @this.scaleProperties = ScaleProperties::instance;
    }
    

    ScrollBarAnimationInterfaceFactory@ jinit_ScrollBarAnimationInterfaceFactory(AnimationInterfaceFactoryInterface@[]@ basicAnimationInterfaceFactoryInterfaceArray, int width, int height, AnimationBehaviorFactory@ animationBehaviorFactory)
    {
        this.jinit_CompoundAnimationInterfaceFactory(basicAnimationInterfaceFactoryInterfaceArray, animationBehaviorFactory);
        this.jfields_ScrollBarAnimationInterfaceFactory();
        this.width_ScrollBarAnimationInterfaceFactory = width;
        this.height_ScrollBarAnimationInterfaceFactory = height;
        return this;
    }
    

    Animation@[]@ createArray(int size)
    {
        return array<Animation@>(size);
    }
    

    Animation@ createAnimation(Animation@[]@ animationInterfaceArray)
    {
        return ScrollBarAnimation().jinit_ScrollBarAnimation(ScrollBarAnimationInterfaceFactory::jarrayCast_IndexedAnimation_Animation(animationInterfaceArray), this.scaleProperties.scaleWidth, this.scaleProperties.scaleHeight, this.animationBehaviorFactory.getOrCreateInstance());
    }
    

    void setInitialScale(ScaleProperties@ scaleProperties)
    {
        @this.scaleProperties = scaleProperties;
    }
}

namespace ScrollBarAnimationInterfaceFactory
{

    IndexedAnimation@[]@ jarrayCast_IndexedAnimation_Animation(Animation@[]@ source)
    {
        if (source is null) { return null; }
        IndexedAnimation@[]@ result = array<IndexedAnimation@>(source.length());
        for (uint i = 0; i < source.length(); i++) { @result[i] = cast<IndexedAnimation>(source[i]); }
        return result;
    }
}

