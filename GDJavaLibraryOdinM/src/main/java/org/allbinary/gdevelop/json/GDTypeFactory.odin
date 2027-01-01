/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.gdevelop.json
// jimport org.allbinary.logic.string.StringUtil

// jclass GDTypeFactory extends Object
// jfield GDTypeFactory STRING NUMBER BOOLEAN STRUCTURE ARRAY
// jref GDTypeFactory STRING NUMBER BOOLEAN STRUCTURE ARRAY
GDTypeFactory__sinit: i64 = 0;
GDTypeFactory__sv_instance: i64 = 0;
GDTypeFactory__sget_instance :: proc() -> i64 { if GDTypeFactory__sinit != 1 { GDTypeFactory__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDTypeFactory__sv_instance); }
GDTypeFactory__sset_instance :: proc(v: i64) -> i64 { if GDTypeFactory__sinit != 1 { GDTypeFactory__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDTypeFactory__sv_instance, v); return v; }
GDTypeFactory__sbody :: proc() -> i64 {
    jfm := jr_enter();
    jr_sset(&GDTypeFactory__sv_instance, GDTypeFactory__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDTypeFactory__clinit :: proc() -> i64 {
    if GDTypeFactory__sinit != 0 { return jr_classInitAgain(GDTypeFactory__sinit, "org.allbinary.gdevelop.json.GDTypeFactory"); }
    GDTypeFactory__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDTypeFactory__sinit = 2; return 0; }
    GDTypeFactory__sbody();
    if jexc != 0 { GDTypeFactory__sinit = 2; jr_classInitFailed(); }
    return 0;
}
GDTypeFactory__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDTypeFactory__uset_STRING(this, jr_str("String"));
    jr_tpop(jfm);
    GDTypeFactory__uset_NUMBER(this, jr_str("Number"));
    jr_tpop(jfm);
    GDTypeFactory__uset_BOOLEAN(this, jr_str("Boolean"));
    jr_tpop(jfm);
    GDTypeFactory__uset_STRUCTURE(this, jr_str("Structure"));
    jr_tpop(jfm);
    GDTypeFactory__uset_ARRAY(this, jr_str("Array"));
    jr_tpop(jfm);
    return 0;
}
GDTypeFactory__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GDTypeFactory__initFields(this);
}
GDTypeFactory__new_0 :: proc() -> i64 {
    if GDTypeFactory__sinit != 1 { GDTypeFactory__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDTypeFactory, jsize_GDTypeFactory);
    GDTypeFactory__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDTypeFactory__s_getInstance_0 :: proc() -> i64 {
    if GDTypeFactory__sinit != 1 { GDTypeFactory__clinit(); if jexc != 0 { return 0; } }
    jfm := jr_enter();
        { return jr_ret(GDTypeFactory__sget_instance(), jfm); }
    return 0;
}
GDTypeFactory__m_get_1 :: proc(this: i64, p_type: i64) -> i64 {
    l_type: i64 = p_type;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb((jx(jm_compareTo_1(GDTypeFactory__uget_STRING(this), l_type)) or_break jbody) == 0)), jfm) {
            { return jr_ret(GDTypeFactory__uget_STRING(this), jfm); }
        } else if jr_tv(jt(jb((jx(jm_compareTo_1(GDTypeFactory__uget_NUMBER(this), l_type)) or_break jbody) == 0)), jfm) {
            { return jr_ret(GDTypeFactory__uget_NUMBER(this), jfm); }
        } else if jr_tv(jt(jb((jx(jm_compareTo_1(GDTypeFactory__uget_BOOLEAN(this), l_type)) or_break jbody) == 0)), jfm) {
            { return jr_ret(GDTypeFactory__uget_BOOLEAN(this), jfm); }
        } else if jr_tv(jt(jb((jx(jm_compareTo_1(GDTypeFactory__uget_STRUCTURE(this), l_type)) or_break jbody) == 0)), jfm) {
            { return jr_ret(GDTypeFactory__uget_STRUCTURE(this), jfm); }
        } else if jr_tv(jt(jb((jx(jm_compareTo_1(GDTypeFactory__uget_ARRAY(this), l_type)) or_break jbody) == 0)), jfm) {
            { return jr_ret(GDTypeFactory__uget_ARRAY(this), jfm); }
        }
        { return jr_ret(jgetf_NULL_STRING(StringUtil__s_getInstance_0()), jfm); }
    }
    return 0;
}
GDTypeFactory__m_isPrimitive_1 :: proc(this: i64, p_type: i64) -> i64 {
    l_type: i64 = p_type;
    jfm := jr_enter();
        if jr_tv(jt(jb(GDTypeFactory__uget_STRING(this) == l_type)), jfm) {
            { return 1; }
        } else if jr_tv(jt(jb(GDTypeFactory__uget_NUMBER(this) == l_type)), jfm) {
            { return 1; }
        } else if jr_tv(jt(jb(GDTypeFactory__uget_BOOLEAN(this) == l_type)), jfm) {
            { return 1; }
        }
        { return 0; }
    return 0;
}

