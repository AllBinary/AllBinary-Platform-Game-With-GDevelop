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
// jimport org.allbinary.animation.IndexedAnimation
// jimport org.allbinary.game.layout.GDObject
// jimport org.allbinary.string.CommonStrings

// jclass GDSingleAnimationBehavior extends GDAnimationBehaviorBase
// jfield GDSingleAnimationBehavior elapsedTime
GDSingleAnimationBehavior__sinit: i64 = 0;
GDSingleAnimationBehavior__sv_instance: i64 = 0;
GDSingleAnimationBehavior__sget_instance :: proc() -> i64 { if GDSingleAnimationBehavior__sinit != 1 { GDSingleAnimationBehavior__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDSingleAnimationBehavior__sv_instance); }
GDSingleAnimationBehavior__sset_instance :: proc(v: i64) -> i64 { if GDSingleAnimationBehavior__sinit != 1 { GDSingleAnimationBehavior__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDSingleAnimationBehavior__sv_instance, v); return v; }
GDSingleAnimationBehavior__sbody :: proc() -> i64 {
    jfm := jr_enter();
    jr_sset(&GDSingleAnimationBehavior__sv_instance, GDSingleAnimationBehavior__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDSingleAnimationBehavior__clinit :: proc() -> i64 {
    if GDSingleAnimationBehavior__sinit != 0 { return jr_classInitAgain(GDSingleAnimationBehavior__sinit, "org.allbinary.game.layer.GDSingleAnimationBehavior"); }
    GDSingleAnimationBehavior__sinit = 1;
    GDAnimationBehaviorBase__clinit();
    if jexc != 0 { GDSingleAnimationBehavior__sinit = 2; return 0; }
    GDSingleAnimationBehavior__sbody();
    if jexc != 0 { GDSingleAnimationBehavior__sinit = 2; jr_classInitFailed(); }
    return 0;
}
GDSingleAnimationBehavior__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDSingleAnimationBehavior__uset_elapsedTime(this, 0);
    jr_tpop(jfm);
    return 0;
}
GDSingleAnimationBehavior__init_0 :: proc(this: i64) -> i64 {
    GDAnimationBehaviorBase__init_0(this);
    if jexc != 0 { return 0; }
    return GDSingleAnimationBehavior__initFields(this);
}
GDSingleAnimationBehavior__new_0 :: proc() -> i64 {
    if GDSingleAnimationBehavior__sinit != 1 { GDSingleAnimationBehavior__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDSingleAnimationBehavior, jsize_GDSingleAnimationBehavior);
    GDSingleAnimationBehavior__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDSingleAnimationBehavior__s_getInstance_0 :: proc() -> i64 {
    if GDSingleAnimationBehavior__sinit != 1 { GDSingleAnimationBehavior__clinit(); if jexc != 0 { return 0; } }
    jfm := jr_enter();
        { return jr_ret(GDSingleAnimationBehavior__sget_instance(), jfm); }
    return 0;
}
GDSingleAnimationBehavior__m_animate_3 :: proc(this: i64, p_gdObject: i64, p_initIndexedAnimationInterfaceArray: i64, p_timeDelta: i64) -> i64 {
    l_gdObject: i64 = p_gdObject;
    l_initIndexedAnimationInterfaceArray: i64 = p_initIndexedAnimationInterfaceArray;
    l_timeDelta: i64 = p_timeDelta;
    jfm := jr_enter();
    jbody: {
        jtry_1: {
            GDSingleAnimationBehavior__uset_elapsedTime(this, jladd(GDSingleAnimationBehavior__uget_elapsedTime(this), l_timeDelta));
            jr_tpop(jfm);
            if jr_tv(jt(jb(GDSingleAnimationBehavior__uget_elapsedTime(this) > 200)), jfm) {
                GDSingleAnimationBehavior__uset_elapsedTime(this, jlsub(GDSingleAnimationBehavior__uget_elapsedTime(this), 200));
                jr_tpop(jfm);
                jm_nextFrame_0((jx(jr_aget(l_initIndexedAnimationInterfaceArray, jgetf_animation(l_gdObject))) or_break jtry_1));
                jr_tpop(jfm);
                if jexc != 0 { break jtry_1; }
            }
        }
        if jexc != 0 && (jr_catch(jcid_Exception)) {
            l_e: i64 = jr_excTake(); defer jr_ldrop(&l_e); jr_tpop(jfm);
            l_commonStrings: i64 = jr_own(CommonStrings__s_getInstance_0()); defer jr_ldrop(&l_commonStrings);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_put_4(GDSingleAnimationBehavior__uget_logUtil(this), (jx(jgetf_EXCEPTION(l_commonStrings)) or_break jbody), this, jr_str("animate"), l_e);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        if jexc != 0 { return 0; }
    }
    return 0;
}

