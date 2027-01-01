/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.gdevelop.extensions
// jimport org.allbinary.gdevelop.extensions.builtin.metadata.GDBehaviorMetadata
// jimport org.allbinary.gdevelop.project.GDProjectBehavior
// jimport org.allbinary.gdevelop.project.GDProjectBehaviorsSharedData
// jimport org.allbinary.logic.string.StringUtil

// jclass GDPlatformExtension extends GDBehaviorMetadata
// jfield GDPlatformExtension NAMESPACE_SEP
// jref GDPlatformExtension NAMESPACE_SEP
GDPlatformExtension__sinit: i64 = 0;
GDPlatformExtension__sv_instance: i64 = 0;
GDPlatformExtension__sget_instance :: proc() -> i64 { if GDPlatformExtension__sinit != 1 { GDPlatformExtension__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDPlatformExtension__sv_instance); }
GDPlatformExtension__sset_instance :: proc(v: i64) -> i64 { if GDPlatformExtension__sinit != 1 { GDPlatformExtension__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDPlatformExtension__sv_instance, v); return v; }
GDPlatformExtension__sbody :: proc() -> i64 {
    jfm := jr_enter();
    jr_sset(&GDPlatformExtension__sv_instance, GDPlatformExtension__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDPlatformExtension__clinit :: proc() -> i64 {
    if GDPlatformExtension__sinit != 0 { return jr_classInitAgain(GDPlatformExtension__sinit, "org.allbinary.gdevelop.extensions.GDPlatformExtension"); }
    GDPlatformExtension__sinit = 1;
    GDBehaviorMetadata__clinit();
    if jexc != 0 { GDPlatformExtension__sinit = 2; return 0; }
    GDPlatformExtension__sbody();
    if jexc != 0 { GDPlatformExtension__sinit = 2; jr_classInitFailed(); }
    return 0;
}
GDPlatformExtension__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDPlatformExtension__uset_NAMESPACE_SEP(this, jr_str("::"));
    jr_tpop(jfm);
    return 0;
}
GDPlatformExtension__s_getInstance_0 :: proc() -> i64 {
    if GDPlatformExtension__sinit != 1 { GDPlatformExtension__clinit(); if jexc != 0 { return 0; } }
    jfm := jr_enter();
        { return jr_ret(GDPlatformExtension__sget_instance(), jfm); }
    return 0;
}
GDPlatformExtension__init_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        GDBehaviorMetadata__init_10(this, (jx(jgetf_EMPTY_STRING(StringUtil__s_getInstance_0())) or_break jbody), (jx(jgetf_EMPTY_STRING(StringUtil__s_getInstance_0())) or_break jbody), (jx(jgetf_EMPTY_STRING(StringUtil__s_getInstance_0())) or_break jbody), (jx(jgetf_EMPTY_STRING(StringUtil__s_getInstance_0())) or_break jbody), (jx(jgetf_EMPTY_STRING(StringUtil__s_getInstance_0())) or_break jbody), (jx(jgetf_EMPTY_STRING(StringUtil__s_getInstance_0())) or_break jbody), (jx(jgetf_EMPTY_STRING(StringUtil__s_getInstance_0())) or_break jbody), (jx(jgetf_EMPTY_STRING(StringUtil__s_getInstance_0())) or_break jbody), (jx(GDProjectBehavior__sget_NULL_GDBEHAVIOR()) or_break jbody), (jx(GDProjectBehaviorsSharedData__sget_NULL_GDBEHAVIORSHAREDDATA()) or_break jbody));
        if jexc != 0 { return 0; }
        GDPlatformExtension__initFields(this);
        jr_tpop(jfm);
    }
    return 0;
}
GDPlatformExtension__new_0 :: proc() -> i64 {
    if GDPlatformExtension__sinit != 1 { GDPlatformExtension__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDPlatformExtension, jsize_GDPlatformExtension);
    GDPlatformExtension__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}

