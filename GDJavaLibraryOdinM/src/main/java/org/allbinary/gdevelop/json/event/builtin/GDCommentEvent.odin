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
// jimport org.allbinary.logic.string.StringUtil
// jimport org.json.JSONObject

// jclass GDCommentEvent extends GDEvent
// jfield GDCommentEvent r g b textR textG textB comment1 comment2
GDCommentEvent__sinit: i64 = 0;
GDCommentEvent__clinit :: proc() -> i64 {
    if GDCommentEvent__sinit != 0 { return 0; }
    GDCommentEvent__sinit = 1;
    GDEvent__clinit();
    return 0;
}
GDCommentEvent__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDCommentEvent__init_2 :: proc(this: i64, p_type: i64, p_jsonObject: i64) -> i64 {
    l_type: i64 = p_type;
    l_jsonObject: i64 = p_jsonObject;
        GDEvent__init_2(this, l_type, l_jsonObject);
        if jexc != 0 { return 0; }
        GDCommentEvent__initFields(this);
        l_gdProjectStrings: i64 = GDProjectStrings__s_getInstance_0();
        if jexc != 0 { return 0; }
        l_colorJSONObject: i64 = jm_getJSONObject_1(l_jsonObject, jgetf_COLOR(l_gdProjectStrings));
        if jexc != 0 { return 0; }
        GDCommentEvent__uset_r(this, jm_getInt_1(l_colorJSONObject, jgetf_R(l_gdProjectStrings)));
        if jexc != 0 { return 0; }
        GDCommentEvent__uset_g(this, jm_getInt_1(l_colorJSONObject, jgetf_G(l_gdProjectStrings)));
        if jexc != 0 { return 0; }
        GDCommentEvent__uset_b(this, jm_getInt_1(l_colorJSONObject, jgetf_B(l_gdProjectStrings)));
        if jexc != 0 { return 0; }
        GDCommentEvent__uset_textR(this, jm_getInt_1(l_colorJSONObject, jgetf_TEXT_R(l_gdProjectStrings)));
        if jexc != 0 { return 0; }
        GDCommentEvent__uset_textG(this, jm_getInt_1(l_colorJSONObject, jgetf_TEXT_G(l_gdProjectStrings)));
        if jexc != 0 { return 0; }
        GDCommentEvent__uset_textB(this, jm_getInt_1(l_colorJSONObject, jgetf_TEXT_B(l_gdProjectStrings)));
        if jexc != 0 { return 0; }
        GDCommentEvent__uset_comment1(this, jm_getString_1(l_jsonObject, jgetf_COMMENT(l_gdProjectStrings)));
        if jexc != 0 { return 0; }
        if jt(jm_has_1(l_jsonObject, jgetf_COMMENT2(l_gdProjectStrings))) {
            GDCommentEvent__uset_comment2(this, jm_getString_1(l_jsonObject, jgetf_COMMENT2(l_gdProjectStrings)));
            if jexc != 0 { return 0; }
        } else {
            GDCommentEvent__uset_comment2(this, jgetf_NULL_STRING(StringUtil__s_getInstance_0()));
            if jexc != 0 { return 0; }
        }
    return 0;
}
GDCommentEvent__new_2 :: proc(p_type: i64, p_jsonObject: i64) -> i64 {
    GDCommentEvent__clinit();
    this := jnew(jcid_GDCommentEvent, jsize_GDCommentEvent);
    GDCommentEvent__init_2(this, p_type, p_jsonObject);
    if jexc != 0 { return 0; }
    return this;
}

