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

// jclass GDJsonResource extends GDResource
// jfield GDJsonResource disablePreload
GDJsonResource__sinit: i64 = 0;
GDJsonResource__clinit :: proc() -> i64 {
    if GDJsonResource__sinit != 0 { return 0; }
    GDJsonResource__sinit = 1;
    GDResource__clinit();
    return 0;
}
GDJsonResource__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDJsonResource__init_2 :: proc(this: i64, p_kind: i64, p_jsonObject: i64) -> i64 {
    l_kind: i64 = p_kind;
    l_jsonObject: i64 = p_jsonObject;
        GDResource__init_2(this, l_kind, l_jsonObject);
        if jexc != 0 { return 0; }
        GDJsonResource__initFields(this);
        l_gdProjectStrings: i64 = GDProjectStrings__s_getInstance_0();
        if jexc != 0 { return 0; }
        GDJsonResource__uset_disablePreload(this, jm_getBoolean_1(l_jsonObject, jgetf_DISABLE_PRELOAD(l_gdProjectStrings)));
        if jexc != 0 { return 0; }
    return 0;
}
GDJsonResource__new_2 :: proc(p_kind: i64, p_jsonObject: i64) -> i64 {
    GDJsonResource__clinit();
    this := jnew(jcid_GDJsonResource, jsize_GDJsonResource);
    GDJsonResource__init_2(this, p_kind, p_jsonObject);
    if jexc != 0 { return 0; }
    return this;
}

