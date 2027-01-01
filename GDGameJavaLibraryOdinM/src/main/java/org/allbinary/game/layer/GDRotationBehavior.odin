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
// jimport org.allbinary.animation.AnimationInterfaceFactoryInterface
// jimport org.allbinary.animation.IndexedAnimation
// jimport org.allbinary.animation.NullRotationAnimationFactory
// jimport org.allbinary.animation.RotationAnimation
// jimport org.allbinary.game.layout.GDObject
// jimport org.allbinary.graphics.GraphicsStrings
// jimport org.allbinary.string.CommonStrings
// jimport org.allbinary.logic.string.StringMaker
// jimport org.allbinary.math.FrameUtil

// jclass GDRotationBehavior extends GDAnimationBehaviorBase
// jfield GDRotationBehavior frameUtil rotationAnimationInterfaceArrayP
// jref GDRotationBehavior frameUtil rotationAnimationInterfaceArrayP
GDRotationBehavior__sinit: i64 = 0;
GDRotationBehavior__clinit :: proc() -> i64 {
    if GDRotationBehavior__sinit != 0 { return jr_classInitAgain(GDRotationBehavior__sinit, "org.allbinary.game.layer.GDRotationBehavior"); }
    GDRotationBehavior__sinit = 1;
    GDAnimationBehaviorBase__clinit();
    if jexc != 0 { GDRotationBehavior__sinit = 2; }
    return 0;
}
GDRotationBehavior__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDRotationBehavior__uset_frameUtil(this, FrameUtil__s_getInstance_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDRotationBehavior__uset_rotationAnimationInterfaceArrayP(this, jgetf_NULL_ROTATION_ANIMATION_ARRAY(NullRotationAnimationFactory__s_getFactoryInstance_0()));
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDRotationBehavior__init_0 :: proc(this: i64) -> i64 {
    GDAnimationBehaviorBase__init_0(this);
    if jexc != 0 { return 0; }
    return GDRotationBehavior__initFields(this);
}
GDRotationBehavior__new_0 :: proc() -> i64 {
    if GDRotationBehavior__sinit != 1 { GDRotationBehavior__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDRotationBehavior, jsize_GDRotationBehavior);
    GDRotationBehavior__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDRotationBehavior__m_init_2 :: proc(this: i64, p_gdObject: i64, p_animationInterfaceFactoryInterfaceArray: i64) -> i64 {
    l_gdObject: i64 = p_gdObject;
    l_animationInterfaceFactoryInterfaceArray: i64 = p_animationInterfaceFactoryInterfaceArray;
    jfm := jr_enter();
    jbody: {
        l_size: i64 = jr_alen(l_animationInterfaceFactoryInterfaceArray);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_initIndexedAnimationInterfaceArray: i64 = jr_own(jr_newArrayR(l_size)); defer jr_ldrop(&l_initIndexedAnimationInterfaceArray);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            l_index: i64 = 0; jr_tpop(jfm);
            jfirst_1 := true;
            for {
                if !jfirst_1 {
                    l_index = ji(l_index + 1); jr_tpop(jfm);
                }
                jfirst_1 = false;
                if !jr_tv(jt(jb(l_index < l_size)), jfm) { break; }
            jtry_2: {
                jr_aset(l_initIndexedAnimationInterfaceArray, l_index, (jx(jm_getInstance_1((jx(jr_aget(l_animationInterfaceFactoryInterfaceArray, l_index)) or_break jtry_2), 0)) or_break jtry_2));
                jr_tpop(jfm);
                if jexc != 0 { break jtry_2; }
            }
            if jexc != 0 && (jr_catch(jcid_Exception)) {
                l_e: i64 = jr_excTake(); defer jr_ldrop(&l_e); jr_tpop(jfm);
                l_commonStrings: i64 = jr_own(CommonStrings__s_getInstance_0()); defer jr_ldrop(&l_commonStrings);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_put_4(GDRotationBehavior__uget_logUtil(this), jm_toString_0((jx(jm_appendint_1((jx(jm_append_1((jx(jm_append_1(StringMaker__new_0(), (jx(jm_toString_0((jx(jr_aget(l_animationInterfaceFactoryInterfaceArray, l_index)) or_break jbody))) or_break jbody))) or_break jbody), jr_str(" index: "))) or_break jbody), l_index)) or_break jbody)), this, (jx(jgetf_CONSTRUCTOR(l_commonStrings)) or_break jbody), l_e);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_put_4(GDRotationBehavior__uget_logUtil(this), jm_toString_0(l_gdObject), this, (jx(jgetf_CONSTRUCTOR(l_commonStrings)) or_break jbody), l_e);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            if jexc != 0 { return 0; }
            }
        }
        GDRotationBehavior__uset_rotationAnimationInterfaceArrayP(this, l_initIndexedAnimationInterfaceArray);
        jr_tpop(jfm);
        { return jr_ret(l_initIndexedAnimationInterfaceArray, jfm); }
    }
    return 0;
}
GDRotationBehavior__m_setAnimationArray_1 :: proc(this: i64, p_rotationAnimationInterfaceArray: i64) -> i64 {
    l_rotationAnimationInterfaceArray: i64 = p_rotationAnimationInterfaceArray;
    jfm := jr_enter();
        GDRotationBehavior__uset_rotationAnimationInterfaceArrayP(this, l_rotationAnimationInterfaceArray);
        jr_tpop(jfm);
    return 0;
}
GDRotationBehavior__m_getRotationAnimationInterfaceArray_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_ret(GDRotationBehavior__uget_rotationAnimationInterfaceArrayP(this), jfm); }
    return 0;
}
GDRotationBehavior__m_set_2 :: proc(this: i64, p_gameLayer: i64, p_gdObject: i64) -> i64 {
    l_gameLayer: i64 = p_gameLayer;
    l_gdObject: i64 = p_gdObject;
    jfm := jr_enter();
    jbody: {
        l_size: i64 = jr_alen(GDRotationBehavior__uget_rotationAnimationInterfaceArrayP(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            l_index: i64 = 0; jr_tpop(jfm);
            jfirst_4 := true;
            for {
                if !jfirst_4 {
                    l_index = ji(l_index + 1); jr_tpop(jfm);
                }
                jfirst_4 = false;
                if !jr_tv(jt(jb(l_index < l_size)), jfm) { break; }
            jm_setFrame_1((jx(jr_aget(GDRotationBehavior__uget_rotationAnimationInterfaceArrayP(this), l_index)) or_break jbody), (jx(jm_getFrameForAngle_2(GDRotationBehavior__uget_frameUtil(this), jr_i16(0), 1)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
    }
    return 0;
}
GDRotationBehavior__m_setRotation_2 :: proc(this: i64, p_gameLayer: i64, p_angleAdjustment: i64) -> i64 {
    l_gameLayer: i64 = p_gameLayer;
    l_angleAdjustment: i64 = p_angleAdjustment;
    jfm := jr_enter();
        l_gdObject: i64 = jr_own(jgetf_gdObject(l_gameLayer)); defer jr_ldrop(&l_gdObject);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_rotationAnimation: i64 = 0; defer jr_ldrop(&l_rotationAnimation);
        jr_lset(&l_rotationAnimation, jr_aget(GDRotationBehavior__uget_rotationAnimationInterfaceArrayP(this), jgetf_animation(l_gdObject)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(l_angleAdjustment > 0)), jfm) {
            l_value: i64 = l_angleAdjustment;
            for jr_tv(jt(jb(l_value > 0)), jfm) {
                jm_nextRotation_0(l_rotationAnimation);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_value = jr_i16(l_value - 1);
            }
        } else {
            l_value: i64 = l_angleAdjustment;
            for jr_tv(jt(jb(l_value < 0)), jfm) {
                jm_previousRotation_0(l_rotationAnimation);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_value = jr_i16(l_value + 1);
            }
        }
    return 0;
}
GDRotationBehavior__m_toString_2 :: proc(this: i64, p_gdObject: i64, p_stringBuffer: i64) -> i64 {
    l_gdObject: i64 = p_gdObject;
    l_stringBuffer: i64 = p_stringBuffer;
    jfm := jr_enter();
    jbody: {
        l_rotationAnimation: i64 = jr_own(jr_aget(GDRotationBehavior__uget_rotationAnimationInterfaceArrayP(this), jgetf_animation(l_gdObject))); defer jr_ldrop(&l_rotationAnimation);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_appendint_1((jx(jm_append_1(l_stringBuffer, (jx(jgetf_ANGLE(GraphicsStrings__s_getInstance_0())) or_break jbody))) or_break jbody), (jx(jm_getAngle_0((jx(jm_getAngleInfoP_0(l_rotationAnimation)) or_break jbody))) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}

