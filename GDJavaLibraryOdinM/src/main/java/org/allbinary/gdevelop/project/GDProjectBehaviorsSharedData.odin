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

// jclass GDProjectBehaviorsSharedData extends Object
// jfield GDProjectBehaviorsSharedData type
// jref GDProjectBehaviorsSharedData type
GDProjectBehaviorsSharedData__sinit: i64 = 0;
GDProjectBehaviorsSharedData__sv_NULL_GDBEHAVIORSHAREDDATA: i64 = 0;
GDProjectBehaviorsSharedData__sget_NULL_GDBEHAVIORSHAREDDATA :: proc() -> i64 { if GDProjectBehaviorsSharedData__sinit != 1 { GDProjectBehaviorsSharedData__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDProjectBehaviorsSharedData__sv_NULL_GDBEHAVIORSHAREDDATA); }
GDProjectBehaviorsSharedData__sset_NULL_GDBEHAVIORSHAREDDATA :: proc(v: i64) -> i64 { if GDProjectBehaviorsSharedData__sinit != 1 { GDProjectBehaviorsSharedData__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDProjectBehaviorsSharedData__sv_NULL_GDBEHAVIORSHAREDDATA, v); return v; }
GDProjectBehaviorsSharedData__sbody :: proc() -> i64 {
    jfm := jr_enter();
    jbody: {
    jr_sset(&GDProjectBehaviorsSharedData__sv_NULL_GDBEHAVIORSHAREDDATA, GDProjectBehaviorsSharedData__new_1((jx(jgetf_NULL_STRING(StringUtil__s_getInstance_0())) or_break jbody)));
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    }
    return 0;
}
GDProjectBehaviorsSharedData__clinit :: proc() -> i64 {
    if GDProjectBehaviorsSharedData__sinit != 0 { return jr_classInitAgain(GDProjectBehaviorsSharedData__sinit, "org.allbinary.gdevelop.project.GDProjectBehaviorsSharedData"); }
    GDProjectBehaviorsSharedData__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDProjectBehaviorsSharedData__sinit = 2; return 0; }
    GDProjectBehaviorsSharedData__sbody();
    if jexc != 0 { GDProjectBehaviorsSharedData__sinit = 2; jr_classInitFailed(); }
    return 0;
}
GDProjectBehaviorsSharedData__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDProjectBehaviorsSharedData__init_1 :: proc(this: i64, p_type: i64) -> i64 {
    l_type: i64 = p_type;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDProjectBehaviorsSharedData__initFields(this);
    jfm := jr_enter();
        GDProjectBehaviorsSharedData__uset_type(this, l_type);
        jr_tpop(jfm);
    return 0;
}
GDProjectBehaviorsSharedData__new_1 :: proc(p_type: i64) -> i64 {
    if GDProjectBehaviorsSharedData__sinit != 1 { GDProjectBehaviorsSharedData__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDProjectBehaviorsSharedData, jsize_GDProjectBehaviorsSharedData);
    GDProjectBehaviorsSharedData__init_1(this, p_type);
    if jexc != 0 { return 0; }
    return this;
}

