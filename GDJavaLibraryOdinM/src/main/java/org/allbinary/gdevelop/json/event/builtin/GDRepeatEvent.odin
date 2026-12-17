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
// jimport org.allbinary.gdevelop.json.event.GDExpression
// jimport org.json.JSONObject

// jclass GDRepeatEvent extends GDStandardEvent
// jfield GDRepeatEvent repeatNumberExpression repeatNumberExpressionSelected
GDRepeatEvent__sinit: i64 = 0;
GDRepeatEvent__clinit :: proc() -> i64 {
    if GDRepeatEvent__sinit != 0 { return 0; }
    GDRepeatEvent__sinit = 1;
    GDStandardEvent__clinit();
    return 0;
}
GDRepeatEvent__initFields :: proc(this: i64) -> i64 {
    GDRepeatEvent__uset_repeatNumberExpressionSelected(this, 0);
    if jexc != 0 { return 0; }
    return 0;
}
GDRepeatEvent__init_2 :: proc(this: i64, p_type: i64, p_jsonObject: i64) -> i64 {
    l_type: i64 = p_type;
    l_jsonObject: i64 = p_jsonObject;
        GDStandardEvent__init_2(this, l_type, l_jsonObject);
        if jexc != 0 { return 0; }
        GDRepeatEvent__initFields(this);
        l_gdProjectStrings: i64 = GDProjectStrings__s_getInstance_0();
        if jexc != 0 { return 0; }
        GDRepeatEvent__uset_repeatNumberExpression(this, GDExpression__new_1(jm_getString_1(l_jsonObject, jgetf_REPEAT_EXPRESSION(l_gdProjectStrings))));
        if jexc != 0 { return 0; }
    return 0;
}
GDRepeatEvent__new_2 :: proc(p_type: i64, p_jsonObject: i64) -> i64 {
    GDRepeatEvent__clinit();
    this := jnew(jcid_GDRepeatEvent, jsize_GDRepeatEvent);
    GDRepeatEvent__init_2(this, p_type, p_jsonObject);
    if jexc != 0 { return 0; }
    return this;
}

