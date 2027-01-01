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

// jclass ScrollBarAnimationInterfaceFactory extends CompoundAnimationInterfaceFactory
// jfield ScrollBarAnimationInterfaceFactory width height scaleProperties
// jref ScrollBarAnimationInterfaceFactory scaleProperties
ScrollBarAnimationInterfaceFactory__sinit: i64 = 0;
ScrollBarAnimationInterfaceFactory__clinit :: proc() -> i64 {
    if ScrollBarAnimationInterfaceFactory__sinit != 0 { return jr_classInitAgain(ScrollBarAnimationInterfaceFactory__sinit, "org.allbinary.animation.compound.ScrollBarAnimationInterfaceFactory"); }
    ScrollBarAnimationInterfaceFactory__sinit = 1;
    CompoundAnimationInterfaceFactory__clinit();
    if jexc != 0 { ScrollBarAnimationInterfaceFactory__sinit = 2; }
    return 0;
}
ScrollBarAnimationInterfaceFactory__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    ScrollBarAnimationInterfaceFactory__uset_scaleProperties(this, ScaleProperties__sget_instance());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
ScrollBarAnimationInterfaceFactory__init_4 :: proc(this: i64, p_basicAnimationInterfaceFactoryInterfaceArray: i64, p_width: i64, p_height: i64, p_animationBehaviorFactory: i64) -> i64 {
    l_basicAnimationInterfaceFactoryInterfaceArray: i64 = p_basicAnimationInterfaceFactoryInterfaceArray;
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    l_animationBehaviorFactory: i64 = p_animationBehaviorFactory;
    jfm := jr_enter();
        CompoundAnimationInterfaceFactory__init_2(this, l_basicAnimationInterfaceFactoryInterfaceArray, l_animationBehaviorFactory);
        if jexc != 0 { return 0; }
        ScrollBarAnimationInterfaceFactory__initFields(this);
        if jexc != 0 { return 0; }
        jr_tpop(jfm);
        ScrollBarAnimationInterfaceFactory__uset_width(this, l_width);
        jr_tpop(jfm);
        ScrollBarAnimationInterfaceFactory__uset_height(this, l_height);
        jr_tpop(jfm);
    return 0;
}
ScrollBarAnimationInterfaceFactory__new_4 :: proc(p_basicAnimationInterfaceFactoryInterfaceArray: i64, p_width: i64, p_height: i64, p_animationBehaviorFactory: i64) -> i64 {
    if ScrollBarAnimationInterfaceFactory__sinit != 1 { ScrollBarAnimationInterfaceFactory__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_ScrollBarAnimationInterfaceFactory, jsize_ScrollBarAnimationInterfaceFactory);
    ScrollBarAnimationInterfaceFactory__init_4(this, p_basicAnimationInterfaceFactoryInterfaceArray, p_width, p_height, p_animationBehaviorFactory);
    if jexc != 0 { return 0; }
    return this;
}
ScrollBarAnimationInterfaceFactory__m_createArray_1 :: proc(this: i64, p_size: i64) -> i64 {
    l_size: i64 = p_size;
    jfm := jr_enter();
        { return jr_ret(jr_newArrayR(l_size), jfm); }
    return 0;
}
ScrollBarAnimationInterfaceFactory__m_createAnimation_1 :: proc(this: i64, p_animationInterfaceArray: i64) -> i64 {
    l_animationInterfaceArray: i64 = p_animationInterfaceArray;
    jfm := jr_enter();
    jbody: {
        { return jr_ret(ScrollBarAnimation__new_4(l_animationInterfaceArray, jgetf_scaleWidth(ScrollBarAnimationInterfaceFactory__uget_scaleProperties(this)), (jx(jgetf_scaleHeight(ScrollBarAnimationInterfaceFactory__uget_scaleProperties(this))) or_break jbody), (jx(jm_getOrCreateInstance_0(ScrollBarAnimationInterfaceFactory__uget_animationBehaviorFactory(this))) or_break jbody)), jfm); }
    }
    return 0;
}
ScrollBarAnimationInterfaceFactory__m_setInitialScale_1 :: proc(this: i64, p_scaleProperties: i64) -> i64 {
    l_scaleProperties: i64 = p_scaleProperties;
    jfm := jr_enter();
        ScrollBarAnimationInterfaceFactory__uset_scaleProperties(this, l_scaleProperties);
        jr_tpop(jfm);
    return 0;
}

