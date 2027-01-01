/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.gdevelop.project
// jimport org.allbinary.logic.string.StringUtil

// jclass GDProjectBehavior extends Object
// jfield GDProjectBehavior type
// jref GDProjectBehavior type
GDProjectBehavior__sinit: i64 = 0;
GDProjectBehavior__sv_NULL_GDBEHAVIOR: i64 = 0;
GDProjectBehavior__sget_NULL_GDBEHAVIOR :: proc() -> i64 { if GDProjectBehavior__sinit != 1 { GDProjectBehavior__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDProjectBehavior__sv_NULL_GDBEHAVIOR); }
GDProjectBehavior__sset_NULL_GDBEHAVIOR :: proc(v: i64) -> i64 { if GDProjectBehavior__sinit != 1 { GDProjectBehavior__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDProjectBehavior__sv_NULL_GDBEHAVIOR, v); return v; }
GDProjectBehavior__sbody :: proc() -> i64 {
    jfm := jr_enter();
    jbody: {
    jr_sset(&GDProjectBehavior__sv_NULL_GDBEHAVIOR, GDProjectBehavior__new_1((jx(jgetf_NULL_STRING(StringUtil__s_getInstance_0())) or_break jbody)));
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    }
    return 0;
}
GDProjectBehavior__clinit :: proc() -> i64 {
    if GDProjectBehavior__sinit != 0 { return jr_classInitAgain(GDProjectBehavior__sinit, "org.allbinary.gdevelop.project.GDProjectBehavior"); }
    GDProjectBehavior__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDProjectBehavior__sinit = 2; return 0; }
    GDProjectBehavior__sbody();
    if jexc != 0 { GDProjectBehavior__sinit = 2; jr_classInitFailed(); }
    return 0;
}
GDProjectBehavior__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDProjectBehavior__init_1 :: proc(this: i64, p_type: i64) -> i64 {
    l_type: i64 = p_type;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDProjectBehavior__initFields(this);
    jfm := jr_enter();
        GDProjectBehavior__uset_type(this, l_type);
        jr_tpop(jfm);
    return 0;
}
GDProjectBehavior__new_1 :: proc(p_type: i64) -> i64 {
    if GDProjectBehavior__sinit != 1 { GDProjectBehavior__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDProjectBehavior, jsize_GDProjectBehavior);
    GDProjectBehavior__init_1(this, p_type);
    if jexc != 0 { return 0; }
    return this;
}

