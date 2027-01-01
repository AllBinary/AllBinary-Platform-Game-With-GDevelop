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
// jimport org.allbinary.game.layout.GDObject
// jimport org.allbinary.string.CommonStrings
// jimport org.allbinary.logic.string.StringMaker
// jimport org.allbinary.logic.communication.log.LogUtil

// jclass GDAnimationBehaviorBase extends Object
// jfield GDAnimationBehaviorBase logUtil
// jref GDAnimationBehaviorBase logUtil
GDAnimationBehaviorBase__sinit: i64 = 0;
GDAnimationBehaviorBase__sv_instance: i64 = 0;
GDAnimationBehaviorBase__sget_instance :: proc() -> i64 { if GDAnimationBehaviorBase__sinit != 1 { GDAnimationBehaviorBase__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDAnimationBehaviorBase__sv_instance); }
GDAnimationBehaviorBase__sset_instance :: proc(v: i64) -> i64 { if GDAnimationBehaviorBase__sinit != 1 { GDAnimationBehaviorBase__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDAnimationBehaviorBase__sv_instance, v); return v; }
GDAnimationBehaviorBase__sbody :: proc() -> i64 {
    jfm := jr_enter();
    jr_sset(&GDAnimationBehaviorBase__sv_instance, GDAnimationBehaviorBase__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDAnimationBehaviorBase__clinit :: proc() -> i64 {
    if GDAnimationBehaviorBase__sinit != 0 { return jr_classInitAgain(GDAnimationBehaviorBase__sinit, "org.allbinary.game.layer.GDAnimationBehaviorBase"); }
    GDAnimationBehaviorBase__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDAnimationBehaviorBase__sinit = 2; return 0; }
    GDAnimationBehaviorBase__sbody();
    if jexc != 0 { GDAnimationBehaviorBase__sinit = 2; jr_classInitFailed(); }
    return 0;
}
GDAnimationBehaviorBase__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDAnimationBehaviorBase__uset_logUtil(this, LogUtil__s_getInstance_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDAnimationBehaviorBase__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GDAnimationBehaviorBase__initFields(this);
}
GDAnimationBehaviorBase__new_0 :: proc() -> i64 {
    if GDAnimationBehaviorBase__sinit != 1 { GDAnimationBehaviorBase__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDAnimationBehaviorBase, jsize_GDAnimationBehaviorBase);
    GDAnimationBehaviorBase__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDAnimationBehaviorBase__s_getInstance_0 :: proc() -> i64 {
    if GDAnimationBehaviorBase__sinit != 1 { GDAnimationBehaviorBase__clinit(); if jexc != 0 { return 0; } }
    jfm := jr_enter();
        { return jr_ret(GDAnimationBehaviorBase__sget_instance(), jfm); }
    return 0;
}
GDAnimationBehaviorBase__m_init_2 :: proc(this: i64, p_gdObject: i64, p_animationInterfaceFactoryInterfaceArray: i64) -> i64 {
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
                jr_aset(l_initIndexedAnimationInterfaceArray, l_index, (jx(jm_getInstance_1((jx(jr_aget(l_animationInterfaceFactoryInterfaceArray, l_index)) or_break jtry_2), (jx(jm_hashCode_0(l_gdObject)) or_break jtry_2))) or_break jtry_2));
                jr_tpop(jfm);
                if jexc != 0 { break jtry_2; }
            }
            if jexc != 0 && (jr_catch(jcid_Exception)) {
                l_e: i64 = jr_excTake(); defer jr_ldrop(&l_e); jr_tpop(jfm);
                l_commonStrings: i64 = jr_own(CommonStrings__s_getInstance_0()); defer jr_ldrop(&l_commonStrings);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_put_4(GDAnimationBehaviorBase__uget_logUtil(this), jm_toString_0((jx(jm_appendint_1((jx(jm_append_1((jx(jm_append_1(StringMaker__new_0(), (jx(jm_toString_0((jx(jr_aget(l_animationInterfaceFactoryInterfaceArray, l_index)) or_break jbody))) or_break jbody))) or_break jbody), jr_str(" index: "))) or_break jbody), l_index)) or_break jbody)), this, (jx(jgetf_CONSTRUCTOR(l_commonStrings)) or_break jbody), l_e);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_put_4(GDAnimationBehaviorBase__uget_logUtil(this), jm_toString_0(l_gdObject), this, (jx(jgetf_CONSTRUCTOR(l_commonStrings)) or_break jbody), l_e);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            if jexc != 0 { return 0; }
            }
        }
        { return jr_ret(l_initIndexedAnimationInterfaceArray, jfm); }
    }
    return 0;
}
GDAnimationBehaviorBase__m_setAnimationArray_1 :: proc(this: i64, p_rotationAnimationInterfaceArray: i64) -> i64 {
    l_rotationAnimationInterfaceArray: i64 = p_rotationAnimationInterfaceArray;
    return 0;
}
GDAnimationBehaviorBase__m_hasFocus_0 :: proc(this: i64) -> i64 {
        { return 0; }
    return 0;
}
GDAnimationBehaviorBase__m_setFocus_1 :: proc(this: i64, p_focused: i64) -> i64 {
    l_focused: i64 = p_focused;
    return 0;
}
GDAnimationBehaviorBase__m_add_1 :: proc(this: i64, p_gameLayer: i64) -> i64 {
    l_gameLayer: i64 = p_gameLayer;
    return 0;
}
GDAnimationBehaviorBase__m_set_2 :: proc(this: i64, p_gameLayer: i64, p_gdObject: i64) -> i64 {
    l_gameLayer: i64 = p_gameLayer;
    l_gdObject: i64 = p_gdObject;
    return 0;
}
GDAnimationBehaviorBase__m_setRotation_2 :: proc(this: i64, p_gameLayer: i64, p_angleAdjustment: i64) -> i64 {
    l_gameLayer: i64 = p_gameLayer;
    l_angleAdjustment: i64 = p_angleAdjustment;
    return 0;
}
GDAnimationBehaviorBase__m_animate_3 :: proc(this: i64, p_gdObject: i64, p_initIndexedAnimationInterfaceArray: i64, p_timeDelta: i64) -> i64 {
    l_gdObject: i64 = p_gdObject;
    l_initIndexedAnimationInterfaceArray: i64 = p_initIndexedAnimationInterfaceArray;
    l_timeDelta: i64 = p_timeDelta;
    return 0;
}
GDAnimationBehaviorBase__m_toString_2 :: proc(this: i64, p_gdObject: i64, p_stringBuffer: i64) -> i64 {
    l_gdObject: i64 = p_gdObject;
    l_stringBuffer: i64 = p_stringBuffer;
    return 0;
}

