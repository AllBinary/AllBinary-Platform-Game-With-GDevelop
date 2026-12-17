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
// jimport org.allbinary.logic.string.StringUtil
// jimport org.json.JSONObject

// jclass GDResource extends Object
// jfield GDResource kind name metadata originName originIdentifier userAdded fileAsString
GDResource__sinit: i64 = 0;
GDResource__clinit :: proc() -> i64 {
    if GDResource__sinit != 0 { return 0; }
    GDResource__sinit = 1;
    Object__clinit();
    return 0;
}
GDResource__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDResource__init_2 :: proc(this: i64, p_kind: i64, p_jsonObject: i64) -> i64 {
    l_kind: i64 = p_kind;
    l_jsonObject: i64 = p_jsonObject;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDResource__initFields(this);
        l_gdProjectStrings: i64 = GDProjectStrings__s_getInstance_0();
        if jexc != 0 { return 0; }
        GDResource__uset_kind(this, l_kind);
        GDResource__uset_name(this, jm_getString_1(l_jsonObject, jgetf_NAME(l_gdProjectStrings)));
        if jexc != 0 { return 0; }
        GDResource__uset_metadata(this, jm_getString_1(l_jsonObject, jgetf_METADATA(l_gdProjectStrings)));
        if jexc != 0 { return 0; }
        GDResource__uset_userAdded(this, jm_getBoolean_1(l_jsonObject, jgetf_USER_ADDED(l_gdProjectStrings)));
        if jexc != 0 { return 0; }
        if jt(jm_has_1(l_jsonObject, jgetf_ORIGIN(l_gdProjectStrings))) {
            l_originJSONObject: i64 = jm_getJSONObject_1(l_jsonObject, jgetf_ORIGIN(l_gdProjectStrings));
            if jexc != 0 { return 0; }
            GDResource__uset_originName(this, jm_getString_1(l_originJSONObject, jgetf_NAME(l_gdProjectStrings)));
            if jexc != 0 { return 0; }
            GDResource__uset_originIdentifier(this, jm_getString_1(l_originJSONObject, jgetf_IDENTIFIER(l_gdProjectStrings)));
            if jexc != 0 { return 0; }
        } else {
            GDResource__uset_originName(this, jgetf_NULL_STRING(StringUtil__s_getInstance_0()));
            if jexc != 0 { return 0; }
            GDResource__uset_originIdentifier(this, jgetf_NULL_STRING(StringUtil__s_getInstance_0()));
            if jexc != 0 { return 0; }
        }
        GDResource__uset_fileAsString(this, jm_getString_1(l_jsonObject, jgetf_FILE(l_gdProjectStrings)));
        if jexc != 0 { return 0; }
    return 0;
}
GDResource__new_2 :: proc(p_kind: i64, p_jsonObject: i64) -> i64 {
    GDResource__clinit();
    this := jnew(jcid_GDResource, jsize_GDResource);
    GDResource__init_2(this, p_kind, p_jsonObject);
    if jexc != 0 { return 0; }
    return this;
}

