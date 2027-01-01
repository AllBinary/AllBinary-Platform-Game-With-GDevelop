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

// jclass ScalableProcessor extends ScalableBaseProcessor
ScalableProcessor__sinit: i64 = 0;
ScalableProcessor__sv_instance: i64 = 0;
ScalableProcessor__sget_instance :: proc() -> i64 { if ScalableProcessor__sinit != 1 { ScalableProcessor__clinit(); if jexc != 0 { return 0; } } return jr_hold(ScalableProcessor__sv_instance); }
ScalableProcessor__sset_instance :: proc(v: i64) -> i64 { if ScalableProcessor__sinit != 1 { ScalableProcessor__clinit(); if jexc != 0 { return 0; } } jr_sset(&ScalableProcessor__sv_instance, v); return v; }
ScalableProcessor__sbody :: proc() -> i64 {
    jfm := jr_enter();
    jr_sset(&ScalableProcessor__sv_instance, ScalableProcessor__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
ScalableProcessor__clinit :: proc() -> i64 {
    if ScalableProcessor__sinit != 0 { return jr_classInitAgain(ScalableProcessor__sinit, "org.allbinary.game.layer.ScalableProcessor"); }
    ScalableProcessor__sinit = 1;
    ScalableBaseProcessor__clinit();
    if jexc != 0 { ScalableProcessor__sinit = 2; return 0; }
    ScalableProcessor__sbody();
    if jexc != 0 { ScalableProcessor__sinit = 2; jr_classInitFailed(); }
    return 0;
}
ScalableProcessor__initFields :: proc(this: i64) -> i64 {
    return 0;
}
ScalableProcessor__init_0 :: proc(this: i64) -> i64 {
    ScalableBaseProcessor__init_0(this);
    if jexc != 0 { return 0; }
    return ScalableProcessor__initFields(this);
}
ScalableProcessor__new_0 :: proc() -> i64 {
    if ScalableProcessor__sinit != 1 { ScalableProcessor__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_ScalableProcessor, jsize_ScalableProcessor);
    ScalableProcessor__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
ScalableProcessor__s_getInstance_0 :: proc() -> i64 {
    if ScalableProcessor__sinit != 1 { ScalableProcessor__clinit(); if jexc != 0 { return 0; } }
    jfm := jr_enter();
        { return jr_ret(ScalableProcessor__sget_instance(), jfm); }
    return 0;
}
ScalableProcessor__m_process_2 :: proc(this: i64, p_gameLayer: i64, p_initIndexedAnimationInterface: i64) -> i64 {
    l_gameLayer: i64 = p_gameLayer;
    l_initIndexedAnimationInterface: i64 = p_initIndexedAnimationInterface;
    jfm := jr_enter();
    jbody: {
        l_gdObject: i64 = jr_own(jgetf_gdObject(l_gameLayer)); defer jr_ldrop(&l_gdObject);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_setScale_2(l_initIndexedAnimationInterface, jgetf_scaleX(l_gdObject), (jx(jgetf_scaleY(l_gdObject)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}

