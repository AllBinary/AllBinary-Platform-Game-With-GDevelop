/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.gdevelop.json.event.builtin
// jimport org.allbinary.gdevelop.json.GDProjectStrings
// jimport org.allbinary.gdevelop.json.event.GDEvent
// jimport org.allbinary.util.BasicArrayList
// jimport org.json.JSONArray
// jimport org.json.JSONObject

// jclass GDForEachChildVariableEvent extends GDStandardEvent
// jfield GDForEachChildVariableEvent valueIteratorVariableName keyIteratorVariableName iterableVariableName
GDForEachChildVariableEvent__sinit: i64 = 0;
GDForEachChildVariableEvent__clinit :: proc() -> i64 {
    if GDForEachChildVariableEvent__sinit != 0 { return 0; }
    GDForEachChildVariableEvent__sinit = 1;
    GDStandardEvent__clinit();
    return 0;
}
GDForEachChildVariableEvent__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDForEachChildVariableEvent__init_2 :: proc(this: i64, p_type: i64, p_jsonObject: i64) -> i64 {
    l_type: i64 = p_type;
    l_jsonObject: i64 = p_jsonObject;
        GDStandardEvent__init_2(this, l_type, l_jsonObject);
        if jexc != 0 { return 0; }
        GDForEachChildVariableEvent__initFields(this);
        l_gdProjectStrings: i64 = GDProjectStrings__s_getInstance_0();
        if jexc != 0 { return 0; }
        GDForEachChildVariableEvent__uset_valueIteratorVariableName(this, jm_getString_1(l_jsonObject, jgetf_VALUE_ITERATOR_VARIABLE_NAME(l_gdProjectStrings)));
        if jexc != 0 { return 0; }
        GDForEachChildVariableEvent__uset_keyIteratorVariableName(this, jm_getString_1(l_jsonObject, jgetf_KEY_ITERATOR_VARIABLE_NAME(l_gdProjectStrings)));
        if jexc != 0 { return 0; }
        GDForEachChildVariableEvent__uset_iterableVariableName(this, jm_getString_1(l_jsonObject, jgetf_ITERABLE_VARIABLE_NAME(l_gdProjectStrings)));
        if jexc != 0 { return 0; }
    return 0;
}
GDForEachChildVariableEvent__new_2 :: proc(p_type: i64, p_jsonObject: i64) -> i64 {
    GDForEachChildVariableEvent__clinit();
    this := jnew(jcid_GDForEachChildVariableEvent, jsize_GDForEachChildVariableEvent);
    GDForEachChildVariableEvent__init_2(this, p_type, p_jsonObject);
    if jexc != 0 { return 0; }
    return this;
}

