/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.gdevelop.json
// jimport org.json.JSONObject

// jclass GDBehavior extends Object
// jfield GDBehavior name type jsonObject
GDBehavior__sinit: i64 = 0;
GDBehavior__clinit :: proc() -> i64 {
    if GDBehavior__sinit != 0 { return 0; }
    GDBehavior__sinit = 1;
    Object__clinit();
    return 0;
}
GDBehavior__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDBehavior__init_1 :: proc(this: i64, p_jsonObject: i64) -> i64 {
    l_jsonObject: i64 = p_jsonObject;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDBehavior__initFields(this);
        l_gdProjectStrings: i64 = GDProjectStrings__s_getInstance_0();
        if jexc != 0 { return 0; }
        GDBehavior__uset_type(this, jm_getString_1(l_jsonObject, jgetf_TYPE(l_gdProjectStrings)));
        if jexc != 0 { return 0; }
        GDBehavior__uset_name(this, jm_getString_1(l_jsonObject, jgetf_NAME(l_gdProjectStrings)));
        if jexc != 0 { return 0; }
        GDBehavior__uset_jsonObject(this, l_jsonObject);
    return 0;
}
GDBehavior__new_1 :: proc(p_jsonObject: i64) -> i64 {
    GDBehavior__clinit();
    this := jnew(jcid_GDBehavior, jsize_GDBehavior);
    GDBehavior__init_1(this, p_jsonObject);
    if jexc != 0 { return 0; }
    return this;
}

