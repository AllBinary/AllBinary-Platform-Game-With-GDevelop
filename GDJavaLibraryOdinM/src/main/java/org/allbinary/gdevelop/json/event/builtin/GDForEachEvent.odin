/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.gdevelop.json.event.builtin
// jimport org.allbinary.gdevelop.json.event.GDExpression
// jimport org.allbinary.logic.string.StringUtil
// jimport org.json.JSONObject

// jclass GDForEachEvent extends GDStandardEvent
// jfield GDForEachEvent objectsToPickExpression objectsToPickSelected
GDForEachEvent__sinit: i64 = 0;
GDForEachEvent__clinit :: proc() -> i64 {
    if GDForEachEvent__sinit != 0 { return 0; }
    GDForEachEvent__sinit = 1;
    GDStandardEvent__clinit();
    return 0;
}
GDForEachEvent__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDForEachEvent__init_2 :: proc(this: i64, p_type: i64, p_jsonObject: i64) -> i64 {
    l_type: i64 = p_type;
    l_jsonObject: i64 = p_jsonObject;
        GDStandardEvent__init_2(this, l_type, l_jsonObject);
        if jexc != 0 { return 0; }
        GDForEachEvent__initFields(this);
        GDForEachEvent__uset_objectsToPickExpression(this, GDExpression__new_1(jgetf_EMPTY_STRING(StringUtil__s_getInstance_0())));
        if jexc != 0 { return 0; }
        GDForEachEvent__uset_objectsToPickSelected(this, 0);
    return 0;
}
GDForEachEvent__new_2 :: proc(p_type: i64, p_jsonObject: i64) -> i64 {
    GDForEachEvent__clinit();
    this := jnew(jcid_GDForEachEvent, jsize_GDForEachEvent);
    GDForEachEvent__init_2(this, p_type, p_jsonObject);
    if jexc != 0 { return 0; }
    return this;
}

