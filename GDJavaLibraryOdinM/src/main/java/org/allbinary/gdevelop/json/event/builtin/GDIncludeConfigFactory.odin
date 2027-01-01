/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.gdevelop.json.event.builtin

// jclass GDIncludeConfigFactory extends Object
// jfield GDIncludeConfigFactory INCLUDE_ALL INCLUDE_EVENTS_GROUP
GDIncludeConfigFactory__sinit: i64 = 0;
GDIncludeConfigFactory__sv_instance: i64 = 0;
GDIncludeConfigFactory__sget_instance :: proc() -> i64 { if GDIncludeConfigFactory__sinit != 1 { GDIncludeConfigFactory__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDIncludeConfigFactory__sv_instance); }
GDIncludeConfigFactory__sset_instance :: proc(v: i64) -> i64 { if GDIncludeConfigFactory__sinit != 1 { GDIncludeConfigFactory__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDIncludeConfigFactory__sv_instance, v); return v; }
GDIncludeConfigFactory__sbody :: proc() -> i64 {
    jfm := jr_enter();
    jr_sset(&GDIncludeConfigFactory__sv_instance, GDIncludeConfigFactory__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDIncludeConfigFactory__clinit :: proc() -> i64 {
    if GDIncludeConfigFactory__sinit != 0 { return jr_classInitAgain(GDIncludeConfigFactory__sinit, "org.allbinary.gdevelop.json.event.builtin.GDIncludeConfigFactory"); }
    GDIncludeConfigFactory__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDIncludeConfigFactory__sinit = 2; return 0; }
    GDIncludeConfigFactory__sbody();
    if jexc != 0 { GDIncludeConfigFactory__sinit = 2; jr_classInitFailed(); }
    return 0;
}
GDIncludeConfigFactory__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDIncludeConfigFactory__uset_INCLUDE_ALL(this, 0);
    jr_tpop(jfm);
    GDIncludeConfigFactory__uset_INCLUDE_EVENTS_GROUP(this, 1);
    jr_tpop(jfm);
    return 0;
}
GDIncludeConfigFactory__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GDIncludeConfigFactory__initFields(this);
}
GDIncludeConfigFactory__new_0 :: proc() -> i64 {
    if GDIncludeConfigFactory__sinit != 1 { GDIncludeConfigFactory__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDIncludeConfigFactory, jsize_GDIncludeConfigFactory);
    GDIncludeConfigFactory__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDIncludeConfigFactory__s_getInstance_0 :: proc() -> i64 {
    if GDIncludeConfigFactory__sinit != 1 { GDIncludeConfigFactory__clinit(); if jexc != 0 { return 0; } }
    jfm := jr_enter();
        { return jr_ret(GDIncludeConfigFactory__sget_instance(), jfm); }
    return 0;
}

