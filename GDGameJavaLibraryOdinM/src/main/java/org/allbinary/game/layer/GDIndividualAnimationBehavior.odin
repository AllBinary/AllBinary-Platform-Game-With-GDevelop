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
// jimport org.allbinary.animation.IndexedAnimationBehavior
// jimport org.allbinary.game.layout.GDObject
// jimport org.allbinary.string.CommonStrings

// jclass GDIndividualAnimationBehavior extends GDAnimationBehaviorBase
GDIndividualAnimationBehavior__sinit: i64 = 0;
GDIndividualAnimationBehavior__sv_instance: i64 = 0;
GDIndividualAnimationBehavior__sget_instance :: proc() -> i64 { if GDIndividualAnimationBehavior__sinit != 1 { GDIndividualAnimationBehavior__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDIndividualAnimationBehavior__sv_instance); }
GDIndividualAnimationBehavior__sset_instance :: proc(v: i64) -> i64 { if GDIndividualAnimationBehavior__sinit != 1 { GDIndividualAnimationBehavior__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDIndividualAnimationBehavior__sv_instance, v); return v; }
GDIndividualAnimationBehavior__sbody :: proc() -> i64 {
    jfm := jr_enter();
    jr_sset(&GDIndividualAnimationBehavior__sv_instance, GDIndividualAnimationBehavior__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDIndividualAnimationBehavior__clinit :: proc() -> i64 {
    if GDIndividualAnimationBehavior__sinit != 0 { return jr_classInitAgain(GDIndividualAnimationBehavior__sinit, "org.allbinary.game.layer.GDIndividualAnimationBehavior"); }
    GDIndividualAnimationBehavior__sinit = 1;
    GDAnimationBehaviorBase__clinit();
    if jexc != 0 { GDIndividualAnimationBehavior__sinit = 2; return 0; }
    GDIndividualAnimationBehavior__sbody();
    if jexc != 0 { GDIndividualAnimationBehavior__sinit = 2; jr_classInitFailed(); }
    return 0;
}
GDIndividualAnimationBehavior__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDIndividualAnimationBehavior__init_0 :: proc(this: i64) -> i64 {
    GDAnimationBehaviorBase__init_0(this);
    if jexc != 0 { return 0; }
    return GDIndividualAnimationBehavior__initFields(this);
}
GDIndividualAnimationBehavior__new_0 :: proc() -> i64 {
    if GDIndividualAnimationBehavior__sinit != 1 { GDIndividualAnimationBehavior__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDIndividualAnimationBehavior, jsize_GDIndividualAnimationBehavior);
    GDIndividualAnimationBehavior__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDIndividualAnimationBehavior__s_getInstance_0 :: proc() -> i64 {
    if GDIndividualAnimationBehavior__sinit != 1 { GDIndividualAnimationBehavior__clinit(); if jexc != 0 { return 0; } }
    jfm := jr_enter();
        { return jr_ret(GDIndividualAnimationBehavior__sget_instance(), jfm); }
    return 0;
}
GDIndividualAnimationBehavior__s_hasAnimationEnded_1 :: proc(p_current: i64) -> i64 {
    if GDIndividualAnimationBehavior__sinit != 1 { GDIndividualAnimationBehavior__clinit(); if jexc != 0 { return 0; } }
    l_current: i64 = p_current;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jt(jnot((jx(jm_isLastFrame_0(l_current)) or_break jbody))) || jt(jnot((jb(jisa(jclass((jx(jm_getAnimationBehavior_0(l_current)) or_break jbody)), jcid_IndexedAnimationBehavior))))))), jfm) {
            { return 0; }
        }
        l_behavior: i64 = jr_own(jm_getAnimationBehavior_0(l_current)); defer jr_ldrop(&l_behavior);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_tv(jb(jt(jb(jgetf_loopTotal(l_behavior) >= 0)) && jt(jb(jgetf_elapsedTime(l_behavior) >= jgetf_frameDelayTime(l_behavior)))), jfm); }
    }
    return 0;
}
GDIndividualAnimationBehavior__m_animate_3 :: proc(this: i64, p_gdObject: i64, p_initIndexedAnimationInterfaceArray: i64, p_timeDelta: i64) -> i64 {
    l_gdObject: i64 = p_gdObject;
    l_initIndexedAnimationInterfaceArray: i64 = p_initIndexedAnimationInterfaceArray;
    l_timeDelta: i64 = p_timeDelta;
    jfm := jr_enter();
    jbody: {
        jtry_1: {
            if jr_tv(jt(jb(jt(jb(l_timeDelta <= 0)) || jt(jb(jf((jx(jgetf_timeScale(l_gdObject)) or_break jtry_1)) == jf(jd(0.0)))))), jfm) {
                { return 0; }
            }
            l_indexedAnimation: i64 = jr_own(jr_aget(l_initIndexedAnimationInterfaceArray, jgetf_animation(l_gdObject))); defer jr_ldrop(&l_indexedAnimation);
            jr_tpop(jfm);
            if jexc != 0 { break jtry_1; }
            l_expected: i64 = jm_animationFrameCount_0(l_gdObject);
            jr_tpop(jfm);
            if jexc != 0 { break jtry_1; }
            if jr_tv(jt(jb(jt(jb(l_expected > 0)) && jt(jb(l_expected != (jx(jm_getSize_0(l_indexedAnimation)) or_break jtry_1))))), jfm) {
                { return 0; }
            }
            l_timing: i64 = jr_own(jm_getAnimationBehavior_0(l_indexedAnimation)); defer jr_ldrop(&l_timing);
            jr_tpop(jfm);
            if jexc != 0 { break jtry_1; }
            l_forward: i64 = jb(jf(jgetf_timeScale(l_gdObject)) > jf(jd(0.0)));
            jr_tpop(jfm);
            if jexc != 0 { break jtry_1; }
            l_looping: i64 = jb(jgetf_loopTotal(l_timing) < 0);
            jr_tpop(jfm);
            if jexc != 0 { break jtry_1; }
            l_delay: i64 = jgetf_frameDelayTime(l_timing);
            jr_tpop(jfm);
            if jexc != 0 { break jtry_1; }
            l_scaledDelta: i64 = Math__s_round_1(jd(jf(jl2d(l_timeDelta)) * jf(jr_dabs(jgetf_timeScale(l_gdObject)))));
            jr_tpop(jfm);
            if jexc != 0 { break jtry_1; }
            l_elapsed: i64 = jladd(jr_lmin(jgetf_elapsedTime(l_timing), jlsub(Long__sget_MAX_VALUE(), l_scaledDelta)), l_scaledDelta);
            jr_tpop(jfm);
            if jexc != 0 { break jtry_1; }
            l_steps: i64 = (jldiv(l_elapsed, l_delay) if jt(jb(l_delay > 0)) else 1);
            jr_tpop(jfm);
            if jexc != 0 { break jtry_1; }
            jsetf_elapsedTime(l_timing, ((jx(jlrem(l_elapsed, l_delay)) or_break jtry_1) if jt(jb(l_delay > 0)) else 0));
            jr_tpop(jfm);
            if jexc != 0 { break jtry_1; }
            l_size: i64 = jm_getSize_0(l_indexedAnimation);
            jr_tpop(jfm);
            if jexc != 0 { break jtry_1; }
            if jr_tv(jt(jb(jt(l_looping) && jt(jb(l_size > 0)))), jfm) {
                l_steps = jlrem(l_steps, l_size);
                jr_tpop(jfm);
                if jexc != 0 { break jtry_1; }
            } else {
                l_steps = jr_lmin(l_steps, jr_lmax(1, l_size));
                jr_tpop(jfm);
            }
            for jr_tv(jt(jb(l_steps > 0)), jfm) {
                if jr_tv(jt(jb(jt(jb(jt(jnot(l_looping)) && jt(l_forward))) && jt((jx(jm_isLastFrame_0(l_indexedAnimation)) or_break jtry_1)))), jfm) {
                    jsetf_elapsedTime(l_timing, l_delay);
                    jr_tpop(jfm);
                    if jexc != 0 { break jtry_1; }
                    { break; }
                }
                if jr_tv(jt(l_forward), jfm) {
                    jm_nextFrame_0(l_indexedAnimation);
                    jr_tpop(jfm);
                    if jexc != 0 { break jtry_1; }
                } else {
                    jm_previousFrame_0(l_indexedAnimation);
                    jr_tpop(jfm);
                    if jexc != 0 { break jtry_1; }
                }
                l_steps = jlsub(l_steps, 1);
            }
        }
        if jexc != 0 && (jr_catch(jcid_Exception)) {
            l_e: i64 = jr_excTake(); defer jr_ldrop(&l_e); jr_tpop(jfm);
            l_commonStrings: i64 = jr_own(CommonStrings__s_getInstance_0()); defer jr_ldrop(&l_commonStrings);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_put_4(GDIndividualAnimationBehavior__uget_logUtil(this), (jx(jgetf_EXCEPTION(l_commonStrings)) or_break jbody), this, jr_str("animate"), l_e);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        if jexc != 0 { return 0; }
    }
    return 0;
}

