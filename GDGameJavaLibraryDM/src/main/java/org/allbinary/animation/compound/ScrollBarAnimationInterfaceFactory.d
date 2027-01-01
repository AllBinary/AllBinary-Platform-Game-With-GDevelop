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
module org_allbinary_animation_compound_ScrollBarAnimationInterfaceFactory;

import jall;
static import org_allbinary_animation_Animation;
static import org_allbinary_animation_AnimationBehaviorFactory;
static import org_allbinary_animation_AnimationInterfaceFactoryInterface;
static import org_allbinary_animation_IndexedAnimation;
static import org_allbinary_media_ScaleProperties;
static import org_allbinary_animation_compound_CompoundAnimationInterfaceFactory;
static import org_allbinary_animation_compound_ScrollBarAnimation;

class ScrollBarAnimationInterfaceFactory : org_allbinary_animation_compound_CompoundAnimationInterfaceFactory.CompoundAnimationInterfaceFactory
{
    alias Animation = org_allbinary_animation_Animation.Animation;
    alias AnimationBehaviorFactory = org_allbinary_animation_AnimationBehaviorFactory.AnimationBehaviorFactory;
    alias AnimationInterfaceFactoryInterface = org_allbinary_animation_AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface;
    alias IndexedAnimation = org_allbinary_animation_IndexedAnimation.IndexedAnimation;
    alias ScaleProperties = org_allbinary_media_ScaleProperties.ScaleProperties;
    alias CompoundAnimationInterfaceFactory = org_allbinary_animation_compound_CompoundAnimationInterfaceFactory.CompoundAnimationInterfaceFactory;
    alias ScrollBarAnimation = org_allbinary_animation_compound_ScrollBarAnimation.ScrollBarAnimation;
    private int width; alias width_jfield = width;
    private int height; alias height_jfield = height;
    ScaleProperties scaleProperties; alias scaleProperties_jfield = scaleProperties;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_ScrollBarAnimationInterfaceFactory()
{
    this.scaleProperties = ScaleProperties.instance;
}
    static if (__traits(hasMember, org_allbinary_animation_compound_CompoundAnimationInterfaceFactory.CompoundAnimationInterfaceFactory, "createArray") && __traits(getOverloads, org_allbinary_animation_compound_CompoundAnimationInterfaceFactory.CompoundAnimationInterfaceFactory, "createArray").length > 0) alias createArray = org_allbinary_animation_compound_CompoundAnimationInterfaceFactory.CompoundAnimationInterfaceFactory.createArray;
    static if (__traits(hasMember, org_allbinary_animation_compound_CompoundAnimationInterfaceFactory.CompoundAnimationInterfaceFactory, "createAnimation") && __traits(getOverloads, org_allbinary_animation_compound_CompoundAnimationInterfaceFactory.CompoundAnimationInterfaceFactory, "createAnimation").length > 0) alias createAnimation = org_allbinary_animation_compound_CompoundAnimationInterfaceFactory.CompoundAnimationInterfaceFactory.createAnimation;
    static if (__traits(hasMember, org_allbinary_animation_compound_CompoundAnimationInterfaceFactory.CompoundAnimationInterfaceFactory, "setInitialScale") && __traits(getOverloads, org_allbinary_animation_compound_CompoundAnimationInterfaceFactory.CompoundAnimationInterfaceFactory, "setInitialScale").length > 0) alias setInitialScale = org_allbinary_animation_compound_CompoundAnimationInterfaceFactory.CompoundAnimationInterfaceFactory.setInitialScale;
    

    this(AnimationInterfaceFactoryInterface[] basicAnimationInterfaceFactoryInterfaceArray, int width, int height, AnimationBehaviorFactory animationBehaviorFactory)
    {
        super(basicAnimationInterfaceFactoryInterfaceArray, animationBehaviorFactory);
        this.jfields_ScrollBarAnimationInterfaceFactory();
        this.width = width;
        this.height = height;
    }
    

    override Animation[] createArray(int size)
    {
        return jnewArray!(IndexedAnimation[])(size);
    }
    

    override Animation createAnimation(Animation[] animationInterfaceArray)
    {
        return new ScrollBarAnimation(jarrayOf!(IndexedAnimation[])(animationInterfaceArray), this.scaleProperties.scaleWidth, this.scaleProperties.scaleHeight, this.animationBehaviorFactory.getOrCreateInstance());
    }
    

    override void setInitialScale(ScaleProperties scaleProperties)
    {
        this.scaleProperties = scaleProperties;
    }
}

