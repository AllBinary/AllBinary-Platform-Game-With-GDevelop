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
// jimport org.allbinary.util.ABHashMap
// jimport org.allbinary.util.BasicArrayList
// jimport org.allbinary.util.BasicArrayListD
// jimport org.json.JSONArray
// jimport org.json.JSONObject

// jclass GDVariable extends Object
// jfield GDVariable type string value boolValue childVariableMap childVariableList
GDVariable__sinit: i64 = 0;
GDVariable__clinit :: proc() -> i64 {
    if GDVariable__sinit != 0 { return 0; }
    GDVariable__sinit = 1;
    Object__clinit();
    return 0;
}
GDVariable__initFields :: proc(this: i64) -> i64 {
    GDVariable__uset_childVariableMap(this, ABHashMap__new_0());
    if jexc != 0 { return 0; }
    GDVariable__uset_childVariableList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    return 0;
}
GDVariable__init_1 :: proc(this: i64, p_jsonObject: i64) -> i64 {
    l_jsonObject: i64 = p_jsonObject;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDVariable__initFields(this);
        l_gdProjectStrings: i64 = GDProjectStrings__s_getInstance_0();
        if jexc != 0 { return 0; }
        l_typeFactory: i64 = GDTypeFactory__s_getInstance_0();
        if jexc != 0 { return 0; }
        GDVariable__uset_type(this, jm_get_1(l_typeFactory, jm_getString_1(l_jsonObject, jgetf_TYPE(l_gdProjectStrings))));
        if jexc != 0 { return 0; }
        l_string: i64 = 0;
        l_value: i64 = 0;
        l_boolValue: i64 = 0;
        if jt(jm_isPrimitive_1(l_typeFactory, GDVariable__uget_type(this))) {
            if jt(jb(GDVariable__uget_type(this) == jgetf_STRING(l_typeFactory))) {
                l_string = jm_getString_1(l_jsonObject, jgetf_VALUE(l_gdProjectStrings));
                if jexc != 0 { return 0; }
                l_value = jd(0.0);
                l_boolValue = 0;
            } else if jt(jb(GDVariable__uget_type(this) == jgetf_NUMBER(l_typeFactory))) {
                l_string = jgetf_EMPTY_STRING(StringUtil__s_getInstance_0());
                if jexc != 0 { return 0; }
                l_value = jm_getDouble_1(l_jsonObject, jgetf_VALUE(l_gdProjectStrings));
                if jexc != 0 { return 0; }
                l_boolValue = 0;
            } else if jt(jb(GDVariable__uget_type(this) == jgetf_BOOLEAN(l_typeFactory))) {
                l_string = jgetf_EMPTY_STRING(StringUtil__s_getInstance_0());
                if jexc != 0 { return 0; }
                l_value = jd(0.0);
                l_boolValue = jm_getBoolean_1(l_jsonObject, jgetf_VALUE(l_gdProjectStrings));
                if jexc != 0 { return 0; }
            } else {
                l_string = jgetf_EMPTY_STRING(StringUtil__s_getInstance_0());
                if jexc != 0 { return 0; }
                l_value = jd(0.0);
                l_boolValue = 0;
            }
        } else {
            l_string = jgetf_EMPTY_STRING(StringUtil__s_getInstance_0());
            if jexc != 0 { return 0; }
            l_value = jd(0.0);
            l_boolValue = 0;
            if jt(jm_has_1(l_jsonObject, jgetf_CHILDREN(l_gdProjectStrings))) {
                l_variableJSONArray: i64 = jm_getJSONArray_1(l_jsonObject, jgetf_CHILDREN(l_gdProjectStrings));
                if jexc != 0 { return 0; }
                l_size: i64 = jm_length_0(l_variableJSONArray);
                if jexc != 0 { return 0; }
                l_childJSONObject: i64 = 0;
                if true {
                    l_index: i64 = 0;
                    jfirst_N66559 := true;
                    for {
                        if !jfirst_N66559 {
                            l_index = ji(l_index + 1);
                        }
                        jfirst_N66559 = false;
                        if !jt(jb(l_index < l_size)) { break; }
                    l_childJSONObject = jm_getJSONObject_1(l_variableJSONArray, l_index);
                    if jexc != 0 { break; }
                    if jt(jb(GDVariable__uget_type(this) == jgetf_STRUCTURE(l_typeFactory))) {
                        jm_put_2(GDVariable__uget_childVariableMap(this), jm_getString_1(l_childJSONObject, jgetf_NAME(l_gdProjectStrings)), GDVariable__new_1(l_childJSONObject));
                        if jexc != 0 { break; }
                    } else if jt(jb(GDVariable__uget_type(this) == jgetf_ARRAY(l_typeFactory))) {
                        jm_add_1(GDVariable__uget_childVariableList(this), GDVariable__new_1(l_childJSONObject));
                        if jexc != 0 { break; }
                    }
                    }
                }
                if jexc != 0 { return 0; }
            }
        }
        GDVariable__uset_string(this, l_string);
        GDVariable__uset_value(this, l_value);
        GDVariable__uset_boolValue(this, l_boolValue);
    return 0;
}
GDVariable__new_1 :: proc(p_jsonObject: i64) -> i64 {
    GDVariable__clinit();
    this := jnew(jcid_GDVariable, jsize_GDVariable);
    GDVariable__init_1(this, p_jsonObject);
    if jexc != 0 { return 0; }
    return this;
}

