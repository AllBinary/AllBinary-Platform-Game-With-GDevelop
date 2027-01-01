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
// jimport org.allbinary.animation.IndexedAnimation
// jimport org.allbinary.math.FrameUtil

// jclass ResetRotationAnimationBehavior extends ResetAnimationBehavior
// jfield ResetRotationAnimationBehavior frameUtil
// jref ResetRotationAnimationBehavior frameUtil
ResetRotationAnimationBehavior__sinit: i64 = 0;
ResetRotationAnimationBehavior__sv_instance: i64 = 0;
ResetRotationAnimationBehavior__sget_instance :: proc() -> i64 { if ResetRotationAnimationBehavior__sinit != 1 { ResetRotationAnimationBehavior__clinit(); if jexc != 0 { return 0; } } return jr_hold(ResetRotationAnimationBehavior__sv_instance); }
ResetRotationAnimationBehavior__sset_instance :: proc(v: i64) -> i64 { if ResetRotationAnimationBehavior__sinit != 1 { ResetRotationAnimationBehavior__clinit(); if jexc != 0 { return 0; } } jr_sset(&ResetRotationAnimationBehavior__sv_instance, v); return v; }
ResetRotationAnimationBehavior__sbody :: proc() -> i64 {
    jfm := jr_enter();
    jr_sset(&ResetRotationAnimationBehavior__sv_instance, ResetRotationAnimationBehavior__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
ResetRotationAnimationBehavior__clinit :: proc() -> i64 {
    if ResetRotationAnimationBehavior__sinit != 0 { return jr_classInitAgain(ResetRotationAnimationBehavior__sinit, "org.allbinary.game.layer.ResetRotationAnimationBehavior"); }
    ResetRotationAnimationBehavior__sinit = 1;
    ResetAnimationBehavior__clinit();
    if jexc != 0 { ResetRotationAnimationBehavior__sinit = 2; return 0; }
    ResetRotationAnimationBehavior__sbody();
    if jexc != 0 { ResetRotationAnimationBehavior__sinit = 2; jr_classInitFailed(); }
    return 0;
}
ResetRotationAnimationBehavior__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    ResetRotationAnimationBehavior__uset_frameUtil(this, FrameUtil__s_getInstance_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
ResetRotationAnimationBehavior__init_0 :: proc(this: i64) -> i64 {
    ResetAnimationBehavior__init_0(this);
    if jexc != 0 { return 0; }
    return ResetRotationAnimationBehavior__initFields(this);
}
ResetRotationAnimationBehavior__new_0 :: proc() -> i64 {
    if ResetRotationAnimationBehavior__sinit != 1 { ResetRotationAnimationBehavior__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_ResetRotationAnimationBehavior, jsize_ResetRotationAnimationBehavior);
    ResetRotationAnimationBehavior__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
ResetRotationAnimationBehavior__s_getInstance_0 :: proc() -> i64 {
    if ResetRotationAnimationBehavior__sinit != 1 { ResetRotationAnimationBehavior__clinit(); if jexc != 0 { return 0; } }
    jfm := jr_enter();
        { return jr_ret(ResetRotationAnimationBehavior__sget_instance(), jfm); }
    return 0;
}
ResetRotationAnimationBehavior__m_resetAnimation_2 :: proc(this: i64, p_indexedAnimationInterfaceArray: i64, p_animationIndex: i64) -> i64 {
    l_indexedAnimationInterfaceArray: i64 = p_indexedAnimationInterfaceArray;
    l_animationIndex: i64 = p_animationIndex;
    jfm := jr_enter();
    jbody: {
        jm_setFrame_1((jx(jr_aget(l_indexedAnimationInterfaceArray, l_animationIndex)) or_break jbody), (jx(jm_getFrameForAngle_2(ResetRotationAnimationBehavior__uget_frameUtil(this), jr_i16(0), 1)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}

