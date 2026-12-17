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
GDThreedBehavior__sinit: i64 = 0;
GDThreedBehavior__clinit :: proc() -> i64 {
    if GDThreedBehavior__sinit != 0 { return 0; }
    GDThreedBehavior__sinit = 1;
    GDTwodBehavior__clinit();
    return 0;
}
GDThreedBehavior__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDThreedBehavior__init_2 :: proc(this: i64, p_animationBehavior: i64, p_rotationAnimationInterfaceArray: i64) -> i64 {
    l_animationBehavior: i64 = p_animationBehavior;
    l_rotationAnimationInterfaceArray: i64 = p_rotationAnimationInterfaceArray;
        GDTwodBehavior__init_1(this, l_animationBehavior);
        if jexc != 0 { return 0; }
        GDThreedBehavior__initFields(this);
        GDThreedBehavior__uset_rotationAnimationInterfaceArray(this, l_rotationAnimationInterfaceArray);
    return 0;
}
GDThreedBehavior__new_2 :: proc(p_animationBehavior: i64, p_rotationAnimationInterfaceArray: i64) -> i64 {
    GDThreedBehavior__clinit();
    this := jnew(jcid_GDThreedBehavior, jsize_GDThreedBehavior);
    GDThreedBehavior__init_2(this, p_animationBehavior, p_rotationAnimationInterfaceArray);
    if jexc != 0 { return 0; }
    return this;
}
GDThreedBehavior__m_reset_2 :: proc(this: i64, p_gameLayer: i64, p_gdObject: i64) -> i64 {
    l_gameLayer: i64 = p_gameLayer;
    l_gdObject: i64 = p_gdObject;
        GDTwodBehavior__m_reset_2(this, l_gameLayer, l_gdObject);
        if jexc != 0 { return 0; }
        GDThreedBehavior__uset_rotationRemainderZ(this, jd(0.0));
    return 0;
}
GDThreedBehavior__m_updateRotation_2 :: proc(this: i64, p_gameLayer: i64, p_timeDelta: i64) -> i64 {
    l_gameLayer: i64 = p_gameLayer;
    l_timeDelta: i64 = p_timeDelta;
        GDTwodBehavior__m_updateRotation_2(this, l_gameLayer, l_timeDelta);
        if jexc != 0 { return 0; }
        l_gdObject: i64 = jgetf_gdObject(l_gameLayer);
        l_newPortion: i64 = (jd2f(jd(jf(jlmul(jgetf_rotationZP(l_gdObject), l_timeDelta)) / jf(jd(1000.0)))));
        GDThreedBehavior__uset_rotationRemainderZ(this, jd2f(jd(jf(GDThreedBehavior__uget_rotationRemainderZ(this)) + jf(l_newPortion))));
        l_angleAdjustment: i64 = jr_i16(jr_d2i(GDThreedBehavior__uget_rotationRemainderZ(this)));
        if jt(jb(l_angleAdjustment != 0)) {
            jsetf_angleP(l_gdObject, jr_i16((ji(jgetf_angleP(l_gdObject) + l_angleAdjustment))));
            jm_setRotationZ_2(this, l_gdObject, l_angleAdjustment);
            if jexc != 0 { return 0; }
            GDThreedBehavior__uset_rotationRemainderZ(this, jd2f(jd(jf(GDThreedBehavior__uget_rotationRemainderZ(this)) - jf(jd2f(jl2d(l_angleAdjustment))))));
        } else {
        }
    return 0;
}
GDThreedBehavior__m_setRotationZ_2 :: proc(this: i64, p_gdObject: i64, p_angleAdjustment: i64) -> i64 {
    l_gdObject: i64 = p_gdObject;
    l_angleAdjustment: i64 = p_angleAdjustment;
        l_rotationAnimation: i64 = jr_aget(GDThreedBehavior__uget_rotationAnimationInterfaceArray(this), jgetf_animation(l_gdObject));
        if jexc != 0 { return 0; }
        if jt(jb(l_angleAdjustment > 0)) {
            l_value: i64 = l_angleAdjustment;
            for jt(jb(l_value > 0)) {
                jm_nextRotationZ_0(l_rotationAnimation);
                if jexc != 0 { break; }
                l_value = jr_i16(l_value - 1);
            }
            if jexc != 0 { return 0; }
        } else {
            l_value: i64 = l_angleAdjustment;
            for jt(jb(l_value < 0)) {
                jm_previousRotationZ_0(l_rotationAnimation);
                if jexc != 0 { break; }
                l_value = jr_i16(l_value + 1);
            }
            if jexc != 0 { return 0; }
        }
    return 0;
}

