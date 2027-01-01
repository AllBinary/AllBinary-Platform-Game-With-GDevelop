/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.gdevelop.json
// jimport org.allbinary.gdevelop.json.resource.GDResourceFactory
// jimport org.allbinary.string.CommonStrings
// jimport org.allbinary.logic.communication.log.LogUtil
// jimport org.allbinary.util.BasicArrayList
// jimport org.allbinary.util.BasicArrayListD
// jimport org.json.JSONArray
// jimport org.json.JSONObject

// jclass GDResourcesManager extends Object
// jfield GDResourcesManager logUtil RESOURCES resourceList
// jref GDResourcesManager logUtil RESOURCES resourceList
GDResourcesManager__sinit: i64 = 0;
GDResourcesManager__sv_NULL_GDRESOURCEMANAGER: i64 = 0;
GDResourcesManager__sget_NULL_GDRESOURCEMANAGER :: proc() -> i64 { if GDResourcesManager__sinit != 1 { GDResourcesManager__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDResourcesManager__sv_NULL_GDRESOURCEMANAGER); }
GDResourcesManager__sset_NULL_GDRESOURCEMANAGER :: proc(v: i64) -> i64 { if GDResourcesManager__sinit != 1 { GDResourcesManager__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDResourcesManager__sv_NULL_GDRESOURCEMANAGER, v); return v; }
GDResourcesManager__sbody :: proc() -> i64 {
    jfm := jr_enter();
    jbody: {
    jr_sset(&GDResourcesManager__sv_NULL_GDRESOURCEMANAGER, GDResourcesManager__new_1((jx(JSONObject__sget_NULL_JSONOBJECT()) or_break jbody)));
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    }
    return 0;
}
GDResourcesManager__clinit :: proc() -> i64 {
    if GDResourcesManager__sinit != 0 { return jr_classInitAgain(GDResourcesManager__sinit, "org.allbinary.gdevelop.json.GDResourcesManager"); }
    GDResourcesManager__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDResourcesManager__sinit = 2; return 0; }
    GDResourcesManager__sbody();
    if jexc != 0 { GDResourcesManager__sinit = 2; jr_classInitFailed(); }
    return 0;
}
GDResourcesManager__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDResourcesManager__uset_logUtil(this, LogUtil__s_getInstance_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDResourcesManager__uset_RESOURCES(this, jr_str("GDResources: "));
    jr_tpop(jfm);
    GDResourcesManager__uset_resourceList(this, BasicArrayListD__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDResourcesManager__init_1 :: proc(this: i64, p_jsonObject: i64) -> i64 {
    l_jsonObject: i64 = p_jsonObject;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDResourcesManager__initFields(this);
    if jexc != 0 { return 0; }
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(l_jsonObject == (jx(JSONObject__sget_NULL_JSONOBJECT()) or_break jbody))), jfm) {
        } else {
            l_commonStrings: i64 = jr_own(CommonStrings__s_getInstance_0()); defer jr_ldrop(&l_commonStrings);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_gdProjectStrings: i64 = jr_own(GDProjectStrings__s_getInstance_0()); defer jr_ldrop(&l_gdProjectStrings);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_resourceFactory: i64 = jr_own(GDResourceFactory__s_getInstance_0()); defer jr_ldrop(&l_resourceFactory);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_conditionJSONArray: i64 = jr_own(jm_getJSONArray_1(l_jsonObject, (jx(jgetf_RESOURCES(l_gdProjectStrings)) or_break jbody))); defer jr_ldrop(&l_conditionJSONArray);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_size: i64 = jm_length_0(l_conditionJSONArray);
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
                jr_lset(&l_nextJSONObject, jm_getJSONObject_1(l_conditionJSONArray, l_index));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_add_1(GDResourcesManager__uget_resourceList(this), (jx(jm_create_1(l_resourceFactory, l_nextJSONObject)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                }
            }
            jm_putF_3(GDResourcesManager__uget_logUtil(this), jr_concat(GDResourcesManager__uget_RESOURCES(this), jr_strOfLong(jm_size_0(GDResourcesManager__uget_resourceList(this)))), this, (jx(jgetf_CONSTRUCTOR(l_commonStrings)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDResourcesManager__new_1 :: proc(p_jsonObject: i64) -> i64 {
    if GDResourcesManager__sinit != 1 { GDResourcesManager__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDResourcesManager, jsize_GDResourcesManager);
    GDResourcesManager__init_1(this, p_jsonObject);
    if jexc != 0 { return 0; }
    return this;
}

