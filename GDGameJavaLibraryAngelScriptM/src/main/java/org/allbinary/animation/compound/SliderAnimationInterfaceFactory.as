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

class SliderAnimationInterfaceFactory : CompoundAnimationInterfaceFactory
{
    int width_SliderAnimationInterfaceFactory;
    int height_SliderAnimationInterfaceFactory;
    ScaleProperties@ scaleProperties;

    // Java field initializers run after the super constructor
    void jfields_SliderAnimationInterfaceFactory()
    {
    
    
    @this.scaleProperties = ScaleProperties::instance;
    }
    

    SliderAnimationInterfaceFactory@ jinit_SliderAnimationInterfaceFactory(AnimationInterfaceFactoryInterface@[]@ basicAnimationInterfaceFactoryInterfaceArray, int width, int height, AnimationBehaviorFactory@ animationBehaviorFactory)
    {
        this.jinit_CompoundAnimationInterfaceFactory(basicAnimationInterfaceFactoryInterfaceArray, animationBehaviorFactory);
        this.jfields_SliderAnimationInterfaceFactory();
        this.width_SliderAnimationInterfaceFactory = width;
        this.height_SliderAnimationInterfaceFactory = height;
        return this;
    }
    

    Animation@[]@ createArray(int size)
    {
        return array<Animation@>(size);
    }
    

    Animation@ createAnimation(Animation@[]@ animationInterfaceArray)
    {
        return SliderAnimation().jinit_SliderAnimation(SliderAnimationInterfaceFactory::jarrayCast_IndexedAnimation_Animation(animationInterfaceArray), this.scaleProperties.scaleWidth, this.scaleProperties.scaleHeight, this.animationBehaviorFactory.getOrCreateInstance());
    }
    

    void setInitialScale(ScaleProperties@ scaleProperties)
    {
        @this.scaleProperties = scaleProperties;
    }
}

namespace SliderAnimationInterfaceFactory
{

    IndexedAnimation@[]@ jarrayCast_IndexedAnimation_Animation(Animation@[]@ source)
    {
        if (source is null) { return null; }
        IndexedAnimation@[]@ result = array<IndexedAnimation@>(source.length());
        for (uint i = 0; i < source.length(); i++) { @result[i] = cast<IndexedAnimation>(source[i]); }
        return result;
    }
}

