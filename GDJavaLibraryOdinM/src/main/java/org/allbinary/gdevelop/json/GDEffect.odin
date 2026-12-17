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
GDEffect__sinit: i64 = 0;
GDEffect__clinit :: proc() -> i64 {
    if GDEffect__sinit != 0 { return 0; }
    GDEffect__sinit = 1;
    Object__clinit();
    return 0;
}
GDEffect__initFields :: proc(this: i64) -> i64 {
    GDEffect__uset_doubleParameterMap(this, ABHashMap__new_0());
    if jexc != 0 { return 0; }
    GDEffect__uset_stringParameterMap(this, ABHashMap__new_0());
    if jexc != 0 { return 0; }
    GDEffect__uset_booleanParameterMap(this, ABHashMap__new_0());
    if jexc != 0 { return 0; }
    return 0;
}
GDEffect__init_1 :: proc(this: i64, p_jsonObject: i64) -> i64 {
    l_jsonObject: i64 = p_jsonObject;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDEffect__initFields(this);
        l_gdProjectStrings: i64 = GDProjectStrings__s_getInstance_0();
        if jexc != 0 { return 0; }
        GDEffect__uset_name(this, jm_getString_1(l_jsonObject, jgetf_NAME(l_gdProjectStrings)));
        if jexc != 0 { return 0; }
        GDEffect__uset_effectType(this, jm_getString_1(l_jsonObject, jgetf_EFFECT_TYPE(l_gdProjectStrings)));
        if jexc != 0 { return 0; }
    return 0;
}
GDEffect__new_1 :: proc(p_jsonObject: i64) -> i64 {
    GDEffect__clinit();
    this := jnew(jcid_GDEffect, jsize_GDEffect);
    GDEffect__init_1(this, p_jsonObject);
    if jexc != 0 { return 0; }
    return this;
}

