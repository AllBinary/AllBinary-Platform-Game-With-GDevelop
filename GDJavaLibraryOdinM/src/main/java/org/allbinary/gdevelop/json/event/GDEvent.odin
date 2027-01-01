/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.gdevelop.json.event
// jimport org.allbinary.gdevelop.json.GDProjectStrings
// jimport org.allbinary.logic.string.StringUtil
// jimport org.json.JSONObject

// jclass GDEvent extends Object
// jfield GDEvent type
// jref GDEvent type
GDEvent__sinit: i64 = 0;
GDEvent__sv_NULL_GDEVENT: i64 = 0;
GDEvent__sget_NULL_GDEVENT :: proc() -> i64 { if GDEvent__sinit != 1 { GDEvent__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDEvent__sv_NULL_GDEVENT); }
GDEvent__sset_NULL_GDEVENT :: proc(v: i64) -> i64 { if GDEvent__sinit != 1 { GDEvent__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDEvent__sv_NULL_GDEVENT, v); return v; }
GDEvent__sbody :: proc() -> i64 {
    jfm := jr_enter();
    jbody: {
    jr_sset(&GDEvent__sv_NULL_GDEVENT, GDEvent__new_2((jx(jgetf_NULL_STRING(StringUtil__s_getInstance_0())) or_break jbody), (jx(JSONObject__sget_NULL_JSONOBJECT()) or_break jbody)));
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    }
    return 0;
}
GDEvent__clinit :: proc() -> i64 {
    if GDEvent__sinit != 0 { return jr_classInitAgain(GDEvent__sinit, "org.allbinary.gdevelop.json.event.GDEvent"); }
    GDEvent__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDEvent__sinit = 2; return 0; }
    GDEvent__sbody();
    if jexc != 0 { GDEvent__sinit = 2; jr_classInitFailed(); }
    return 0;
}
GDEvent__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDEvent__init_2 :: proc(this: i64, p_type: i64, p_jsonObject: i64) -> i64 {
    l_type: i64 = p_type;
    l_jsonObject: i64 = p_jsonObject;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDEvent__initFields(this);
    jfm := jr_enter();
        l_gdProjectStrings: i64 = jr_own(GDProjectStrings__s_getInstance_0()); defer jr_ldrop(&l_gdProjectStrings);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDEvent__uset_type(this, l_type);
        jr_tpop(jfm);
    return 0;
}
GDEvent__new_2 :: proc(p_type: i64, p_jsonObject: i64) -> i64 {
    if GDEvent__sinit != 1 { GDEvent__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDEvent, jsize_GDEvent);
    GDEvent__init_2(this, p_type, p_jsonObject);
    if jexc != 0 { return 0; }
    return this;
}

