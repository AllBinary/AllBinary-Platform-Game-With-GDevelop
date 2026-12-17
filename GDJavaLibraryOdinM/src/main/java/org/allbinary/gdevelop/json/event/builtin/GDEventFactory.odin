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
// jimport org.json.JSONObject

// jclass GDEventFactory extends Object
GDEventFactory__sinit: i64 = 0;
GDEventFactory__sv_instance: i64 = 0;
GDEventFactory__sget_instance :: proc() -> i64 { GDEventFactory__clinit(); return GDEventFactory__sv_instance; }
GDEventFactory__sset_instance :: proc(v: i64) -> i64 { GDEventFactory__clinit(); GDEventFactory__sv_instance = v; return v; }
GDEventFactory__clinit :: proc() -> i64 {
    if GDEventFactory__sinit != 0 { return 0; }
    GDEventFactory__sinit = 1;
    Object__clinit();
    GDEventFactory__sv_instance = GDEventFactory__new_0();
    return 0;
}
GDEventFactory__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDEventFactory__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GDEventFactory__initFields(this);
}
GDEventFactory__new_0 :: proc() -> i64 {
    GDEventFactory__clinit();
    this := jnew(jcid_GDEventFactory, jsize_GDEventFactory);
    GDEventFactory__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDEventFactory__s_getInstance_0 :: proc() -> i64 {
    GDEventFactory__clinit();
        { return GDEventFactory__sget_instance(); }
    return 0;
}
GDEventFactory__m_create_1 :: proc(this: i64, p_jsonObject: i64) -> i64 {
    l_jsonObject: i64 = p_jsonObject;
        l_gdProjectStrings: i64 = GDProjectStrings__s_getInstance_0();
        if jexc != 0 { return 0; }
        l_eventTypeFactory: i64 = GDEventTypeFactory__s_getInstance_0();
        if jexc != 0 { return 0; }
        l_type: i64 = jm_getString_1(l_jsonObject, jgetf_TYPE(l_gdProjectStrings));
        if jexc != 0 { return 0; }
        l_type = jm_get_1(l_eventTypeFactory, l_type);
        if jexc != 0 { return 0; }
        if jt(jb(l_type == jgetf_COMMENT(l_eventTypeFactory))) {
            { return GDCommentEvent__new_2(l_type, l_jsonObject); }
        } else if jt(jb(l_type == jgetf_FOR_EACH(l_eventTypeFactory))) {
            { return GDForEachEvent__new_2(l_type, l_jsonObject); }
        } else if jt(jb(l_type == jgetf_FOR_EACH_CHILD(l_eventTypeFactory))) {
            { return GDForEachChildVariableEvent__new_2(l_type, l_jsonObject); }
        } else if jt(jb(l_type == jgetf_GROUP(l_eventTypeFactory))) {
            { return GDGroupEvent__new_2(l_type, l_jsonObject); }
        } else if jt(jb(l_type == jgetf_LINK(l_eventTypeFactory))) {
            { return GDLinkEvent__new_2(l_type, l_jsonObject); }
        } else if jt(jb(l_type == jgetf_REPEAT(l_eventTypeFactory))) {
            { return GDRepeatEvent__new_2(l_type, l_jsonObject); }
        } else if jt(jb(l_type == jgetf_STANDARD(l_eventTypeFactory))) {
            { return GDStandardEvent__new_2(l_type, l_jsonObject); }
        } else if jt(jb(l_type == jgetf_WHILE(l_eventTypeFactory))) {
            { return GDWhileEvent__new_2(l_type, l_jsonObject); }
        }
        { return GDEvent__sget_NULL_GDEVENT(); }
    return 0;
}

