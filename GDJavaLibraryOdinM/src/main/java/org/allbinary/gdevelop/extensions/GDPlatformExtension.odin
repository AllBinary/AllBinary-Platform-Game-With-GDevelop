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
GDPlatformExtension__sinit: i64 = 0;
GDPlatformExtension__sv_instance: i64 = 0;
GDPlatformExtension__sget_instance :: proc() -> i64 { GDPlatformExtension__clinit(); return GDPlatformExtension__sv_instance; }
GDPlatformExtension__sset_instance :: proc(v: i64) -> i64 { GDPlatformExtension__clinit(); GDPlatformExtension__sv_instance = v; return v; }
GDPlatformExtension__clinit :: proc() -> i64 {
    if GDPlatformExtension__sinit != 0 { return 0; }
    GDPlatformExtension__sinit = 1;
    GDBehaviorMetadata__clinit();
    GDPlatformExtension__sv_instance = GDPlatformExtension__new_0();
    return 0;
}
GDPlatformExtension__initFields :: proc(this: i64) -> i64 {
    GDPlatformExtension__uset_NAMESPACE_SEP(this, jr_str("::"));
    if jexc != 0 { return 0; }
    return 0;
}
GDPlatformExtension__s_getInstance_0 :: proc() -> i64 {
    GDPlatformExtension__clinit();
        { return GDPlatformExtension__sget_instance(); }
    return 0;
}
GDPlatformExtension__init_0 :: proc(this: i64) -> i64 {
        GDBehaviorMetadata__init_10(this, jgetf_EMPTY_STRING(StringUtil__s_getInstance_0()), jgetf_EMPTY_STRING(StringUtil__s_getInstance_0()), jgetf_EMPTY_STRING(StringUtil__s_getInstance_0()), jgetf_EMPTY_STRING(StringUtil__s_getInstance_0()), jgetf_EMPTY_STRING(StringUtil__s_getInstance_0()), jgetf_EMPTY_STRING(StringUtil__s_getInstance_0()), jgetf_EMPTY_STRING(StringUtil__s_getInstance_0()), jgetf_EMPTY_STRING(StringUtil__s_getInstance_0()), GDProjectBehavior__sget_NULL_GDBEHAVIOR(), GDProjectBehaviorsSharedData__sget_NULL_GDBEHAVIORSHAREDDATA());
        if jexc != 0 { return 0; }
        GDPlatformExtension__initFields(this);
    return 0;
}
GDPlatformExtension__new_0 :: proc() -> i64 {
    GDPlatformExtension__clinit();
    this := jnew(jcid_GDPlatformExtension, jsize_GDPlatformExtension);
    GDPlatformExtension__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}

