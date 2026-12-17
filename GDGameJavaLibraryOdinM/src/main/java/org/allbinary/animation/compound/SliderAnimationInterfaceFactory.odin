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
package allbinary
// jpackage org.allbinary.animation.compound
// jimport org.allbinary.animation.Animation
// jimport org.allbinary.animation.AnimationBehaviorFactory
// jimport org.allbinary.animation.AnimationInterfaceFactoryInterface
// jimport org.allbinary.animation.IndexedAnimation
// jimport org.allbinary.media.ScaleProperties

// jclass SliderAnimationInterfaceFactory extends CompoundAnimationInterfaceFactory
// jfield SliderAnimationInterfaceFactory width height scaleProperties
SliderAnimationInterfaceFactory__sinit: i64 = 0;
SliderAnimationInterfaceFactory__clinit :: proc() -> i64 {
    if SliderAnimationInterfaceFactory__sinit != 0 { return 0; }
    SliderAnimationInterfaceFactory__sinit = 1;
    CompoundAnimationInterfaceFactory__clinit();
    return 0;
}
SliderAnimationInterfaceFactory__initFields :: proc(this: i64) -> i64 {
    SliderAnimationInterfaceFactory__uset_scaleProperties(this, ScaleProperties__sget_instance());
    if jexc != 0 { return 0; }
    return 0;
}
SliderAnimationInterfaceFactory__init_4 :: proc(this: i64, p_basicAnimationInterfaceFactoryInterfaceArray: i64, p_width: i64, p_height: i64, p_animationBehaviorFactory: i64) -> i64 {
    l_basicAnimationInterfaceFactoryInterfaceArray: i64 = p_basicAnimationInterfaceFactoryInterfaceArray;
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    l_animationBehaviorFactory: i64 = p_animationBehaviorFactory;
        CompoundAnimationInterfaceFactory__init_2(this, l_basicAnimationInterfaceFactoryInterfaceArray, l_animationBehaviorFactory);
        if jexc != 0 { return 0; }
        SliderAnimationInterfaceFactory__initFields(this);
        SliderAnimationInterfaceFactory__uset_width(this, l_width);
        SliderAnimationInterfaceFactory__uset_height(this, l_height);
    return 0;
}
SliderAnimationInterfaceFactory__new_4 :: proc(p_basicAnimationInterfaceFactoryInterfaceArray: i64, p_width: i64, p_height: i64, p_animationBehaviorFactory: i64) -> i64 {
    SliderAnimationInterfaceFactory__clinit();
    this := jnew(jcid_SliderAnimationInterfaceFactory, jsize_SliderAnimationInterfaceFactory);
    SliderAnimationInterfaceFactory__init_4(this, p_basicAnimationInterfaceFactoryInterfaceArray, p_width, p_height, p_animationBehaviorFactory);
    if jexc != 0 { return 0; }
    return this;
}
SliderAnimationInterfaceFactory__m_createArray_1 :: proc(this: i64, p_size: i64) -> i64 {
    l_size: i64 = p_size;
        { return jr_newArray(l_size); }
    return 0;
}
SliderAnimationInterfaceFactory__m_createAnimation_1 :: proc(this: i64, p_animationInterfaceArray: i64) -> i64 {
    l_animationInterfaceArray: i64 = p_animationInterfaceArray;
        { return SliderAnimation__new_4(l_animationInterfaceArray, jgetf_scaleWidth(SliderAnimationInterfaceFactory__uget_scaleProperties(this)), jgetf_scaleHeight(SliderAnimationInterfaceFactory__uget_scaleProperties(this)), jm_getOrCreateInstance_0(SliderAnimationInterfaceFactory__uget_animationBehaviorFactory(this))); }
    return 0;
}
SliderAnimationInterfaceFactory__m_setInitialScale_1 :: proc(this: i64, p_scaleProperties: i64) -> i64 {
    l_scaleProperties: i64 = p_scaleProperties;
        SliderAnimationInterfaceFactory__uset_scaleProperties(this, l_scaleProperties);
    return 0;
}

