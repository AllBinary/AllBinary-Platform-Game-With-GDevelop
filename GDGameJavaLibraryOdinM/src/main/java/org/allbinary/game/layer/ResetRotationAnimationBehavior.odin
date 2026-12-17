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
ResetRotationAnimationBehavior__sinit: i64 = 0;
ResetRotationAnimationBehavior__sv_instance: i64 = 0;
ResetRotationAnimationBehavior__sget_instance :: proc() -> i64 { ResetRotationAnimationBehavior__clinit(); return ResetRotationAnimationBehavior__sv_instance; }
ResetRotationAnimationBehavior__sset_instance :: proc(v: i64) -> i64 { ResetRotationAnimationBehavior__clinit(); ResetRotationAnimationBehavior__sv_instance = v; return v; }
ResetRotationAnimationBehavior__clinit :: proc() -> i64 {
    if ResetRotationAnimationBehavior__sinit != 0 { return 0; }
    ResetRotationAnimationBehavior__sinit = 1;
    ResetAnimationBehavior__clinit();
    ResetRotationAnimationBehavior__sv_instance = ResetRotationAnimationBehavior__new_0();
    return 0;
}
ResetRotationAnimationBehavior__initFields :: proc(this: i64) -> i64 {
    ResetRotationAnimationBehavior__uset_frameUtil(this, FrameUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    return 0;
}
ResetRotationAnimationBehavior__init_0 :: proc(this: i64) -> i64 {
    ResetAnimationBehavior__init_0(this);
    if jexc != 0 { return 0; }
    return ResetRotationAnimationBehavior__initFields(this);
}
ResetRotationAnimationBehavior__new_0 :: proc() -> i64 {
    ResetRotationAnimationBehavior__clinit();
    this := jnew(jcid_ResetRotationAnimationBehavior, jsize_ResetRotationAnimationBehavior);
    ResetRotationAnimationBehavior__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
ResetRotationAnimationBehavior__s_getInstance_0 :: proc() -> i64 {
    ResetRotationAnimationBehavior__clinit();
        { return ResetRotationAnimationBehavior__sget_instance(); }
    return 0;
}
ResetRotationAnimationBehavior__m_resetAnimation_2 :: proc(this: i64, p_indexedAnimationInterfaceArray: i64, p_animationIndex: i64) -> i64 {
    l_indexedAnimationInterfaceArray: i64 = p_indexedAnimationInterfaceArray;
    l_animationIndex: i64 = p_animationIndex;
        jm_setFrame_1(jr_aget(l_indexedAnimationInterfaceArray, l_animationIndex), jm_getFrameForAngle_2(ResetRotationAnimationBehavior__uget_frameUtil(this), jr_i16(0), 1));
        if jexc != 0 { return 0; }
    return 0;
}

