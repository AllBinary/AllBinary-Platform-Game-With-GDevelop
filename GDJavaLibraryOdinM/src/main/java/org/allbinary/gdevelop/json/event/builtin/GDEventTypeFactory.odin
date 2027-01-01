/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.gdevelop.json.event.builtin
// jimport org.allbinary.logic.string.StringUtil

// jclass GDEventTypeFactory extends Object
// jfield GDEventTypeFactory COMMENT FOR_EACH FOR_EACH_CHILD GROUP LINK REPEAT STANDARD WHILE
// jref GDEventTypeFactory COMMENT FOR_EACH FOR_EACH_CHILD GROUP LINK REPEAT STANDARD WHILE
GDEventTypeFactory__sinit: i64 = 0;
GDEventTypeFactory__sv_instance: i64 = 0;
GDEventTypeFactory__sget_instance :: proc() -> i64 { if GDEventTypeFactory__sinit != 1 { GDEventTypeFactory__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDEventTypeFactory__sv_instance); }
GDEventTypeFactory__sset_instance :: proc(v: i64) -> i64 { if GDEventTypeFactory__sinit != 1 { GDEventTypeFactory__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDEventTypeFactory__sv_instance, v); return v; }
GDEventTypeFactory__sbody :: proc() -> i64 {
    jfm := jr_enter();
    jr_sset(&GDEventTypeFactory__sv_instance, GDEventTypeFactory__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDEventTypeFactory__clinit :: proc() -> i64 {
    if GDEventTypeFactory__sinit != 0 { return jr_classInitAgain(GDEventTypeFactory__sinit, "org.allbinary.gdevelop.json.event.builtin.GDEventTypeFactory"); }
    GDEventTypeFactory__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDEventTypeFactory__sinit = 2; return 0; }
    GDEventTypeFactory__sbody();
    if jexc != 0 { GDEventTypeFactory__sinit = 2; jr_classInitFailed(); }
    return 0;
}
GDEventTypeFactory__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDEventTypeFactory__uset_COMMENT(this, jr_str("BuiltinCommonInstructions::Comment"));
    jr_tpop(jfm);
    GDEventTypeFactory__uset_FOR_EACH(this, jr_str("BuiltinCommonInstructions::ForEach"));
    jr_tpop(jfm);
    GDEventTypeFactory__uset_FOR_EACH_CHILD(this, jr_str("BuiltinCommonInstructions::ForEachChild"));
    jr_tpop(jfm);
    GDEventTypeFactory__uset_GROUP(this, jr_str("BuiltinCommonInstructions::Group"));
    jr_tpop(jfm);
    GDEventTypeFactory__uset_LINK(this, jr_str("BuiltinCommonInstructions::Link"));
    jr_tpop(jfm);
    GDEventTypeFactory__uset_REPEAT(this, jr_str("BuiltinCommonInstructions::Repeat"));
    jr_tpop(jfm);
    GDEventTypeFactory__uset_STANDARD(this, jr_str("BuiltinCommonInstructions::Standard"));
    jr_tpop(jfm);
    GDEventTypeFactory__uset_WHILE(this, jr_str("BuiltinCommonInstructions::While"));
    jr_tpop(jfm);
    return 0;
}
GDEventTypeFactory__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GDEventTypeFactory__initFields(this);
}
GDEventTypeFactory__new_0 :: proc() -> i64 {
    if GDEventTypeFactory__sinit != 1 { GDEventTypeFactory__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDEventTypeFactory, jsize_GDEventTypeFactory);
    GDEventTypeFactory__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDEventTypeFactory__s_getInstance_0 :: proc() -> i64 {
    if GDEventTypeFactory__sinit != 1 { GDEventTypeFactory__clinit(); if jexc != 0 { return 0; } }
    jfm := jr_enter();
        { return jr_ret(GDEventTypeFactory__sget_instance(), jfm); }
    return 0;
}
GDEventTypeFactory__m_get_1 :: proc(this: i64, p_type: i64) -> i64 {
    l_type: i64 = p_type;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb((jx(jm_compareTo_1(l_type, GDEventTypeFactory__uget_COMMENT(this))) or_break jbody) == 0)), jfm) {
            { return jr_ret(GDEventTypeFactory__uget_COMMENT(this), jfm); }
        } else if jr_tv(jt(jb((jx(jm_compareTo_1(l_type, GDEventTypeFactory__uget_FOR_EACH(this))) or_break jbody) == 0)), jfm) {
            { return jr_ret(GDEventTypeFactory__uget_FOR_EACH(this), jfm); }
        } else if jr_tv(jt(jb(jt((jx(jm_equals_1(GDEventTypeFactory__uget_FOR_EACH_CHILD(this), l_type)) or_break jbody)) || jt((jx(jm_equals_1(jr_str("BuiltinCommonInstructions::ForEachChildVariable"), l_type)) or_break jbody)))), jfm) {
            { return jr_ret(GDEventTypeFactory__uget_FOR_EACH_CHILD(this), jfm); }
        } else if jr_tv(jt(jb((jx(jm_compareTo_1(l_type, GDEventTypeFactory__uget_GROUP(this))) or_break jbody) == 0)), jfm) {
            { return jr_ret(GDEventTypeFactory__uget_GROUP(this), jfm); }
        } else if jr_tv(jt(jb((jx(jm_compareTo_1(l_type, GDEventTypeFactory__uget_LINK(this))) or_break jbody) == 0)), jfm) {
            { return jr_ret(GDEventTypeFactory__uget_LINK(this), jfm); }
        } else if jr_tv(jt(jb((jx(jm_compareTo_1(l_type, GDEventTypeFactory__uget_REPEAT(this))) or_break jbody) == 0)), jfm) {
            { return jr_ret(GDEventTypeFactory__uget_REPEAT(this), jfm); }
        } else if jr_tv(jt(jb((jx(jm_compareTo_1(l_type, GDEventTypeFactory__uget_STANDARD(this))) or_break jbody) == 0)), jfm) {
            { return jr_ret(GDEventTypeFactory__uget_STANDARD(this), jfm); }
        } else if jr_tv(jt(jb((jx(jm_compareTo_1(l_type, GDEventTypeFactory__uget_WHILE(this))) or_break jbody) == 0)), jfm) {
            { return jr_ret(GDEventTypeFactory__uget_WHILE(this), jfm); }
        }
        { return jr_ret(jgetf_NULL_STRING(StringUtil__s_getInstance_0()), jfm); }
    }
    return 0;
}

