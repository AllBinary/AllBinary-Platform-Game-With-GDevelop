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
// jref GDObject jsonObject type name tags variableList effectsList behaviorContentList
GDObject__sinit: i64 = 0;
GDObject__clinit :: proc() -> i64 {
    if GDObject__sinit != 0 { return jr_classInitAgain(GDObject__sinit, "org.allbinary.gdevelop.json.GDObject"); }
    GDObject__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDObject__sinit = 2; }
    return 0;
}
GDObject__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDObject__uset_variableList(this, BasicArrayListD__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDObject__uset_effectsList(this, BasicArrayListD__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDObject__uset_behaviorContentList(this, BasicArrayListD__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDObject__init_2 :: proc(this: i64, p_type: i64, p_jsonObject: i64) -> i64 {
    l_type: i64 = p_type;
    l_jsonObject: i64 = p_jsonObject;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDObject__initFields(this);
    if jexc != 0 { return 0; }
    jfm := jr_enter();
    jbody: {
        GDObject__uset_jsonObject(this, l_jsonObject);
        jr_tpop(jfm);
        l_gdProjectStrings: i64 = jr_own(GDProjectStrings__s_getInstance_0()); defer jr_ldrop(&l_gdProjectStrings);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDObject__uset_type(this, l_type);
        jr_tpop(jfm);
        GDObject__uset_name(this, (jx(jm_getString_1(l_jsonObject, (jx(jgetf_NAME(l_gdProjectStrings)) or_break jbody))) or_break jbody));
        jr_tpop(jfm);
        if jr_tv(jt((jx(jm_has_1(l_jsonObject, (jx(jgetf_TAGS(l_gdProjectStrings)) or_break jbody))) or_break jbody)), jfm) {
            GDObject__uset_tags(this, (jx(jm_getString_1(l_jsonObject, (jx(jgetf_TAGS(l_gdProjectStrings)) or_break jbody))) or_break jbody));
            jr_tpop(jfm);
        } else {
            GDObject__uset_tags(this, (jx(jgetf_EMPTY_STRING(StringUtil__s_getInstance_0())) or_break jbody));
            jr_tpop(jfm);
        }
        l_variableJSONArray: i64 = jr_own((jm_getJSONArray_1(l_jsonObject, (jx(jgetf_VARIABLES(l_gdProjectStrings)) or_break jbody)) if jt((jx(jm_has_1(l_jsonObject, (jx(jgetf_VARIABLES(l_gdProjectStrings)) or_break jbody))) or_break jbody)) else JSONArray__new_0())); defer jr_ldrop(&l_variableJSONArray);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_size: i64 = jm_length_0(l_variableJSONArray);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            l_index: i64 = 0; jr_tpop(jfm);
            jfirst_1 := true;
            for {
                if !jfirst_1 {
                    l_index = ji(l_index + 1); jr_tpop(jfm);
                }
                jfirst_1 = false;
                if !jr_tv(jt(jb(l_index < l_size)), jfm) { break; }
            jm_add_1(GDObject__uget_variableList(this), (jx(GDVariable__new_1((jx(jm_getJSONObject_1(l_variableJSONArray, l_index)) or_break jbody))) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
        if jr_tv(jt((jx(jm_has_1(l_jsonObject, (jx(jgetf_EFFECTS(l_gdProjectStrings)) or_break jbody))) or_break jbody)), jfm) {
            l_effectsJSONArray: i64 = jr_own(jm_getJSONArray_1(l_jsonObject, (jx(jgetf_EFFECTS(l_gdProjectStrings)) or_break jbody))); defer jr_ldrop(&l_effectsJSONArray);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_size = jm_length_0(l_effectsJSONArray);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if true {
                l_index: i64 = 0; jr_tpop(jfm);
                jfirst_2 := true;
                for {
                    if !jfirst_2 {
                        l_index = ji(l_index + 1); jr_tpop(jfm);
                    }
                    jfirst_2 = false;
                    if !jr_tv(jt(jb(l_index < l_size)), jfm) { break; }
                jm_add_1(GDObject__uget_effectsList(this), (jx(GDEffect__new_1((jx(jm_getJSONObject_1(l_effectsJSONArray, l_index)) or_break jbody))) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                }
            }
        }
        l_behaviorsJSONArray: i64 = jr_own((jm_getJSONArray_1(l_jsonObject, (jx(jgetf_BEHAVIORS(l_gdProjectStrings)) or_break jbody)) if jt((jx(jm_has_1(l_jsonObject, (jx(jgetf_BEHAVIORS(l_gdProjectStrings)) or_break jbody))) or_break jbody)) else JSONArray__new_0())); defer jr_ldrop(&l_behaviorsJSONArray);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_size = jm_length_0(l_behaviorsJSONArray);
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
            jm_add_1(GDObject__uget_behaviorContentList(this), (jx(GDBehavior__new_1((jx(jm_getJSONObject_1(l_behaviorsJSONArray, l_index)) or_break jbody))) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
    }
    return 0;
}
GDObject__new_2 :: proc(p_type: i64, p_jsonObject: i64) -> i64 {
    if GDObject__sinit != 1 { GDObject__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDObject, jsize_GDObject);
    GDObject__init_2(this, p_type, p_jsonObject);
    if jexc != 0 { return 0; }
    return this;
}

