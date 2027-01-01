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
// jpackage org.allbinary.game.layer.special
// jimport org.allbinary.game.layer.CollidableCompositeLayer

// jclass TempGameLayerUtil extends Object
// jfield TempGameLayerUtil gameLayerArray
// jref TempGameLayerUtil gameLayerArray
TempGameLayerUtil__sinit: i64 = 0;
TempGameLayerUtil__sv_instance: i64 = 0;
TempGameLayerUtil__sget_instance :: proc() -> i64 { if TempGameLayerUtil__sinit != 1 { TempGameLayerUtil__clinit(); if jexc != 0 { return 0; } } return jr_hold(TempGameLayerUtil__sv_instance); }
TempGameLayerUtil__sset_instance :: proc(v: i64) -> i64 { if TempGameLayerUtil__sinit != 1 { TempGameLayerUtil__clinit(); if jexc != 0 { return 0; } } jr_sset(&TempGameLayerUtil__sv_instance, v); return v; }
TempGameLayerUtil__sbody :: proc() -> i64 {
    jfm := jr_enter();
    jr_sset(&TempGameLayerUtil__sv_instance, TempGameLayerUtil__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
TempGameLayerUtil__clinit :: proc() -> i64 {
    if TempGameLayerUtil__sinit != 0 { return jr_classInitAgain(TempGameLayerUtil__sinit, "org.allbinary.game.layer.special.TempGameLayerUtil"); }
    TempGameLayerUtil__sinit = 1;
    Object__clinit();
    if jexc != 0 { TempGameLayerUtil__sinit = 2; return 0; }
    TempGameLayerUtil__sbody();
    if jexc != 0 { TempGameLayerUtil__sinit = 2; jr_classInitFailed(); }
    return 0;
}
TempGameLayerUtil__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    TempGameLayerUtil__uset_gameLayerArray(this, jr_newArrayR(5));
    jr_tpop(jfm);
    return 0;
}
TempGameLayerUtil__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return TempGameLayerUtil__initFields(this);
}
TempGameLayerUtil__new_0 :: proc() -> i64 {
    if TempGameLayerUtil__sinit != 1 { TempGameLayerUtil__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_TempGameLayerUtil, jsize_TempGameLayerUtil);
    TempGameLayerUtil__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
TempGameLayerUtil__s_getInstance_0 :: proc() -> i64 {
    if TempGameLayerUtil__sinit != 1 { TempGameLayerUtil__clinit(); if jexc != 0 { return 0; } }
    jfm := jr_enter();
        { return jr_ret(TempGameLayerUtil__sget_instance(), jfm); }
    return 0;
}
TempGameLayerUtil__m_clear_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        if true {
            l_index: i64 = 0; jr_tpop(jfm);
            jfirst_1 := true;
            for {
                if !jfirst_1 {
                    l_index = ji(l_index + 1); jr_tpop(jfm);
                }
                jfirst_1 = false;
                if !jr_tv(jt(jb(l_index < 5)), jfm) { break; }
            jr_aset(TempGameLayerUtil__uget_gameLayerArray(this), l_index, 0);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
    return 0;
}
TempGameLayerUtil__m_clear2_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        jm_clear_0(this);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}

