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
// jimport org.allbinary.logic.communication.log.LogUtil
// jimport org.allbinary.logic.string.StringMaker
// jimport org.allbinary.math.FrameUtil
// jimport org.allbinary.string.CommonStrings

// jclass ResetAnimationBehavior extends Object
ResetAnimationBehavior__sinit: i64 = 0;
ResetAnimationBehavior__sv_instance: i64 = 0;
ResetAnimationBehavior__sget_instance :: proc() -> i64 { if ResetAnimationBehavior__sinit != 1 { ResetAnimationBehavior__clinit(); if jexc != 0 { return 0; } } return jr_hold(ResetAnimationBehavior__sv_instance); }
ResetAnimationBehavior__sset_instance :: proc(v: i64) -> i64 { if ResetAnimationBehavior__sinit != 1 { ResetAnimationBehavior__clinit(); if jexc != 0 { return 0; } } jr_sset(&ResetAnimationBehavior__sv_instance, v); return v; }
ResetAnimationBehavior__sbody :: proc() -> i64 {
    jfm := jr_enter();
    jr_sset(&ResetAnimationBehavior__sv_instance, ResetAnimationBehavior__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
ResetAnimationBehavior__clinit :: proc() -> i64 {
    if ResetAnimationBehavior__sinit != 0 { return jr_classInitAgain(ResetAnimationBehavior__sinit, "org.allbinary.game.layer.ResetAnimationBehavior"); }
    ResetAnimationBehavior__sinit = 1;
    Object__clinit();
    if jexc != 0 { ResetAnimationBehavior__sinit = 2; return 0; }
    ResetAnimationBehavior__sbody();
    if jexc != 0 { ResetAnimationBehavior__sinit = 2; jr_classInitFailed(); }
    return 0;
}
ResetAnimationBehavior__initFields :: proc(this: i64) -> i64 {
    return 0;
}
ResetAnimationBehavior__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return ResetAnimationBehavior__initFields(this);
}
ResetAnimationBehavior__new_0 :: proc() -> i64 {
    if ResetAnimationBehavior__sinit != 1 { ResetAnimationBehavior__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_ResetAnimationBehavior, jsize_ResetAnimationBehavior);
    ResetAnimationBehavior__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
ResetAnimationBehavior__s_getInstance_0 :: proc() -> i64 {
    if ResetAnimationBehavior__sinit != 1 { ResetAnimationBehavior__clinit(); if jexc != 0 { return 0; } }
    jfm := jr_enter();
        { return jr_ret(ResetAnimationBehavior__sget_instance(), jfm); }
    return 0;
}
ResetAnimationBehavior__m_resetAnimation_2 :: proc(this: i64, p_indexedAnimationInterfaceArray: i64, p_animationIndex: i64) -> i64 {
    l_indexedAnimationInterfaceArray: i64 = p_indexedAnimationInterfaceArray;
    l_animationIndex: i64 = p_animationIndex;
    jfm := jr_enter();
    jbody: {
        jm_setFrame_1((jx(jr_aget(l_indexedAnimationInterfaceArray, l_animationIndex)) or_break jbody), 0);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}

