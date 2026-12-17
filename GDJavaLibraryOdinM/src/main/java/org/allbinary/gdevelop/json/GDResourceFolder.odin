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
GDResourceFolder__sinit: i64 = 0;
GDResourceFolder__sv_RESOURCES: i64 = 0;
GDResourceFolder__sget_RESOURCES :: proc() -> i64 { GDResourceFolder__clinit(); return GDResourceFolder__sv_RESOURCES; }
GDResourceFolder__sset_RESOURCES :: proc(v: i64) -> i64 { GDResourceFolder__clinit(); GDResourceFolder__sv_RESOURCES = v; return v; }
GDResourceFolder__clinit :: proc() -> i64 {
    if GDResourceFolder__sinit != 0 { return 0; }
    GDResourceFolder__sinit = 1;
    Object__clinit();
    GDResourceFolder__sv_RESOURCES = jr_str("Resources: ");
    return 0;
}
GDResourceFolder__initFields :: proc(this: i64) -> i64 {
    GDResourceFolder__uset_logUtil(this, LogUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDResourceFolder__uset_resourceList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    return 0;
}
GDResourceFolder__init_1 :: proc(this: i64, p_jsonObject: i64) -> i64 {
    l_jsonObject: i64 = p_jsonObject;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDResourceFolder__initFields(this);
        l_gdProjectStrings: i64 = GDProjectStrings__s_getInstance_0();
        if jexc != 0 { return 0; }
        GDResourceFolder__uset_name(this, jm_getString_1(l_jsonObject, jgetf_NAME(l_gdProjectStrings)));
        if jexc != 0 { return 0; }
        l_jsonArray: i64 = jm_getJSONArray_1(l_jsonObject, jgetf_RESOURCES(l_gdProjectStrings));
        if jexc != 0 { return 0; }
        l_size: i64 = jm_length_0(l_jsonArray);
        if jexc != 0 { return 0; }
        l_nextJSONObject: i64 = 0;
        if true {
            l_index: i64 = 0;
            jfirst_N66164 := true;
            for {
                if !jfirst_N66164 {
                    l_index = ji(l_index + 1);
                }
                jfirst_N66164 = false;
                if !jt(jb(l_index < l_size)) { break; }
            l_nextJSONObject = jm_getJSONObject_1(l_jsonArray, l_index);
            if jexc != 0 { break; }
            jm_add_1(GDResourceFolder__uget_resourceList(this), jm_getString_1(l_nextJSONObject, jgetf_NAME(l_gdProjectStrings)));
            if jexc != 0 { break; }
            }
        }
        if jexc != 0 { return 0; }
        l_commonStrings: i64 = CommonStrings__s_getInstance_0();
        if jexc != 0 { return 0; }
        jm_putF_3(GDResourceFolder__uget_logUtil(this), jladd(GDResourceFolder__sget_RESOURCES(), jm_size_0(GDResourceFolder__uget_resourceList(this))), this, jgetf_CONSTRUCTOR(l_commonStrings));
        if jexc != 0 { return 0; }
    return 0;
}
GDResourceFolder__new_1 :: proc(p_jsonObject: i64) -> i64 {
    GDResourceFolder__clinit();
    this := jnew(jcid_GDResourceFolder, jsize_GDResourceFolder);
    GDResourceFolder__init_1(this, p_jsonObject);
    if jexc != 0 { return 0; }
    return this;
}

