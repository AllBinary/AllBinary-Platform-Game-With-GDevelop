/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.gdevelop.json
// jimport org.allbinary.string.CommonStrings
// jimport org.allbinary.logic.communication.log.LogUtil
// jimport org.allbinary.util.BasicArrayList
// jimport org.allbinary.util.BasicArrayListD
// jimport org.json.JSONArray
// jimport org.json.JSONObject

// jclass GDResourceFolder extends Object
// jfield GDResourceFolder logUtil name resourceList
// jref GDResourceFolder logUtil name resourceList
GDResourceFolder__sinit: i64 = 0;
GDResourceFolder__sv_RESOURCES: i64 = 0;
GDResourceFolder__sget_RESOURCES :: proc() -> i64 { return jr_str("Resources: "); }
GDResourceFolder__sset_RESOURCES :: proc(v: i64) -> i64 { if GDResourceFolder__sinit != 1 { GDResourceFolder__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDResourceFolder__sv_RESOURCES, v); return v; }
GDResourceFolder__clinit :: proc() -> i64 {
    if GDResourceFolder__sinit != 0 { return jr_classInitAgain(GDResourceFolder__sinit, "org.allbinary.gdevelop.json.GDResourceFolder"); }
    GDResourceFolder__sinit = 1;
    Object__clinit();
    jfm := jr_enter();
    jr_sset(&GDResourceFolder__sv_RESOURCES, jr_str("Resources: "));
    jr_tpop(jfm);
    if jexc != 0 { GDResourceFolder__sinit = 2; }
    return 0;
}
GDResourceFolder__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDResourceFolder__uset_logUtil(this, LogUtil__s_getInstance_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDResourceFolder__uset_resourceList(this, BasicArrayListD__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDResourceFolder__init_1 :: proc(this: i64, p_jsonObject: i64) -> i64 {
    l_jsonObject: i64 = p_jsonObject;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDResourceFolder__initFields(this);
    if jexc != 0 { return 0; }
    jfm := jr_enter();
    jbody: {
        l_gdProjectStrings: i64 = jr_own(GDProjectStrings__s_getInstance_0()); defer jr_ldrop(&l_gdProjectStrings);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDResourceFolder__uset_name(this, (jx(jm_getString_1(l_jsonObject, (jx(jgetf_NAME(l_gdProjectStrings)) or_break jbody))) or_break jbody));
        jr_tpop(jfm);
        l_jsonArray: i64 = jr_own(jm_getJSONArray_1(l_jsonObject, (jx(jgetf_RESOURCES(l_gdProjectStrings)) or_break jbody))); defer jr_ldrop(&l_jsonArray);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_size: i64 = jm_length_0(l_jsonArray);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_nextJSONObject: i64 = 0; defer jr_ldrop(&l_nextJSONObject);
        if true {
            l_index: i64 = 0; jr_tpop(jfm);
            jfirst_1 := true;
            for {
                if !jfirst_1 {
                    l_index = ji(l_index + 1); jr_tpop(jfm);
                }
                jfirst_1 = false;
                if !jr_tv(jt(jb(l_index < l_size)), jfm) { break; }
            jr_lset(&l_nextJSONObject, jm_getJSONObject_1(l_jsonArray, l_index));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_add_1(GDResourceFolder__uget_resourceList(this), (jx(jm_getString_1(l_nextJSONObject, (jx(jgetf_NAME(l_gdProjectStrings)) or_break jbody))) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
        l_commonStrings: i64 = jr_own(CommonStrings__s_getInstance_0()); defer jr_ldrop(&l_commonStrings);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_putF_3(GDResourceFolder__uget_logUtil(this), jr_concat(GDResourceFolder__sget_RESOURCES(), jr_strOfLong(jm_size_0(GDResourceFolder__uget_resourceList(this)))), this, (jx(jgetf_CONSTRUCTOR(l_commonStrings)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDResourceFolder__new_1 :: proc(p_jsonObject: i64) -> i64 {
    if GDResourceFolder__sinit != 1 { GDResourceFolder__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDResourceFolder, jsize_GDResourceFolder);
    GDResourceFolder__init_1(this, p_jsonObject);
    if jexc != 0 { return 0; }
    return this;
}

