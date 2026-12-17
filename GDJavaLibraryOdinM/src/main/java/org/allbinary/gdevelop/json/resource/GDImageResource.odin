/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.gdevelop.json.resource
// jimport org.allbinary.gdevelop.json.GDProjectStrings
// jimport org.json.JSONObject

// jclass GDImageResource extends GDResource
// jfield GDImageResource smooth
GDImageResource__sinit: i64 = 0;
GDImageResource__clinit :: proc() -> i64 {
    if GDImageResource__sinit != 0 { return 0; }
    GDImageResource__sinit = 1;
    GDResource__clinit();
    return 0;
}
GDImageResource__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDImageResource__init_2 :: proc(this: i64, p_kind: i64, p_jsonObject: i64) -> i64 {
    l_kind: i64 = p_kind;
    l_jsonObject: i64 = p_jsonObject;
        GDResource__init_2(this, l_kind, l_jsonObject);
        if jexc != 0 { return 0; }
        GDImageResource__initFields(this);
        l_gdProjectStrings: i64 = GDProjectStrings__s_getInstance_0();
        if jexc != 0 { return 0; }
        GDImageResource__uset_smooth(this, jm_getBoolean_1(l_jsonObject, jgetf_SMOOTHED(l_gdProjectStrings)));
        if jexc != 0 { return 0; }
    return 0;
}
GDImageResource__new_2 :: proc(p_kind: i64, p_jsonObject: i64) -> i64 {
    GDImageResource__clinit();
    this := jnew(jcid_GDImageResource, jsize_GDImageResource);
    GDImageResource__init_2(this, p_kind, p_jsonObject);
    if jexc != 0 { return 0; }
    return this;
}

