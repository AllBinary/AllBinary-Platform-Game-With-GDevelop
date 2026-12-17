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
GDTypeFactory__sinit: i64 = 0;
GDTypeFactory__sv_instance: i64 = 0;
GDTypeFactory__sget_instance :: proc() -> i64 { GDTypeFactory__clinit(); return GDTypeFactory__sv_instance; }
GDTypeFactory__sset_instance :: proc(v: i64) -> i64 { GDTypeFactory__clinit(); GDTypeFactory__sv_instance = v; return v; }
GDTypeFactory__clinit :: proc() -> i64 {
    if GDTypeFactory__sinit != 0 { return 0; }
    GDTypeFactory__sinit = 1;
    Object__clinit();
    GDTypeFactory__sv_instance = GDTypeFactory__new_0();
    return 0;
}
GDTypeFactory__initFields :: proc(this: i64) -> i64 {
    GDTypeFactory__uset_STRING(this, jr_str("String"));
    if jexc != 0 { return 0; }
    GDTypeFactory__uset_NUMBER(this, jr_str("Number"));
    if jexc != 0 { return 0; }
    GDTypeFactory__uset_BOOLEAN(this, jr_str("Boolean"));
    if jexc != 0 { return 0; }
    GDTypeFactory__uset_STRUCTURE(this, jr_str("Structure"));
    if jexc != 0 { return 0; }
    GDTypeFactory__uset_ARRAY(this, jr_str("Array"));
    if jexc != 0 { return 0; }
    return 0;
}
GDTypeFactory__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GDTypeFactory__initFields(this);
}
GDTypeFactory__new_0 :: proc() -> i64 {
    GDTypeFactory__clinit();
    this := jnew(jcid_GDTypeFactory, jsize_GDTypeFactory);
    GDTypeFactory__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDTypeFactory__s_getInstance_0 :: proc() -> i64 {
    GDTypeFactory__clinit();
        { return GDTypeFactory__sget_instance(); }
    return 0;
}
GDTypeFactory__m_get_1 :: proc(this: i64, p_type: i64) -> i64 {
    l_type: i64 = p_type;
        if jt(jb(jm_compareTo_1(GDTypeFactory__uget_STRING(this), l_type) == 0)) {
            { return GDTypeFactory__uget_STRING(this); }
        } else if jt(jb(jm_compareTo_1(GDTypeFactory__uget_NUMBER(this), l_type) == 0)) {
            { return GDTypeFactory__uget_NUMBER(this); }
        } else if jt(jb(jm_compareTo_1(GDTypeFactory__uget_BOOLEAN(this), l_type) == 0)) {
            { return GDTypeFactory__uget_BOOLEAN(this); }
        } else if jt(jb(jm_compareTo_1(GDTypeFactory__uget_STRUCTURE(this), l_type) == 0)) {
            { return GDTypeFactory__uget_STRUCTURE(this); }
        } else if jt(jb(jm_compareTo_1(GDTypeFactory__uget_ARRAY(this), l_type) == 0)) {
            { return GDTypeFactory__uget_ARRAY(this); }
        }
        { return jgetf_NULL_STRING(StringUtil__s_getInstance_0()); }
    return 0;
}
GDTypeFactory__m_isPrimitive_1 :: proc(this: i64, p_type: i64) -> i64 {
    l_type: i64 = p_type;
        if jt(jb(GDTypeFactory__uget_STRING(this) == l_type)) {
            { return 1; }
        } else if jt(jb(GDTypeFactory__uget_NUMBER(this) == l_type)) {
            { return 1; }
        } else if jt(jb(GDTypeFactory__uget_BOOLEAN(this) == l_type)) {
            { return 1; }
        }
        { return 0; }
    return 0;
}

