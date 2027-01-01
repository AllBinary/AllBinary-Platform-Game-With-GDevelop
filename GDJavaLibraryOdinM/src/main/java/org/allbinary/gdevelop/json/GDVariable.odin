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
// jref GDVariable type string childVariableMap childVariableList
GDVariable__sinit: i64 = 0;
GDVariable__clinit :: proc() -> i64 {
    if GDVariable__sinit != 0 { return jr_classInitAgain(GDVariable__sinit, "org.allbinary.gdevelop.json.GDVariable"); }
    GDVariable__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDVariable__sinit = 2; }
    return 0;
}
GDVariable__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDVariable__uset_childVariableMap(this, ABHashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDVariable__uset_childVariableList(this, BasicArrayListD__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDVariable__init_1 :: proc(this: i64, p_jsonObject: i64) -> i64 {
    l_jsonObject: i64 = p_jsonObject;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDVariable__initFields(this);
    if jexc != 0 { return 0; }
    jfm := jr_enter();
    jbody: {
        l_gdProjectStrings: i64 = jr_own(GDProjectStrings__s_getInstance_0()); defer jr_ldrop(&l_gdProjectStrings);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_typeFactory: i64 = jr_own(GDTypeFactory__s_getInstance_0()); defer jr_ldrop(&l_typeFactory);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDVariable__uset_type(this, (jx(jm_get_1(l_typeFactory, (jx(jm_getString_1(l_jsonObject, (jx(jgetf_TYPE(l_gdProjectStrings)) or_break jbody))) or_break jbody))) or_break jbody));
        jr_tpop(jfm);
        l_string: i64 = 0; defer jr_ldrop(&l_string);
        l_value: i64 = 0;
        l_boolValue: i64 = 0;
        if jr_tv(jt((jx(jm_isPrimitive_1(l_typeFactory, GDVariable__uget_type(this))) or_break jbody)), jfm) {
            if jr_tv(jt(jb(GDVariable__uget_type(this) == (jx(jgetf_STRING(l_typeFactory)) or_break jbody))), jfm) {
                jr_lset(&l_string, jm_getString_1(l_jsonObject, (jx(jgetf_VALUE(l_gdProjectStrings)) or_break jbody)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_value = jd(0.0);
                jr_tpop(jfm);
                l_boolValue = 0;
                jr_tpop(jfm);
            } else if jr_tv(jt(jb(GDVariable__uget_type(this) == (jx(jgetf_NUMBER(l_typeFactory)) or_break jbody))), jfm) {
                jr_lset(&l_string, jgetf_EMPTY_STRING(StringUtil__s_getInstance_0()));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_value = jm_getDouble_1(l_jsonObject, (jx(jgetf_VALUE(l_gdProjectStrings)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_boolValue = 0;
                jr_tpop(jfm);
            } else if jr_tv(jt(jb(GDVariable__uget_type(this) == (jx(jgetf_BOOLEAN(l_typeFactory)) or_break jbody))), jfm) {
                jr_lset(&l_string, jgetf_EMPTY_STRING(StringUtil__s_getInstance_0()));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_value = jd(0.0);
                jr_tpop(jfm);
                l_boolValue = jm_getBoolean_1(l_jsonObject, (jx(jgetf_VALUE(l_gdProjectStrings)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            } else {
                jr_lset(&l_string, jgetf_EMPTY_STRING(StringUtil__s_getInstance_0()));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_value = jd(0.0);
                jr_tpop(jfm);
                l_boolValue = 0;
                jr_tpop(jfm);
            }
        } else {
            jr_lset(&l_string, jgetf_EMPTY_STRING(StringUtil__s_getInstance_0()));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_value = jd(0.0);
            jr_tpop(jfm);
            l_boolValue = 0;
            jr_tpop(jfm);
            if jr_tv(jt((jx(jm_has_1(l_jsonObject, (jx(jgetf_CHILDREN(l_gdProjectStrings)) or_break jbody))) or_break jbody)), jfm) {
                l_variableJSONArray: i64 = jr_own(jm_getJSONArray_1(l_jsonObject, (jx(jgetf_CHILDREN(l_gdProjectStrings)) or_break jbody))); defer jr_ldrop(&l_variableJSONArray);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_size: i64 = jm_length_0(l_variableJSONArray);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_childJSONObject: i64 = 0; defer jr_ldrop(&l_childJSONObject);
                if true {
                    l_index: i64 = 0; jr_tpop(jfm);
                    jfirst_1 := true;
                    for {
                        if !jfirst_1 {
                            l_index = ji(l_index + 1); jr_tpop(jfm);
                        }
                        jfirst_1 = false;
                        if !jr_tv(jt(jb(l_index < l_size)), jfm) { break; }
                    jr_lset(&l_childJSONObject, jm_getJSONObject_1(l_variableJSONArray, l_index));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    if jr_tv(jt(jb(GDVariable__uget_type(this) == (jx(jgetf_STRUCTURE(l_typeFactory)) or_break jbody))), jfm) {
                        jm_put_2(GDVariable__uget_childVariableMap(this), (jx(jm_getString_1(l_childJSONObject, (jx(jgetf_NAME(l_gdProjectStrings)) or_break jbody))) or_break jbody), (jx(GDVariable__new_1(l_childJSONObject)) or_break jbody));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                    } else if jr_tv(jt(jb(GDVariable__uget_type(this) == (jx(jgetf_ARRAY(l_typeFactory)) or_break jbody))), jfm) {
                        jm_add_1(GDVariable__uget_childVariableList(this), (jx(GDVariable__new_1(l_childJSONObject)) or_break jbody));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                    }
                    }
                }
            }
        }
        GDVariable__uset_string(this, l_string);
        jr_tpop(jfm);
        GDVariable__uset_value(this, l_value);
        jr_tpop(jfm);
        GDVariable__uset_boolValue(this, l_boolValue);
        jr_tpop(jfm);
    }
    return 0;
}
GDVariable__new_1 :: proc(p_jsonObject: i64) -> i64 {
    if GDVariable__sinit != 1 { GDVariable__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDVariable, jsize_GDVariable);
    GDVariable__init_1(this, p_jsonObject);
    if jexc != 0 { return 0; }
    return this;
}

