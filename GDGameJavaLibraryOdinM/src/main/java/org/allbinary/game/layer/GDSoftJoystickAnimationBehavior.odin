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
package allbinary
// jpackage org.allbinary.game.layer
// jimport org.allbinary.animation.Animation
// jimport org.allbinary.animation.AnimationInterfaceFactoryInterface
// jimport org.allbinary.animation.IndexedAnimation
// jimport org.allbinary.animation.compound.SimultaneousCompoundIndexedAnimation
// jimport org.allbinary.game.layout.GDConfig
// jimport org.allbinary.game.layout.GDObject
// jimport org.allbinary.graphics.GPoint
// jimport org.allbinary.graphics.PointFactory
// jimport org.allbinary.input.motion.gesture.TouchMotionGestureFactory

// jclass GDSoftJoystickAnimationBehavior extends GDAnimationBehaviorBase
// jfield GDSoftJoystickAnimationBehavior touchMotionGestureFactory initialX initialY
// jref GDSoftJoystickAnimationBehavior touchMotionGestureFactory
GDSoftJoystickAnimationBehavior__sinit: i64 = 0;
GDSoftJoystickAnimationBehavior__clinit :: proc() -> i64 {
    if GDSoftJoystickAnimationBehavior__sinit != 0 { return jr_classInitAgain(GDSoftJoystickAnimationBehavior__sinit, "org.allbinary.game.layer.GDSoftJoystickAnimationBehavior"); }
    GDSoftJoystickAnimationBehavior__sinit = 1;
    GDAnimationBehaviorBase__clinit();
    if jexc != 0 { GDSoftJoystickAnimationBehavior__sinit = 2; }
    return 0;
}
GDSoftJoystickAnimationBehavior__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDSoftJoystickAnimationBehavior__uset_touchMotionGestureFactory(this, TouchMotionGestureFactory__s_getInstance_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDSoftJoystickAnimationBehavior__init_0 :: proc(this: i64) -> i64 {
    GDAnimationBehaviorBase__init_0(this);
    if jexc != 0 { return 0; }
    return GDSoftJoystickAnimationBehavior__initFields(this);
}
GDSoftJoystickAnimationBehavior__new_0 :: proc() -> i64 {
    if GDSoftJoystickAnimationBehavior__sinit != 1 { GDSoftJoystickAnimationBehavior__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDSoftJoystickAnimationBehavior, jsize_GDSoftJoystickAnimationBehavior);
    GDSoftJoystickAnimationBehavior__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDSoftJoystickAnimationBehavior__m_init_2 :: proc(this: i64, p_gdObject: i64, p_animationInterfaceFactoryInterfaceArray: i64) -> i64 {
    l_gdObject: i64 = p_gdObject;
    l_animationInterfaceFactoryInterfaceArray: i64 = p_animationInterfaceFactoryInterfaceArray;
    jfm := jr_enter();
    jbody: {
        l_indexedAnimationArray: i64 = jr_own(GDAnimationBehaviorBase__m_init_2(this, l_gdObject, l_animationInterfaceFactoryInterfaceArray)); defer jr_ldrop(&l_indexedAnimationArray);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_simultaneousCompoundIndexedAnimation: i64 = jr_own(jr_aget(l_indexedAnimationArray, 0)); defer jr_ldrop(&l_simultaneousCompoundIndexedAnimation);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_animation: i64 = jr_own(jr_aget(jm_getAnimationInterfaceArray_0(l_simultaneousCompoundIndexedAnimation), 1)); defer jr_ldrop(&l_animation);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt((jx(jm_isFingerControls_0((jx(GDConfig__s_getInstance_0()) or_break jbody))) or_break jbody)), jfm) {
            jm_setDx_1(l_animation, jishr((jx(jgetf_width(l_gdObject)) or_break jbody), 2));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_setDy_1(l_animation, jishr((jx(jgetf_height(l_gdObject)) or_break jbody), 2));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        GDSoftJoystickAnimationBehavior__uset_initialX(this, (jx(jm_getDx_0(l_animation)) or_break jbody));
        jr_tpop(jfm);
        GDSoftJoystickAnimationBehavior__uset_initialY(this, (jx(jm_getDy_0(l_animation)) or_break jbody));
        jr_tpop(jfm);
        { return jr_ret(l_indexedAnimationArray, jfm); }
    }
    return 0;
}
GDSoftJoystickAnimationBehavior__m_set_2 :: proc(this: i64, p_gameLayer: i64, p_gdObject: i64) -> i64 {
    l_gameLayer: i64 = p_gameLayer;
    l_gdObject: i64 = p_gdObject;
    jfm := jr_enter();
    jbody: {
        l_simultaneousCompoundIndexedAnimation: i64 = jr_own(jr_aget(jm_getIndexedAnimationInterfaceArray_0(l_gameLayer), 0)); defer jr_ldrop(&l_simultaneousCompoundIndexedAnimation);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_animation: i64 = jr_own(jr_aget(jm_getAnimationInterfaceArray_0(l_simultaneousCompoundIndexedAnimation), 1)); defer jr_ldrop(&l_animation);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_softJoystickInterface: i64 = jr_own(l_gdObject); defer jr_ldrop(&l_softJoystickInterface);
        jr_tpop(jfm);
        l_point: i64 = jr_own(jm_getPoint_0(l_softJoystickInterface)); defer jr_ldrop(&l_point);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(l_point == (jx(jgetf_ZERO_ZERO(PointFactory__s_getInstance_0())) or_break jbody))), jfm) {
            jm_setDx_1(l_animation, GDSoftJoystickAnimationBehavior__uget_initialX(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_setDy_1(l_animation, GDSoftJoystickAnimationBehavior__uget_initialY(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        } else {
            jm_setDx_1(l_animation, ji(ji((jx(jm_getX_0(l_point)) or_break jbody) - (jx(jm_getXP_0(l_gameLayer)) or_break jbody)) - (jishr((jx(jm_getWidth_0(l_gameLayer)) or_break jbody), 2))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_setDy_1(l_animation, ji(ji((jx(jm_getY_0(l_point)) or_break jbody) - (jx(jm_getYP_0(l_gameLayer)) or_break jbody)) - (jishr((jx(jm_getHeight_0(l_gameLayer)) or_break jbody), 2))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}

