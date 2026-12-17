/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.gdevelop.json.event
// jimport org.allbinary.gdevelop.json.GDProjectStrings
// jimport org.allbinary.logic.string.StringUtil
// jimport org.json.JSONObject

// jclass GDEvent extends Object
// jfield GDEvent type
GDEvent__sinit: i64 = 0;
GDEvent__sv_NULL_GDEVENT: i64 = 0;
GDEvent__sget_NULL_GDEVENT :: proc() -> i64 { GDEvent__clinit(); return GDEvent__sv_NULL_GDEVENT; }
GDEvent__sset_NULL_GDEVENT :: proc(v: i64) -> i64 { GDEvent__clinit(); GDEvent__sv_NULL_GDEVENT = v; return v; }
GDEvent__clinit :: proc() -> i64 {
    if GDEvent__sinit != 0 { return 0; }
    GDEvent__sinit = 1;
    Object__clinit();
    GDEvent__sv_NULL_GDEVENT = GDEvent__new_2(jgetf_NULL_STRING(StringUtil__s_getInstance_0()), JSONObject__sget_NULL_JSONOBJECT());
    return 0;
}
GDEvent__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDEvent__init_2 :: proc(this: i64, p_type: i64, p_jsonObject: i64) -> i64 {
    l_type: i64 = p_type;
    l_jsonObject: i64 = p_jsonObject;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDEvent__initFields(this);
        l_gdProjectStrings: i64 = GDProjectStrings__s_getInstance_0();
        if jexc != 0 { return 0; }
        GDEvent__uset_type(this, l_type);
    return 0;
}
GDEvent__new_2 :: proc(p_type: i64, p_jsonObject: i64) -> i64 {
    GDEvent__clinit();
    this := jnew(jcid_GDEvent, jsize_GDEvent);
    GDEvent__init_2(this, p_type, p_jsonObject);
    if jexc != 0 { return 0; }
    return this;
}

