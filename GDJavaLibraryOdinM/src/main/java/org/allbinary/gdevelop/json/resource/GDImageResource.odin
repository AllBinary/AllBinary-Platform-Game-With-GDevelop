/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.gdevelop.json.resource
// jimport org.allbinary.gdevelop.json.GDProjectStrings
// jimport org.json.JSONObject

// jclass GDImageResource extends GDResource
// jfield GDImageResource smooth
GDImageResource__sinit: i64 = 0;
GDImageResource__clinit :: proc() -> i64 {
    if GDImageResource__sinit != 0 { return jr_classInitAgain(GDImageResource__sinit, "org.allbinary.gdevelop.json.resource.GDImageResource"); }
    GDImageResource__sinit = 1;
    GDResource__clinit();
    if jexc != 0 { GDImageResource__sinit = 2; }
    return 0;
}
GDImageResource__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDImageResource__init_2 :: proc(this: i64, p_kind: i64, p_jsonObject: i64) -> i64 {
    l_kind: i64 = p_kind;
    l_jsonObject: i64 = p_jsonObject;
    jfm := jr_enter();
    jbody: {
        GDResource__init_2(this, l_kind, l_jsonObject);
        if jexc != 0 { return 0; }
        GDImageResource__initFields(this);
        jr_tpop(jfm);
        l_gdProjectStrings: i64 = jr_own(GDProjectStrings__s_getInstance_0()); defer jr_ldrop(&l_gdProjectStrings);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDImageResource__uset_smooth(this, (jx(jm_optBoolean_2(l_jsonObject, (jx(jgetf_SMOOTHED(l_gdProjectStrings)) or_break jbody), 0)) or_break jbody));
        jr_tpop(jfm);
    }
    return 0;
}
GDImageResource__new_2 :: proc(p_kind: i64, p_jsonObject: i64) -> i64 {
    if GDImageResource__sinit != 1 { GDImageResource__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDImageResource, jsize_GDImageResource);
    GDImageResource__init_2(this, p_kind, p_jsonObject);
    if jexc != 0 { return 0; }
    return this;
}

