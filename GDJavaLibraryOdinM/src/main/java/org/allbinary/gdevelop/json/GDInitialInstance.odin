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
// jref GDInitialInstance numberPropertiesMap stringPropertiesMap name layer initialVariableList persistentUuid
GDInitialInstance__sinit: i64 = 0;
GDInitialInstance__clinit :: proc() -> i64 {
    if GDInitialInstance__sinit != 0 { return jr_classInitAgain(GDInitialInstance__sinit, "org.allbinary.gdevelop.json.GDInitialInstance"); }
    GDInitialInstance__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDInitialInstance__sinit = 2; }
    return 0;
}
GDInitialInstance__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDInitialInstance__uset_numberPropertiesMap(this, ABHashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInitialInstance__uset_stringPropertiesMap(this, ABHashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInitialInstance__uset_initialVariableList(this, BasicArrayListD__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDInitialInstance__init_1 :: proc(this: i64, p_jsonObject: i64) -> i64 {
    l_jsonObject: i64 = p_jsonObject;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDInitialInstance__initFields(this);
    if jexc != 0 { return 0; }
    jfm := jr_enter();
    jbody: {
        l_gdProjectStrings: i64 = jr_own(GDProjectStrings__s_getInstance_0()); defer jr_ldrop(&l_gdProjectStrings);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDInitialInstance__uset_name(this, (jx(jm_getString_1(l_jsonObject, (jx(jgetf_NAME(l_gdProjectStrings)) or_break jbody))) or_break jbody));
        jr_tpop(jfm);
        GDInitialInstance__uset_x(this, (jx(jm_getDouble_1(l_jsonObject, (jx(jgetf_X(l_gdProjectStrings)) or_break jbody))) or_break jbody));
        jr_tpop(jfm);
        GDInitialInstance__uset_y(this, (jx(jm_getDouble_1(l_jsonObject, (jx(jgetf_Y(l_gdProjectStrings)) or_break jbody))) or_break jbody));
        jr_tpop(jfm);
        GDInitialInstance__uset_angle(this, (jx(jm_getDouble_1(l_jsonObject, (jx(jgetf_ANGLE(l_gdProjectStrings)) or_break jbody))) or_break jbody));
        jr_tpop(jfm);
        GDInitialInstance__uset_zOrder(this, (jx(jm_getInt_1(l_jsonObject, (jx(jgetf_Z_ORDER(l_gdProjectStrings)) or_break jbody))) or_break jbody));
        jr_tpop(jfm);
        GDInitialInstance__uset_personalizedSize(this, (jx(jm_getBoolean_1(l_jsonObject, (jx(jgetf_CUSTOM_SIZE(l_gdProjectStrings)) or_break jbody))) or_break jbody));
        jr_tpop(jfm);
        GDInitialInstance__uset_layer(this, (jx(jm_getString_1(l_jsonObject, (jx(jgetf_LAYER(l_gdProjectStrings)) or_break jbody))) or_break jbody));
        jr_tpop(jfm);
        GDInitialInstance__uset_width(this, ((jx(jm_getDouble_1(l_jsonObject, (jx(jgetf_WIDTH(l_gdProjectStrings)) or_break jbody))) or_break jbody) if jt(jb(jt(GDInitialInstance__uget_personalizedSize(this)) || jt((jx(jm_has_1(l_jsonObject, (jx(jgetf_WIDTH(l_gdProjectStrings)) or_break jbody))) or_break jbody)))) else jd(0.0)));
        jr_tpop(jfm);
        GDInitialInstance__uset_height(this, ((jx(jm_getDouble_1(l_jsonObject, (jx(jgetf_HEIGHT(l_gdProjectStrings)) or_break jbody))) or_break jbody) if jt(jb(jt(GDInitialInstance__uget_personalizedSize(this)) || jt((jx(jm_has_1(l_jsonObject, (jx(jgetf_HEIGHT(l_gdProjectStrings)) or_break jbody))) or_break jbody)))) else jd(0.0)));
        jr_tpop(jfm);
        GDInitialInstance__uset_persistentUuid(this, ((jx(jm_getString_1(l_jsonObject, (jx(jgetf_PERSISTED_UUID(l_gdProjectStrings)) or_break jbody))) or_break jbody) if jt((jx(jm_has_1(l_jsonObject, (jx(jgetf_PERSISTED_UUID(l_gdProjectStrings)) or_break jbody))) or_break jbody)) else jr_str("")));
        jr_tpop(jfm);
        l_numberPropertiesJSONArray: i64 = jr_own(jm_getJSONArray_1(l_jsonObject, (jx(jgetf_NUMBER_PROPERTIES(l_gdProjectStrings)) or_break jbody))); defer jr_ldrop(&l_numberPropertiesJSONArray);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_size: i64 = jm_length_0(l_numberPropertiesJSONArray);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_nextJSONObject: i64 = 0; defer jr_ldrop(&l_nextJSONObject);
        l_name: i64 = 0; defer jr_ldrop(&l_name);
        l_valueAsDouble: i64 = 0; defer jr_ldrop(&l_valueAsDouble);
        if true {
            l_index: i64 = 0; jr_tpop(jfm);
            jfirst_1 := true;
            for {
                if !jfirst_1 {
                    l_index = ji(l_index + 1); jr_tpop(jfm);
                }
                jfirst_1 = false;
                if !jr_tv(jt(jb(l_index < l_size)), jfm) { break; }
            jr_lset(&l_nextJSONObject, jm_getJSONObject_1(l_numberPropertiesJSONArray, l_index));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jr_lset(&l_name, jm_getString_1(l_nextJSONObject, (jx(jgetf_NAME(l_gdProjectStrings)) or_break jbody)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jr_lset(&l_valueAsDouble, Double__s_valueOf_1(jm_getDouble_1(l_nextJSONObject, (jx(jgetf_VALUE(l_gdProjectStrings)) or_break jbody))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_put_2(GDInitialInstance__uget_numberPropertiesMap(this), l_name, l_valueAsDouble);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
        l_stringPropertiesJSONArray: i64 = jr_own(jm_getJSONArray_1(l_jsonObject, (jx(jgetf_STRING_PROPERTIES(l_gdProjectStrings)) or_break jbody))); defer jr_ldrop(&l_stringPropertiesJSONArray);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_size = jm_length_0(l_stringPropertiesJSONArray);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_value: i64 = 0; defer jr_ldrop(&l_value);
        if true {
            l_index: i64 = 0; jr_tpop(jfm);
            jfirst_2 := true;
            for {
                if !jfirst_2 {
                    l_index = ji(l_index + 1); jr_tpop(jfm);
                }
                jfirst_2 = false;
                if !jr_tv(jt(jb(l_index < l_size)), jfm) { break; }
            jr_lset(&l_nextJSONObject, jm_getJSONObject_1(l_stringPropertiesJSONArray, l_index));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jr_lset(&l_name, jm_getString_1(l_nextJSONObject, (jx(jgetf_NAME(l_gdProjectStrings)) or_break jbody)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jr_lset(&l_value, jm_getString_1(l_nextJSONObject, (jx(jgetf_VALUE(l_gdProjectStrings)) or_break jbody)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_put_2(GDInitialInstance__uget_stringPropertiesMap(this), l_name, l_value);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
        l_variableJSONArray: i64 = jr_own(jm_getJSONArray_1(l_jsonObject, (jx(jgetf_INITIAL_VARIABLE(l_gdProjectStrings)) or_break jbody))); defer jr_ldrop(&l_variableJSONArray);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_size = jm_length_0(l_variableJSONArray);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            l_index: i64 = 0; jr_tpop(jfm);
            jfirst_3 := true;
            for {
                if !jfirst_3 {
                    l_index = ji(l_index + 1); jr_tpop(jfm);
                }
                jfirst_3 = false;
                if !jr_tv(jt(jb(l_index < l_size)), jfm) { break; }
            jm_add_1(GDInitialInstance__uget_initialVariableList(this), (jx(GDVariable__new_1((jx(jm_getJSONObject_1(l_variableJSONArray, l_index)) or_break jbody))) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
    }
    return 0;
}
GDInitialInstance__new_1 :: proc(p_jsonObject: i64) -> i64 {
    if GDInitialInstance__sinit != 1 { GDInitialInstance__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDInitialInstance, jsize_GDInitialInstance);
    GDInitialInstance__init_1(this, p_jsonObject);
    if jexc != 0 { return 0; }
    return this;
}

