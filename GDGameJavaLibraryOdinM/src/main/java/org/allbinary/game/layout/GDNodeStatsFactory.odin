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
// jpackage org.allbinary.game.layout
// jimport org.allbinary.logic.string.StringMaker

// jclass GDNodeStatsFactory extends BaseGDNodeStats
// jfield GDNodeStatsFactory callCountGDNodeStats callStackGDNodeStats
// jref GDNodeStatsFactory callCountGDNodeStats callStackGDNodeStats
GDNodeStatsFactory__sinit: i64 = 0;
GDNodeStatsFactory__sv_instance: i64 = 0;
GDNodeStatsFactory__sget_instance :: proc() -> i64 { if GDNodeStatsFactory__sinit != 1 { GDNodeStatsFactory__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDNodeStatsFactory__sv_instance); }
GDNodeStatsFactory__sset_instance :: proc(v: i64) -> i64 { if GDNodeStatsFactory__sinit != 1 { GDNodeStatsFactory__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDNodeStatsFactory__sv_instance, v); return v; }
GDNodeStatsFactory__sbody :: proc() -> i64 {
    jfm := jr_enter();
    jr_sset(&GDNodeStatsFactory__sv_instance, BaseGDNodeStats__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDNodeStatsFactory__clinit :: proc() -> i64 {
    if GDNodeStatsFactory__sinit != 0 { return jr_classInitAgain(GDNodeStatsFactory__sinit, "org.allbinary.game.layout.GDNodeStatsFactory"); }
    GDNodeStatsFactory__sinit = 1;
    BaseGDNodeStats__clinit();
    if jexc != 0 { GDNodeStatsFactory__sinit = 2; return 0; }
    GDNodeStatsFactory__sbody();
    if jexc != 0 { GDNodeStatsFactory__sinit = 2; jr_classInitFailed(); }
    return 0;
}
GDNodeStatsFactory__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDNodeStatsFactory__uset_callCountGDNodeStats(this, CallCountGDNodeStats__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDNodeStatsFactory__uset_callStackGDNodeStats(this, CallStackGDNodeStats__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDNodeStatsFactory__init_0 :: proc(this: i64) -> i64 {
    BaseGDNodeStats__init_0(this);
    if jexc != 0 { return 0; }
    return GDNodeStatsFactory__initFields(this);
}
GDNodeStatsFactory__new_0 :: proc() -> i64 {
    if GDNodeStatsFactory__sinit != 1 { GDNodeStatsFactory__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDNodeStatsFactory, jsize_GDNodeStatsFactory);
    GDNodeStatsFactory__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDNodeStatsFactory__s_getInstance_0 :: proc() -> i64 {
    if GDNodeStatsFactory__sinit != 1 { GDNodeStatsFactory__clinit(); if jexc != 0 { return 0; } }
    jfm := jr_enter();
        { return jr_ret(GDNodeStatsFactory__sget_instance(), jfm); }
    return 0;
}
GDNodeStatsFactory__m_reset_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        jm_reset_0(GDNodeStatsFactory__uget_callCountGDNodeStats(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_reset_0(GDNodeStatsFactory__uget_callStackGDNodeStats(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDNodeStatsFactory__m_push_2 :: proc(this: i64, p_index: i64, p_name: i64) -> i64 {
    l_index: i64 = p_index;
    l_name: i64 = p_name;
    jfm := jr_enter();
        jm_push_2(GDNodeStatsFactory__uget_callCountGDNodeStats(this), l_index, l_name);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_push_2(GDNodeStatsFactory__uget_callStackGDNodeStats(this), l_index, l_name);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDNodeStatsFactory__m_log_2 :: proc(this: i64, p_stringBuilder: i64, p_anyType: i64) -> i64 {
    l_stringBuilder: i64 = p_stringBuilder;
    l_anyType: i64 = p_anyType;
    jfm := jr_enter();
        jm_log_1(GDNodeStatsFactory__uget_callCountGDNodeStats(this), l_stringBuilder);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_log_2(GDNodeStatsFactory__uget_callStackGDNodeStats(this), l_stringBuilder, l_anyType);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}

