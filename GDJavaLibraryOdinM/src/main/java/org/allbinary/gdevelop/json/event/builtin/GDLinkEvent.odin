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
// jimport org.allbinary.string.CommonStrings
// jimport org.allbinary.logic.communication.log.LogUtil
// jimport org.allbinary.logic.string.StringUtil
// jimport org.json.JSONObject

// jclass GDLinkEvent extends GDEvent
// jfield GDLinkEvent logUtil target includeConfig eventsGroupName includeStart includeEnd linkWasInvalid
GDLinkEvent__sinit: i64 = 0;
GDLinkEvent__clinit :: proc() -> i64 {
    if GDLinkEvent__sinit != 0 { return 0; }
    GDLinkEvent__sinit = 1;
    GDEvent__clinit();
    return 0;
}
GDLinkEvent__initFields :: proc(this: i64) -> i64 {
    GDLinkEvent__uset_logUtil(this, LogUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    return 0;
}
GDLinkEvent__init_2 :: proc(this: i64, p_type: i64, p_jsonObject: i64) -> i64 {
    l_type: i64 = p_type;
    l_jsonObject: i64 = p_jsonObject;
        GDEvent__init_2(this, l_type, l_jsonObject);
        if jexc != 0 { return 0; }
        GDLinkEvent__initFields(this);
        l_gdProjectStrings: i64 = GDProjectStrings__s_getInstance_0();
        if jexc != 0 { return 0; }
        l_includeConfigFactory: i64 = GDIncludeConfigFactory__s_getInstance_0();
        if jexc != 0 { return 0; }
        l_includeJSONObject: i64 = jm_getJSONObject_1(l_jsonObject, jgetf_INCLUDE(l_gdProjectStrings));
        if jexc != 0 { return 0; }
        GDLinkEvent__uset_includeConfig(this, jm_getInt_1(l_includeJSONObject, jgetf_INCLUDE_CONFIG(l_gdProjectStrings)));
        if jexc != 0 { return 0; }
        GDLinkEvent__uset_target(this, jm_getString_1(l_jsonObject, jgetf_TARGET(l_gdProjectStrings)));
        if jexc != 0 { return 0; }
        if jt(jb(GDLinkEvent__uget_includeConfig(this) == jgetf_INCLUDE_ALL(l_includeConfigFactory))) {
            GDLinkEvent__uset_eventsGroupName(this, jgetf_NULL_STRING(StringUtil__s_getInstance_0()));
            if jexc != 0 { return 0; }
        } else if jt(jb(GDLinkEvent__uget_includeConfig(this) == jgetf_INCLUDE_EVENTS_GROUP(l_includeConfigFactory))) {
            GDLinkEvent__uset_eventsGroupName(this, jm_getString_1(l_includeJSONObject, jgetf_EVENTS_GROUP(l_gdProjectStrings)));
            if jexc != 0 { return 0; }
        } else {
            GDLinkEvent__uset_eventsGroupName(this, jgetf_NULL_STRING(StringUtil__s_getInstance_0()));
            if jexc != 0 { return 0; }
            l_commonStrings: i64 = CommonStrings__s_getInstance_0();
            if jexc != 0 { return 0; }
            jm_put_4(GDLinkEvent__uget_logUtil(this), jgetf_EXCEPTION(l_commonStrings), this, jgetf_CONSTRUCTOR(l_commonStrings), Exception__new_0());
            if jexc != 0 { return 0; }
        }
        GDLinkEvent__uset_includeStart(this, 0);
        GDLinkEvent__uset_includeEnd(this, 0);
        GDLinkEvent__uset_linkWasInvalid(this, 0);
    return 0;
}
GDLinkEvent__new_2 :: proc(p_type: i64, p_jsonObject: i64) -> i64 {
    GDLinkEvent__clinit();
    this := jnew(jcid_GDLinkEvent, jsize_GDLinkEvent);
    GDLinkEvent__init_2(this, p_type, p_jsonObject);
    if jexc != 0 { return 0; }
    return this;
}

