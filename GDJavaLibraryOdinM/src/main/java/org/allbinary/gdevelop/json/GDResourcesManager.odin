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
GDResourcesManager__sinit: i64 = 0;
GDResourcesManager__sv_NULL_GDRESOURCEMANAGER: i64 = 0;
GDResourcesManager__sget_NULL_GDRESOURCEMANAGER :: proc() -> i64 { GDResourcesManager__clinit(); return GDResourcesManager__sv_NULL_GDRESOURCEMANAGER; }
GDResourcesManager__sset_NULL_GDRESOURCEMANAGER :: proc(v: i64) -> i64 { GDResourcesManager__clinit(); GDResourcesManager__sv_NULL_GDRESOURCEMANAGER = v; return v; }
GDResourcesManager__clinit :: proc() -> i64 {
    if GDResourcesManager__sinit != 0 { return 0; }
    GDResourcesManager__sinit = 1;
    Object__clinit();
    GDResourcesManager__sv_NULL_GDRESOURCEMANAGER = GDResourcesManager__new_1(JSONObject__sget_NULL_JSONOBJECT());
    return 0;
}
GDResourcesManager__initFields :: proc(this: i64) -> i64 {
    GDResourcesManager__uset_logUtil(this, LogUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDResourcesManager__uset_RESOURCES(this, jr_str("GDResources: "));
    if jexc != 0 { return 0; }
    GDResourcesManager__uset_resourceList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    return 0;
}
GDResourcesManager__init_1 :: proc(this: i64, p_jsonObject: i64) -> i64 {
    l_jsonObject: i64 = p_jsonObject;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDResourcesManager__initFields(this);
        if jt(jb(l_jsonObject == JSONObject__sget_NULL_JSONOBJECT())) {
        } else {
            l_commonStrings: i64 = CommonStrings__s_getInstance_0();
            if jexc != 0 { return 0; }
            l_gdProjectStrings: i64 = GDProjectStrings__s_getInstance_0();
            if jexc != 0 { return 0; }
            l_resourceFactory: i64 = GDResourceFactory__s_getInstance_0();
            if jexc != 0 { return 0; }
            l_conditionJSONArray: i64 = jm_getJSONArray_1(l_jsonObject, jgetf_RESOURCES(l_gdProjectStrings));
            if jexc != 0 { return 0; }
            l_size: i64 = jm_length_0(l_conditionJSONArray);
            if jexc != 0 { return 0; }
            l_nextJSONObject: i64 = 0;
            if true {
                l_index: i64 = 0;
                jfirst_N66309 := true;
                for {
                    if !jfirst_N66309 {
                        l_index = ji(l_index + 1);
                    }
                    jfirst_N66309 = false;
                    if !jt(jb(l_index < l_size)) { break; }
                l_nextJSONObject = jm_getJSONObject_1(l_conditionJSONArray, l_index);
                if jexc != 0 { break; }
                jm_add_1(GDResourcesManager__uget_resourceList(this), jm_create_1(l_resourceFactory, l_nextJSONObject));
                if jexc != 0 { break; }
                }
            }
            if jexc != 0 { return 0; }
            jm_putF_3(GDResourcesManager__uget_logUtil(this), jr_concat(GDResourcesManager__uget_RESOURCES(this), jr_strOfLong(jm_size_0(GDResourcesManager__uget_resourceList(this)))), this, jgetf_CONSTRUCTOR(l_commonStrings));
            if jexc != 0 { return 0; }
        }
    return 0;
}
GDResourcesManager__new_1 :: proc(p_jsonObject: i64) -> i64 {
    GDResourcesManager__clinit();
    this := jnew(jcid_GDResourcesManager, jsize_GDResourcesManager);
    GDResourcesManager__init_1(this, p_jsonObject);
    if jexc != 0 { return 0; }
    return this;
}

