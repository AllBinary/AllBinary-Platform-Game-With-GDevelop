/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.gdevelop.json
// jimport org.allbinary.util.ABHashMap
// jimport org.allbinary.util.BasicArrayList
// jimport org.allbinary.util.BasicArrayListD
// jimport org.json.JSONArray
// jimport org.json.JSONObject

// jclass GDInitialInstance extends Object
// jfield GDInitialInstance numberPropertiesMap stringPropertiesMap name x y angle zOrder layer personalizedSize width height initialVariableList persistentUuid
GDInitialInstance__sinit: i64 = 0;
GDInitialInstance__clinit :: proc() -> i64 {
    if GDInitialInstance__sinit != 0 { return 0; }
    GDInitialInstance__sinit = 1;
    Object__clinit();
    return 0;
}
GDInitialInstance__initFields :: proc(this: i64) -> i64 {
    GDInitialInstance__uset_numberPropertiesMap(this, ABHashMap__new_0());
    if jexc != 0 { return 0; }
    GDInitialInstance__uset_stringPropertiesMap(this, ABHashMap__new_0());
    if jexc != 0 { return 0; }
    GDInitialInstance__uset_initialVariableList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    return 0;
}
GDInitialInstance__init_1 :: proc(this: i64, p_jsonObject: i64) -> i64 {
    l_jsonObject: i64 = p_jsonObject;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDInitialInstance__initFields(this);
        l_gdProjectStrings: i64 = GDProjectStrings__s_getInstance_0();
        if jexc != 0 { return 0; }
        GDInitialInstance__uset_name(this, jm_getString_1(l_jsonObject, jgetf_NAME(l_gdProjectStrings)));
        if jexc != 0 { return 0; }
        GDInitialInstance__uset_x(this, jm_getDouble_1(l_jsonObject, jgetf_X(l_gdProjectStrings)));
        if jexc != 0 { return 0; }
        GDInitialInstance__uset_y(this, jm_getDouble_1(l_jsonObject, jgetf_Y(l_gdProjectStrings)));
        if jexc != 0 { return 0; }
        GDInitialInstance__uset_angle(this, jm_getDouble_1(l_jsonObject, jgetf_ANGLE(l_gdProjectStrings)));
        if jexc != 0 { return 0; }
        GDInitialInstance__uset_zOrder(this, jm_getInt_1(l_jsonObject, jgetf_Z_ORDER(l_gdProjectStrings)));
        if jexc != 0 { return 0; }
        GDInitialInstance__uset_personalizedSize(this, jm_getBoolean_1(l_jsonObject, jgetf_CUSTOM_SIZE(l_gdProjectStrings)));
        if jexc != 0 { return 0; }
        GDInitialInstance__uset_layer(this, jm_getString_1(l_jsonObject, jgetf_LAYER(l_gdProjectStrings)));
        if jexc != 0 { return 0; }
        GDInitialInstance__uset_width(this, jm_getDouble_1(l_jsonObject, jgetf_WIDTH(l_gdProjectStrings)));
        if jexc != 0 { return 0; }
        GDInitialInstance__uset_height(this, jm_getDouble_1(l_jsonObject, jgetf_HEIGHT(l_gdProjectStrings)));
        if jexc != 0 { return 0; }
        GDInitialInstance__uset_persistentUuid(this, jm_getString_1(l_jsonObject, jgetf_PERSISTED_UUID(l_gdProjectStrings)));
        if jexc != 0 { return 0; }
        l_numberPropertiesJSONArray: i64 = jm_getJSONArray_1(l_jsonObject, jgetf_NUMBER_PROPERTIES(l_gdProjectStrings));
        if jexc != 0 { return 0; }
        l_size: i64 = jm_length_0(l_numberPropertiesJSONArray);
        if jexc != 0 { return 0; }
        l_nextJSONObject: i64 = 0;
        l_name: i64 = 0;
        l_valueAsDouble: i64 = 0;
        if true {
            l_index: i64 = 0;
            jfirst_N67033 := true;
            for {
                if !jfirst_N67033 {
                    l_index = ji(l_index + 1);
                }
                jfirst_N67033 = false;
                if !jt(jb(l_index < l_size)) { break; }
            l_nextJSONObject = jm_getJSONObject_1(l_numberPropertiesJSONArray, l_index);
            if jexc != 0 { break; }
            l_name = jm_getString_1(l_nextJSONObject, jgetf_NAME(l_gdProjectStrings));
            if jexc != 0 { break; }
            l_valueAsDouble = jm_getDouble_1(l_nextJSONObject, jgetf_VALUE(l_gdProjectStrings));
            if jexc != 0 { break; }
            jm_put_2(GDInitialInstance__uget_numberPropertiesMap(this), l_name, l_valueAsDouble);
            if jexc != 0 { break; }
            }
        }
        if jexc != 0 { return 0; }
        l_stringPropertiesJSONArray: i64 = jm_getJSONArray_1(l_jsonObject, jgetf_STRING_PROPERTIES(l_gdProjectStrings));
        if jexc != 0 { return 0; }
        l_size = jm_length_0(l_stringPropertiesJSONArray);
        if jexc != 0 { return 0; }
        l_value: i64 = 0;
        if true {
            l_index: i64 = 0;
            jfirst_N67426 := true;
            for {
                if !jfirst_N67426 {
                    l_index = ji(l_index + 1);
                }
                jfirst_N67426 = false;
                if !jt(jb(l_index < l_size)) { break; }
            l_nextJSONObject = jm_getJSONObject_1(l_stringPropertiesJSONArray, l_index);
            if jexc != 0 { break; }
            l_name = jm_getString_1(l_nextJSONObject, jgetf_NAME(l_gdProjectStrings));
            if jexc != 0 { break; }
            l_value = jm_getString_1(l_nextJSONObject, jgetf_VALUE(l_gdProjectStrings));
            if jexc != 0 { break; }
            jm_put_2(GDInitialInstance__uget_stringPropertiesMap(this), l_name, l_value);
            if jexc != 0 { break; }
            }
        }
        if jexc != 0 { return 0; }
        l_variableJSONArray: i64 = jm_getJSONArray_1(l_jsonObject, jgetf_INITIAL_VARIABLE(l_gdProjectStrings));
        if jexc != 0 { return 0; }
        l_size = jm_length_0(l_variableJSONArray);
        if jexc != 0 { return 0; }
        if true {
            l_index: i64 = 0;
            jfirst_N67792 := true;
            for {
                if !jfirst_N67792 {
                    l_index = ji(l_index + 1);
                }
                jfirst_N67792 = false;
                if !jt(jb(l_index < l_size)) { break; }
            jm_add_1(GDInitialInstance__uget_initialVariableList(this), GDVariable__new_1(jm_getJSONObject_1(l_variableJSONArray, l_index)));
            if jexc != 0 { break; }
            }
        }
        if jexc != 0 { return 0; }
    return 0;
}
GDInitialInstance__new_1 :: proc(p_jsonObject: i64) -> i64 {
    GDInitialInstance__clinit();
    this := jnew(jcid_GDInitialInstance, jsize_GDInitialInstance);
    GDInitialInstance__init_1(this, p_jsonObject);
    if jexc != 0 { return 0; }
    return this;
}

