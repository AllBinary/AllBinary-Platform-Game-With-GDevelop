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
// jimport org.json.JSONObject

// jclass GDEffect extends Object
// jfield GDEffect name effectType doubleParameterMap stringParameterMap booleanParameterMap
// jref GDEffect name effectType doubleParameterMap stringParameterMap booleanParameterMap
GDEffect__sinit: i64 = 0;
GDEffect__clinit :: proc() -> i64 {
    if GDEffect__sinit != 0 { return jr_classInitAgain(GDEffect__sinit, "org.allbinary.gdevelop.json.GDEffect"); }
    GDEffect__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDEffect__sinit = 2; }
    return 0;
}
GDEffect__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDEffect__uset_doubleParameterMap(this, ABHashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDEffect__uset_stringParameterMap(this, ABHashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDEffect__uset_booleanParameterMap(this, ABHashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDEffect__init_1 :: proc(this: i64, p_jsonObject: i64) -> i64 {
    l_jsonObject: i64 = p_jsonObject;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDEffect__initFields(this);
    if jexc != 0 { return 0; }
    jfm := jr_enter();
    jbody: {
        l_gdProjectStrings: i64 = jr_own(GDProjectStrings__s_getInstance_0()); defer jr_ldrop(&l_gdProjectStrings);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDEffect__uset_name(this, (jx(jm_getString_1(l_jsonObject, (jx(jgetf_NAME(l_gdProjectStrings)) or_break jbody))) or_break jbody));
        jr_tpop(jfm);
        GDEffect__uset_effectType(this, (jx(jm_getString_1(l_jsonObject, (jx(jgetf_EFFECT_TYPE(l_gdProjectStrings)) or_break jbody))) or_break jbody));
        jr_tpop(jfm);
    }
    return 0;
}
GDEffect__new_1 :: proc(p_jsonObject: i64) -> i64 {
    if GDEffect__sinit != 1 { GDEffect__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDEffect, jsize_GDEffect);
    GDEffect__init_1(this, p_jsonObject);
    if jexc != 0 { return 0; }
    return this;
}

