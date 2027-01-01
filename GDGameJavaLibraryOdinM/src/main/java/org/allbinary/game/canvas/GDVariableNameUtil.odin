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
// jpackage org.allbinary.game.canvas
// jimport org.allbinary.logic.NullUtil

// jclass GDVariableNameUtil extends Object
// jfield GDVariableNameUtil NOT_FOUND
// jref GDVariableNameUtil NOT_FOUND
GDVariableNameUtil__sinit: i64 = 0;
GDVariableNameUtil__sv_instance: i64 = 0;
GDVariableNameUtil__sget_instance :: proc() -> i64 { if GDVariableNameUtil__sinit != 1 { GDVariableNameUtil__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDVariableNameUtil__sv_instance); }
GDVariableNameUtil__sset_instance :: proc(v: i64) -> i64 { if GDVariableNameUtil__sinit != 1 { GDVariableNameUtil__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDVariableNameUtil__sv_instance, v); return v; }
GDVariableNameUtil__sbody :: proc() -> i64 {
    jfm := jr_enter();
    jr_sset(&GDVariableNameUtil__sv_instance, GDVariableNameUtil__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDVariableNameUtil__clinit :: proc() -> i64 {
    if GDVariableNameUtil__sinit != 0 { return jr_classInitAgain(GDVariableNameUtil__sinit, "org.allbinary.game.canvas.GDVariableNameUtil"); }
    GDVariableNameUtil__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDVariableNameUtil__sinit = 2; return 0; }
    GDVariableNameUtil__sbody();
    if jexc != 0 { GDVariableNameUtil__sinit = 2; jr_classInitFailed(); }
    return 0;
}
GDVariableNameUtil__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDVariableNameUtil__uset_NOT_FOUND(this, jgetf_NULL_OBJECT(NullUtil__s_getInstance_0()));
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDVariableNameUtil__s_getInstance_0 :: proc() -> i64 {
    if GDVariableNameUtil__sinit != 1 { GDVariableNameUtil__clinit(); if jexc != 0 { return 0; } }
    jfm := jr_enter();
        { return jr_ret(GDVariableNameUtil__sget_instance(), jfm); }
    return 0;
}
GDVariableNameUtil__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDVariableNameUtil__initFields(this);
    if jexc != 0 { return 0; }
    return 0;
}
GDVariableNameUtil__new_0 :: proc() -> i64 {
    if GDVariableNameUtil__sinit != 1 { GDVariableNameUtil__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDVariableNameUtil, jsize_GDVariableNameUtil);
    GDVariableNameUtil__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDVariableNameUtil__m_convert_2 :: proc(this: i64, p_old: i64, p_value: i64) -> i64 {
    l_old: i64 = p_old;
    l_value: i64 = p_value;
    jfm := jr_enter();
        { return jr_tv((jm_intValue_0((l_value)) if jt(jb(jisa(jclass(l_value), jcid_Number))) else l_old), jfm); }
    return 0;
}
GDVariableNameUtil__m_convert_b_2 :: proc(this: i64, p_old: i64, p_value: i64) -> i64 {
    l_old: i64 = p_old;
    l_value: i64 = p_value;
    jfm := jr_enter();
        { return jr_tv((jm_longValue_0((l_value)) if jt(jb(jisa(jclass(l_value), jcid_Number))) else l_old), jfm); }
    return 0;
}
GDVariableNameUtil__m_convert_c_2 :: proc(this: i64, p_old: i64, p_value: i64) -> i64 {
    l_old: i64 = p_old;
    l_value: i64 = p_value;
    jfm := jr_enter();
        { return jr_tv((jm_floatValue_0((l_value)) if jt(jb(jisa(jclass(l_value), jcid_Number))) else l_old), jfm); }
    return 0;
}
GDVariableNameUtil__m_convert_d_2 :: proc(this: i64, p_old: i64, p_value: i64) -> i64 {
    l_old: i64 = p_old;
    l_value: i64 = p_value;
    jfm := jr_enter();
        { return jr_tv((jm_doubleValue_0((l_value)) if jt(jb(jisa(jclass(l_value), jcid_Number))) else l_old), jfm); }
    return 0;
}
GDVariableNameUtil__m_convert_e_2 :: proc(this: i64, p_old: i64, p_value: i64) -> i64 {
    l_old: i64 = p_old;
    l_value: i64 = p_value;
    jfm := jr_enter();
        { return jr_tv((jm_booleanValue_0((l_value)) if jt(jb(jisa(jclass(l_value), jcid_Boolean))) else l_old), jfm); }
    return 0;
}
GDVariableNameUtil__m_arrayValue_2 :: proc(this: i64, p_current: i64, p_value: i64) -> i64 {
    l_current: i64 = p_current;
    l_value: i64 = p_value;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jt(jb(l_value != 0)) && jt(jb((jx(Object__m_getClass_0(l_current)) or_break jbody) == (jx(Object__m_getClass_0(l_value)) or_break jbody))))), jfm) {
            { return jr_ret(l_value, jfm); }
        }
        { return jr_ret(l_current, jfm); }
    }
    return 0;
}
GDVariableNameUtil__m_convert_f_2 :: proc(this: i64, p_old: i64, p_value: i64) -> i64 {
    l_old: i64 = p_old;
    l_value: i64 = p_value;
    jfm := jr_enter();
        { return jr_ret(jm_toString_0(l_value), jfm); }
    return 0;
}

