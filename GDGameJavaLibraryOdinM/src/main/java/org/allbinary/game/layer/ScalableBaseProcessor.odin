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

// jclass ScalableBaseProcessor extends Object
ScalableBaseProcessor__sinit: i64 = 0;
ScalableBaseProcessor__sv_instance: i64 = 0;
ScalableBaseProcessor__sget_instance :: proc() -> i64 { if ScalableBaseProcessor__sinit != 1 { ScalableBaseProcessor__clinit(); if jexc != 0 { return 0; } } return jr_hold(ScalableBaseProcessor__sv_instance); }
ScalableBaseProcessor__sset_instance :: proc(v: i64) -> i64 { if ScalableBaseProcessor__sinit != 1 { ScalableBaseProcessor__clinit(); if jexc != 0 { return 0; } } jr_sset(&ScalableBaseProcessor__sv_instance, v); return v; }
ScalableBaseProcessor__sbody :: proc() -> i64 {
    jfm := jr_enter();
    jr_sset(&ScalableBaseProcessor__sv_instance, ScalableBaseProcessor__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
ScalableBaseProcessor__clinit :: proc() -> i64 {
    if ScalableBaseProcessor__sinit != 0 { return jr_classInitAgain(ScalableBaseProcessor__sinit, "org.allbinary.game.layer.ScalableBaseProcessor"); }
    ScalableBaseProcessor__sinit = 1;
    Object__clinit();
    if jexc != 0 { ScalableBaseProcessor__sinit = 2; return 0; }
    ScalableBaseProcessor__sbody();
    if jexc != 0 { ScalableBaseProcessor__sinit = 2; jr_classInitFailed(); }
    return 0;
}
ScalableBaseProcessor__initFields :: proc(this: i64) -> i64 {
    return 0;
}
ScalableBaseProcessor__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return ScalableBaseProcessor__initFields(this);
}
ScalableBaseProcessor__new_0 :: proc() -> i64 {
    if ScalableBaseProcessor__sinit != 1 { ScalableBaseProcessor__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_ScalableBaseProcessor, jsize_ScalableBaseProcessor);
    ScalableBaseProcessor__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
ScalableBaseProcessor__s_getInstance_0 :: proc() -> i64 {
    if ScalableBaseProcessor__sinit != 1 { ScalableBaseProcessor__clinit(); if jexc != 0 { return 0; } }
    jfm := jr_enter();
        { return jr_ret(ScalableBaseProcessor__sget_instance(), jfm); }
    return 0;
}
ScalableBaseProcessor__m_process_2 :: proc(this: i64, p_gameLayer: i64, p_initIndexedAnimationInterface: i64) -> i64 {
    l_gameLayer: i64 = p_gameLayer;
    l_initIndexedAnimationInterface: i64 = p_initIndexedAnimationInterface;
    return 0;
}

