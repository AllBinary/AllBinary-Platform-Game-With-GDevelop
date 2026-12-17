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
GDEventTypeFactory__sinit: i64 = 0;
GDEventTypeFactory__sv_instance: i64 = 0;
GDEventTypeFactory__sget_instance :: proc() -> i64 { GDEventTypeFactory__clinit(); return GDEventTypeFactory__sv_instance; }
GDEventTypeFactory__sset_instance :: proc(v: i64) -> i64 { GDEventTypeFactory__clinit(); GDEventTypeFactory__sv_instance = v; return v; }
GDEventTypeFactory__clinit :: proc() -> i64 {
    if GDEventTypeFactory__sinit != 0 { return 0; }
    GDEventTypeFactory__sinit = 1;
    Object__clinit();
    GDEventTypeFactory__sv_instance = GDEventTypeFactory__new_0();
    return 0;
}
GDEventTypeFactory__initFields :: proc(this: i64) -> i64 {
    GDEventTypeFactory__uset_COMMENT(this, jr_str("BuiltinCommonInstructions::Comment"));
    if jexc != 0 { return 0; }
    GDEventTypeFactory__uset_FOR_EACH(this, jr_str("BuiltinCommonInstructions::ForEach"));
    if jexc != 0 { return 0; }
    GDEventTypeFactory__uset_FOR_EACH_CHILD(this, jr_str("BuiltinCommonInstructions::ForEachChild"));
    if jexc != 0 { return 0; }
    GDEventTypeFactory__uset_GROUP(this, jr_str("BuiltinCommonInstructions::Group"));
    if jexc != 0 { return 0; }
    GDEventTypeFactory__uset_LINK(this, jr_str("BuiltinCommonInstructions::Link"));
    if jexc != 0 { return 0; }
    GDEventTypeFactory__uset_REPEAT(this, jr_str("BuiltinCommonInstructions::Repeat"));
    if jexc != 0 { return 0; }
    GDEventTypeFactory__uset_STANDARD(this, jr_str("BuiltinCommonInstructions::Standard"));
    if jexc != 0 { return 0; }
    GDEventTypeFactory__uset_WHILE(this, jr_str("BuiltinCommonInstructions::While"));
    if jexc != 0 { return 0; }
    return 0;
}
GDEventTypeFactory__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GDEventTypeFactory__initFields(this);
}
GDEventTypeFactory__new_0 :: proc() -> i64 {
    GDEventTypeFactory__clinit();
    this := jnew(jcid_GDEventTypeFactory, jsize_GDEventTypeFactory);
    GDEventTypeFactory__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDEventTypeFactory__s_getInstance_0 :: proc() -> i64 {
    GDEventTypeFactory__clinit();
        { return GDEventTypeFactory__sget_instance(); }
    return 0;
}
GDEventTypeFactory__m_get_1 :: proc(this: i64, p_type: i64) -> i64 {
    l_type: i64 = p_type;
        if jt(jb(jm_compareTo_1(l_type, GDEventTypeFactory__uget_COMMENT(this)) == 0)) {
            { return GDEventTypeFactory__uget_COMMENT(this); }
        } else if jt(jb(jm_compareTo_1(l_type, GDEventTypeFactory__uget_FOR_EACH(this)) == 0)) {
            { return GDEventTypeFactory__uget_FOR_EACH(this); }
        } else if jt(jb(jm_compareTo_1(l_type, GDEventTypeFactory__uget_FOR_EACH_CHILD(this)) == 0)) {
            { return GDEventTypeFactory__uget_FOR_EACH_CHILD(this); }
        } else if jt(jb(jm_compareTo_1(l_type, GDEventTypeFactory__uget_GROUP(this)) == 0)) {
            { return GDEventTypeFactory__uget_GROUP(this); }
        } else if jt(jb(jm_compareTo_1(l_type, GDEventTypeFactory__uget_LINK(this)) == 0)) {
            { return GDEventTypeFactory__uget_LINK(this); }
        } else if jt(jb(jm_compareTo_1(l_type, GDEventTypeFactory__uget_REPEAT(this)) == 0)) {
            { return GDEventTypeFactory__uget_REPEAT(this); }
        } else if jt(jb(jm_compareTo_1(l_type, GDEventTypeFactory__uget_STANDARD(this)) == 0)) {
            { return GDEventTypeFactory__uget_STANDARD(this); }
        } else if jt(jb(jm_compareTo_1(l_type, GDEventTypeFactory__uget_WHILE(this)) == 0)) {
            { return GDEventTypeFactory__uget_WHILE(this); }
        }
        { return jgetf_NULL_STRING(StringUtil__s_getInstance_0()); }
    return 0;
}

