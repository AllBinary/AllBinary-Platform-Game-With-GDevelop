/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.gdevelop.json
// jimport org.allbinary.logic.string.StringUtil
// jimport org.allbinary.util.BasicArrayList
// jimport org.allbinary.util.BasicArrayListD
// jimport org.json.JSONArray
// jimport org.json.JSONObject

// jclass GDObject extends Object
// jfield GDObject jsonObject type name tags variableList effectsList behaviorContentList
GDObject__sinit: i64 = 0;
GDObject__clinit :: proc() -> i64 {
    if GDObject__sinit != 0 { return 0; }
    GDObject__sinit = 1;
    Object__clinit();
    return 0;
}
GDObject__initFields :: proc(this: i64) -> i64 {
    GDObject__uset_variableList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    GDObject__uset_effectsList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    GDObject__uset_behaviorContentList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    return 0;
}
GDObject__init_2 :: proc(this: i64, p_type: i64, p_jsonObject: i64) -> i64 {
    l_type: i64 = p_type;
    l_jsonObject: i64 = p_jsonObject;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDObject__initFields(this);
        GDObject__uset_jsonObject(this, l_jsonObject);
        l_gdProjectStrings: i64 = GDProjectStrings__s_getInstance_0();
        if jexc != 0 { return 0; }
        GDObject__uset_type(this, l_type);
        GDObject__uset_name(this, jm_getString_1(l_jsonObject, jgetf_NAME(l_gdProjectStrings)));
        if jexc != 0 { return 0; }
        if jt(jm_has_1(l_jsonObject, jgetf_TAGS(l_gdProjectStrings))) {
            GDObject__uset_tags(this, jm_getString_1(l_jsonObject, jgetf_TAGS(l_gdProjectStrings)));
            if jexc != 0 { return 0; }
        } else {
            GDObject__uset_tags(this, jgetf_EMPTY_STRING(StringUtil__s_getInstance_0()));
            if jexc != 0 { return 0; }
        }
        l_variableJSONArray: i64 = jm_getJSONArray_1(l_jsonObject, jgetf_VARIABLES(l_gdProjectStrings));
        if jexc != 0 { return 0; }
        l_size: i64 = jm_length_0(l_variableJSONArray);
        if jexc != 0 { return 0; }
        if true {
            l_index: i64 = 0;
            jfirst_N66410 := true;
            for {
                if !jfirst_N66410 {
                    l_index = ji(l_index + 1);
                }
                jfirst_N66410 = false;
                if !jt(jb(l_index < l_size)) { break; }
            jm_add_1(GDObject__uget_variableList(this), GDVariable__new_1(jm_getJSONObject_1(l_variableJSONArray, l_index)));
            if jexc != 0 { break; }
            }
        }
        if jexc != 0 { return 0; }
        if jt(jm_has_1(l_jsonObject, jgetf_EFFECTS(l_gdProjectStrings))) {
            l_effectsJSONArray: i64 = jm_getJSONArray_1(l_jsonObject, jgetf_EFFECTS(l_gdProjectStrings));
            if jexc != 0 { return 0; }
            l_size = jm_length_0(l_effectsJSONArray);
            if jexc != 0 { return 0; }
            if true {
                l_index: i64 = 0;
                jfirst_N66697 := true;
                for {
                    if !jfirst_N66697 {
                        l_index = ji(l_index + 1);
                    }
                    jfirst_N66697 = false;
                    if !jt(jb(l_index < l_size)) { break; }
                jm_add_1(GDObject__uget_effectsList(this), GDEffect__new_1(jm_getJSONObject_1(l_effectsJSONArray, l_index)));
                if jexc != 0 { break; }
                }
            }
            if jexc != 0 { return 0; }
        }
        l_behaviorsJSONArray: i64 = jm_getJSONArray_1(l_jsonObject, jgetf_BEHAVIORS(l_gdProjectStrings));
        if jexc != 0 { return 0; }
        l_size = jm_length_0(l_behaviorsJSONArray);
        if jexc != 0 { return 0; }
        if true {
            l_index: i64 = 0;
            jfirst_N66944 := true;
            for {
                if !jfirst_N66944 {
                    l_index = ji(l_index + 1);
                }
                jfirst_N66944 = false;
                if !jt(jb(l_index < l_size)) { break; }
            jm_add_1(GDObject__uget_behaviorContentList(this), GDBehavior__new_1(jm_getJSONObject_1(l_behaviorsJSONArray, l_index)));
            if jexc != 0 { break; }
            }
        }
        if jexc != 0 { return 0; }
    return 0;
}
GDObject__new_2 :: proc(p_type: i64, p_jsonObject: i64) -> i64 {
    GDObject__clinit();
    this := jnew(jcid_GDObject, jsize_GDObject);
    GDObject__init_2(this, p_type, p_jsonObject);
    if jexc != 0 { return 0; }
    return this;
}

