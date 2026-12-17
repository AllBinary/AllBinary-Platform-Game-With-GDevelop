/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.gdevelop.json
// jimport org.allbinary.util.BasicArrayList
// jimport org.allbinary.util.BasicArrayListD
// jimport org.json.JSONArray
// jimport org.json.JSONObject

// jclass GDExternalLayout extends Object
// jfield GDExternalLayout name initialInstanceList associatedLayout
GDExternalLayout__sinit: i64 = 0;
GDExternalLayout__clinit :: proc() -> i64 {
    if GDExternalLayout__sinit != 0 { return 0; }
    GDExternalLayout__sinit = 1;
    Object__clinit();
    return 0;
}
GDExternalLayout__initFields :: proc(this: i64) -> i64 {
    GDExternalLayout__uset_initialInstanceList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    return 0;
}
GDExternalLayout__init_1 :: proc(this: i64, p_jsonObject: i64) -> i64 {
    l_jsonObject: i64 = p_jsonObject;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDExternalLayout__initFields(this);
        l_gdProjectStrings: i64 = GDProjectStrings__s_getInstance_0();
        if jexc != 0 { return 0; }
        GDExternalLayout__uset_name(this, jm_getString_1(l_jsonObject, jgetf_NAME(l_gdProjectStrings)));
        if jexc != 0 { return 0; }
        l_initialInstancesJSONArray: i64 = jm_getJSONArray_1(l_jsonObject, jgetf_INSTANCES(l_gdProjectStrings));
        if jexc != 0 { return 0; }
        l_size: i64 = jm_length_0(l_initialInstancesJSONArray);
        if jexc != 0 { return 0; }
        l_nextJSONObject: i64 = 0;
        if true {
            l_index: i64 = 0;
            jfirst_N66050 := true;
            for {
                if !jfirst_N66050 {
                    l_index = ji(l_index + 1);
                }
                jfirst_N66050 = false;
                if !jt(jb(l_index < l_size)) { break; }
            l_nextJSONObject = jm_getJSONObject_1(l_initialInstancesJSONArray, l_index);
            if jexc != 0 { break; }
            jm_add_1(GDExternalLayout__uget_initialInstanceList(this), GDInitialInstance__new_1(l_nextJSONObject));
            if jexc != 0 { break; }
            }
        }
        if jexc != 0 { return 0; }
        GDExternalLayout__uset_associatedLayout(this, jm_getString_1(l_jsonObject, jgetf_ASSOCIATED_LAYOUT(l_gdProjectStrings)));
        if jexc != 0 { return 0; }
    return 0;
}
GDExternalLayout__new_1 :: proc(p_jsonObject: i64) -> i64 {
    GDExternalLayout__clinit();
    this := jnew(jcid_GDExternalLayout, jsize_GDExternalLayout);
    GDExternalLayout__init_1(this, p_jsonObject);
    if jexc != 0 { return 0; }
    return this;
}

