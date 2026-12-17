/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.gdevelop.extensions.builtin.sprite
// jimport org.allbinary.gdevelop.json.GDProjectStrings
// jimport org.allbinary.util.BasicArrayList
// jimport org.allbinary.util.BasicArrayListD
// jimport org.json.JSONArray
// jimport org.json.JSONObject

// jclass GDAnimation extends Object
// jfield GDAnimation name useMultipleDirections directionList
GDAnimation__sinit: i64 = 0;
GDAnimation__clinit :: proc() -> i64 {
    if GDAnimation__sinit != 0 { return 0; }
    GDAnimation__sinit = 1;
    Object__clinit();
    return 0;
}
GDAnimation__initFields :: proc(this: i64) -> i64 {
    GDAnimation__uset_directionList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    return 0;
}
GDAnimation__init_1 :: proc(this: i64, p_jsonObject: i64) -> i64 {
    l_jsonObject: i64 = p_jsonObject;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDAnimation__initFields(this);
        l_projectStrings: i64 = GDProjectStrings__s_getInstance_0();
        if jexc != 0 { return 0; }
        GDAnimation__uset_name(this, jm_getString_1(l_jsonObject, jgetf_NAME(l_projectStrings)));
        if jexc != 0 { return 0; }
        GDAnimation__uset_useMultipleDirections(this, jm_getBoolean_1(l_jsonObject, jgetf_USE_MULTIPLE_DIRECTIONS(l_projectStrings)));
        if jexc != 0 { return 0; }
        l_jsonArray: i64 = jm_getJSONArray_1(l_jsonObject, jgetf_DIRECTIONS(l_projectStrings));
        if jexc != 0 { return 0; }
        l_size: i64 = jm_length_0(l_jsonArray);
        if jexc != 0 { return 0; }
        if true {
            l_index: i64 = 0;
            jfirst_N66110 := true;
            for {
                if !jfirst_N66110 {
                    l_index = ji(l_index + 1);
                }
                jfirst_N66110 = false;
                if !jt(jb(l_index < l_size)) { break; }
            jm_add_1(GDAnimation__uget_directionList(this), GDDirection__new_1(jm_getJSONObject_1(l_jsonArray, l_index)));
            if jexc != 0 { break; }
            }
        }
        if jexc != 0 { return 0; }
    return 0;
}
GDAnimation__new_1 :: proc(p_jsonObject: i64) -> i64 {
    GDAnimation__clinit();
    this := jnew(jcid_GDAnimation, jsize_GDAnimation);
    GDAnimation__init_1(this, p_jsonObject);
    if jexc != 0 { return 0; }
    return this;
}

