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
package allbinary
// jpackage org.allbinary.game.layer
// jimport org.allbinary.animation.RotationAnimation
// jimport org.allbinary.game.layout.GDObject
// jimport org.allbinary.logic.string.StringMaker

// jclass GDThreedBehavior extends GDTwodBehavior
// jfield GDThreedBehavior rotationAnimationInterfaceArray rotationRemainderZ
// jref GDThreedBehavior rotationAnimationInterfaceArray
GDThreedBehavior__sinit: i64 = 0;
GDThreedBehavior__clinit :: proc() -> i64 {
    if GDThreedBehavior__sinit != 0 { return jr_classInitAgain(GDThreedBehavior__sinit, "org.allbinary.game.layer.GDThreedBehavior"); }
    GDThreedBehavior__sinit = 1;
    GDTwodBehavior__clinit();
    if jexc != 0 { GDThreedBehavior__sinit = 2; }
    return 0;
}
GDThreedBehavior__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDThreedBehavior__init_2 :: proc(this: i64, p_animationBehavior: i64, p_rotationAnimationInterfaceArray: i64) -> i64 {
    l_animationBehavior: i64 = p_animationBehavior;
    l_rotationAnimationInterfaceArray: i64 = p_rotationAnimationInterfaceArray;
    jfm := jr_enter();
        GDTwodBehavior__init_1(this, l_animationBehavior);
        if jexc != 0 { return 0; }
        GDThreedBehavior__initFields(this);
        jr_tpop(jfm);
        GDThreedBehavior__uset_rotationAnimationInterfaceArray(this, l_rotationAnimationInterfaceArray);
        jr_tpop(jfm);
    return 0;
}
GDThreedBehavior__new_2 :: proc(p_animationBehavior: i64, p_rotationAnimationInterfaceArray: i64) -> i64 {
    if GDThreedBehavior__sinit != 1 { GDThreedBehavior__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDThreedBehavior, jsize_GDThreedBehavior);
    GDThreedBehavior__init_2(this, p_animationBehavior, p_rotationAnimationInterfaceArray);
    if jexc != 0 { return 0; }
    return this;
}
GDThreedBehavior__m_reset_2 :: proc(this: i64, p_gameLayer: i64, p_gdObject: i64) -> i64 {
    l_gameLayer: i64 = p_gameLayer;
    l_gdObject: i64 = p_gdObject;
    jfm := jr_enter();
        GDTwodBehavior__m_reset_2(this, l_gameLayer, l_gdObject);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDThreedBehavior__uset_rotationRemainderZ(this, jd(0.0));
        jr_tpop(jfm);
    return 0;
}
GDThreedBehavior__m_updateRotation_2 :: proc(this: i64, p_gameLayer: i64, p_timeDelta: i64) -> i64 {
    l_gameLayer: i64 = p_gameLayer;
    l_timeDelta: i64 = p_timeDelta;
    jfm := jr_enter();
    jbody: {
        GDTwodBehavior__m_updateRotation_2(this, l_gameLayer, l_timeDelta);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_gdObject: i64 = jr_own(jgetf_gdObject(l_gameLayer)); defer jr_ldrop(&l_gdObject);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_newPortion: i64 = (jd2f(jd(jf(jd2f(jd(jf(jgetf_rotationZP(l_gdObject)) * jf(jd2f(jl2d(l_timeDelta)))))) / jf(jd(1000.0)))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDThreedBehavior__uset_rotationRemainderZ(this, jd2f(jd(jf(GDThreedBehavior__uget_rotationRemainderZ(this)) + jf(l_newPortion))));
        jr_tpop(jfm);
        l_angleAdjustment: i64 = jr_i16(jr_d2i(GDThreedBehavior__uget_rotationRemainderZ(this)));
        jr_tpop(jfm);
        if jr_tv(jt(jb(l_angleAdjustment != 0)), jfm) {
            jsetf_angleP(l_gdObject, jr_i16((ji((jx(jgetf_angleP(l_gdObject)) or_break jbody) + l_angleAdjustment))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_setRotationZ_2(this, l_gdObject, l_angleAdjustment);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            GDThreedBehavior__uset_rotationRemainderZ(this, jd2f(jd(jf(GDThreedBehavior__uget_rotationRemainderZ(this)) - jf(jd2f(jl2d(l_angleAdjustment))))));
            jr_tpop(jfm);
        } else {
        }
    }
    return 0;
}
GDThreedBehavior__m_setRotationZ_2 :: proc(this: i64, p_gdObject: i64, p_angleAdjustment: i64) -> i64 {
    l_gdObject: i64 = p_gdObject;
    l_angleAdjustment: i64 = p_angleAdjustment;
    jfm := jr_enter();
        l_rotationAnimation: i64 = jr_own(jr_aget(GDThreedBehavior__uget_rotationAnimationInterfaceArray(this), jgetf_animation(l_gdObject))); defer jr_ldrop(&l_rotationAnimation);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(l_angleAdjustment > 0)), jfm) {
            l_value: i64 = l_angleAdjustment;
            for jr_tv(jt(jb(l_value > 0)), jfm) {
                jm_nextRotationZ_0(l_rotationAnimation);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_value = jr_i16(l_value - 1);
            }
        } else {
            l_value: i64 = l_angleAdjustment;
            for jr_tv(jt(jb(l_value < 0)), jfm) {
                jm_previousRotationZ_0(l_rotationAnimation);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_value = jr_i16(l_value + 1);
            }
        }
    return 0;
}

