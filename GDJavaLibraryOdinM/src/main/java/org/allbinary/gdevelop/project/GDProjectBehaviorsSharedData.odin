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
GDProjectBehaviorsSharedData__sinit: i64 = 0;
GDProjectBehaviorsSharedData__sv_NULL_GDBEHAVIORSHAREDDATA: i64 = 0;
GDProjectBehaviorsSharedData__sget_NULL_GDBEHAVIORSHAREDDATA :: proc() -> i64 { GDProjectBehaviorsSharedData__clinit(); return GDProjectBehaviorsSharedData__sv_NULL_GDBEHAVIORSHAREDDATA; }
GDProjectBehaviorsSharedData__sset_NULL_GDBEHAVIORSHAREDDATA :: proc(v: i64) -> i64 { GDProjectBehaviorsSharedData__clinit(); GDProjectBehaviorsSharedData__sv_NULL_GDBEHAVIORSHAREDDATA = v; return v; }
GDProjectBehaviorsSharedData__clinit :: proc() -> i64 {
    if GDProjectBehaviorsSharedData__sinit != 0 { return 0; }
    GDProjectBehaviorsSharedData__sinit = 1;
    Object__clinit();
    GDProjectBehaviorsSharedData__sv_NULL_GDBEHAVIORSHAREDDATA = GDProjectBehaviorsSharedData__new_1(jgetf_NULL_STRING(StringUtil__s_getInstance_0()));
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
        GDProjectBehaviorsSharedData__uset_type(this, l_type);
    return 0;
}
GDProjectBehaviorsSharedData__new_1 :: proc(p_type: i64) -> i64 {
    GDProjectBehaviorsSharedData__clinit();
    this := jnew(jcid_GDProjectBehaviorsSharedData, jsize_GDProjectBehaviorsSharedData);
    GDProjectBehaviorsSharedData__init_1(this, p_type);
    if jexc != 0 { return 0; }
    return this;
}

