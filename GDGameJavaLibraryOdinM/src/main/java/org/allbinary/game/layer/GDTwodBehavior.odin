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
// jimport org.allbinary.logic.communication.log.LogUtil
// jimport org.allbinary.logic.string.StringMaker

// jclass GDTwodBehavior extends Object
// jfield GDTwodBehavior animationBehavior rotationRemainder
GDTwodBehavior__sinit: i64 = 0;
GDTwodBehavior__clinit :: proc() -> i64 {
    if GDTwodBehavior__sinit != 0 { return 0; }
    GDTwodBehavior__sinit = 1;
    Object__clinit();
    return 0;
}
GDTwodBehavior__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDTwodBehavior__init_1 :: proc(this: i64, p_animationBehavior: i64) -> i64 {
    l_animationBehavior: i64 = p_animationBehavior;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDTwodBehavior__initFields(this);
        GDTwodBehavior__uset_animationBehavior(this, l_animationBehavior);
    return 0;
}
GDTwodBehavior__new_1 :: proc(p_animationBehavior: i64) -> i64 {
    GDTwodBehavior__clinit();
    this := jnew(jcid_GDTwodBehavior, jsize_GDTwodBehavior);
    GDTwodBehavior__init_1(this, p_animationBehavior);
    if jexc != 0 { return 0; }
    return this;
}
GDTwodBehavior__m_process_2 :: proc(this: i64, p_gdObject: i64, p_rotationAnimation: i64) -> i64 {
    l_gdObject: i64 = p_gdObject;
    l_rotationAnimation: i64 = p_rotationAnimation;
    return 0;
}
GDTwodBehavior__m_reset_2 :: proc(this: i64, p_gameLayer: i64, p_gdObject: i64) -> i64 {
    l_gameLayer: i64 = p_gameLayer;
    l_gdObject: i64 = p_gdObject;
        GDTwodBehavior__uset_rotationRemainder(this, jd(0.0));
        jm_set_2(GDTwodBehavior__uget_animationBehavior(this), l_gameLayer, l_gdObject);
        if jexc != 0 { return 0; }
    return 0;
}
GDTwodBehavior__m_updateRotation_2 :: proc(this: i64, p_gameLayer: i64, p_timeDelta: i64) -> i64 {
    l_gameLayer: i64 = p_gameLayer;
    l_timeDelta: i64 = p_timeDelta;
        l_gdObject: i64 = jgetf_gdObject(l_gameLayer);
        l_newPortion: i64 = (jd2f(jd(jf(jlmul(jgetf_rotationP(l_gdObject), l_timeDelta)) / jf(jd(1000.0)))));
        GDTwodBehavior__uset_rotationRemainder(this, jd2f(jd(jf(GDTwodBehavior__uget_rotationRemainder(this)) + jf(l_newPortion))));
        l_angleAdjustment: i64 = jr_i16(jr_d2i(GDTwodBehavior__uget_rotationRemainder(this)));
        if jt(jb(l_angleAdjustment != 0)) {
            l_adjustedAngle2: i64 = ji(jgetf_angleP(l_gdObject) + l_angleAdjustment);
            for jt(jb(l_adjustedAngle2 > 359)) {
                l_adjustedAngle2 = ji(l_adjustedAngle2 - 360);
            }
            for jt(jb(l_adjustedAngle2 < 0)) {
                l_adjustedAngle2 = ji(l_adjustedAngle2 + 360);
            }
            jm_setAngle_1(l_gdObject, jr_i16(l_adjustedAngle2));
            if jexc != 0 { return 0; }
            jsetf_angleP(l_gdObject, jr_i16(l_adjustedAngle2));
            jm_setRotation_2(jm_getAnimationBehavior_0(this), l_gameLayer, l_angleAdjustment);
            if jexc != 0 { return 0; }
            GDTwodBehavior__uset_rotationRemainder(this, jd2f(jd(jf(GDTwodBehavior__uget_rotationRemainder(this)) - jf(jd2f(jl2d(l_angleAdjustment))))));
        } else {
        }
    return 0;
}
GDTwodBehavior__m_getAnimationBehavior_0 :: proc(this: i64) -> i64 {
        { return GDTwodBehavior__uget_animationBehavior(this); }
    return 0;
}

