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
GDNodeStatsFactory__sinit: i64 = 0;
GDNodeStatsFactory__sv_instance: i64 = 0;
GDNodeStatsFactory__sget_instance :: proc() -> i64 { GDNodeStatsFactory__clinit(); return GDNodeStatsFactory__sv_instance; }
GDNodeStatsFactory__sset_instance :: proc(v: i64) -> i64 { GDNodeStatsFactory__clinit(); GDNodeStatsFactory__sv_instance = v; return v; }
GDNodeStatsFactory__clinit :: proc() -> i64 {
    if GDNodeStatsFactory__sinit != 0 { return 0; }
    GDNodeStatsFactory__sinit = 1;
    BaseGDNodeStats__clinit();
    GDNodeStatsFactory__sv_instance = BaseGDNodeStats__new_0();
    return 0;
}
GDNodeStatsFactory__initFields :: proc(this: i64) -> i64 {
    GDNodeStatsFactory__uset_callCountGDNodeStats(this, CallCountGDNodeStats__new_0());
    if jexc != 0 { return 0; }
    GDNodeStatsFactory__uset_callStackGDNodeStats(this, CallStackGDNodeStats__new_0());
    if jexc != 0 { return 0; }
    return 0;
}
GDNodeStatsFactory__init_0 :: proc(this: i64) -> i64 {
    BaseGDNodeStats__init_0(this);
    if jexc != 0 { return 0; }
    return GDNodeStatsFactory__initFields(this);
}
GDNodeStatsFactory__new_0 :: proc() -> i64 {
    GDNodeStatsFactory__clinit();
    this := jnew(jcid_GDNodeStatsFactory, jsize_GDNodeStatsFactory);
    GDNodeStatsFactory__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDNodeStatsFactory__s_getInstance_0 :: proc() -> i64 {
    GDNodeStatsFactory__clinit();
        { return GDNodeStatsFactory__sget_instance(); }
    return 0;
}
GDNodeStatsFactory__m_reset_0 :: proc(this: i64) -> i64 {
        jm_reset_0(GDNodeStatsFactory__uget_callCountGDNodeStats(this));
        if jexc != 0 { return 0; }
        jm_reset_0(GDNodeStatsFactory__uget_callStackGDNodeStats(this));
        if jexc != 0 { return 0; }
    return 0;
}
GDNodeStatsFactory__m_push_2 :: proc(this: i64, p_index: i64, p_name: i64) -> i64 {
    l_index: i64 = p_index;
    l_name: i64 = p_name;
        jm_push_2(GDNodeStatsFactory__uget_callCountGDNodeStats(this), l_index, l_name);
        if jexc != 0 { return 0; }
        jm_push_2(GDNodeStatsFactory__uget_callStackGDNodeStats(this), l_index, l_name);
        if jexc != 0 { return 0; }
    return 0;
}
GDNodeStatsFactory__m_log_2 :: proc(this: i64, p_stringBuilder: i64, p_anyType: i64) -> i64 {
    l_stringBuilder: i64 = p_stringBuilder;
    l_anyType: i64 = p_anyType;
        jm_log_1(GDNodeStatsFactory__uget_callCountGDNodeStats(this), l_stringBuilder);
        if jexc != 0 { return 0; }
        jm_log_2(GDNodeStatsFactory__uget_callStackGDNodeStats(this), l_stringBuilder, l_anyType);
        if jexc != 0 { return 0; }
    return 0;
}

