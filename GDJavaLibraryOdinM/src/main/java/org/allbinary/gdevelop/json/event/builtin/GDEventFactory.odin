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
GDEventFactory__sget_instance :: proc() -> i64 { if GDEventFactory__sinit != 1 { GDEventFactory__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDEventFactory__sv_instance); }
GDEventFactory__sset_instance :: proc(v: i64) -> i64 { if GDEventFactory__sinit != 1 { GDEventFactory__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDEventFactory__sv_instance, v); return v; }
GDEventFactory__sbody :: proc() -> i64 {
    jfm := jr_enter();
    jr_sset(&GDEventFactory__sv_instance, GDEventFactory__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDEventFactory__clinit :: proc() -> i64 {
    if GDEventFactory__sinit != 0 { return jr_classInitAgain(GDEventFactory__sinit, "org.allbinary.gdevelop.json.event.builtin.GDEventFactory"); }
    GDEventFactory__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDEventFactory__sinit = 2; return 0; }
    GDEventFactory__sbody();
    if jexc != 0 { GDEventFactory__sinit = 2; jr_classInitFailed(); }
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
    if GDEventFactory__sinit != 1 { GDEventFactory__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDEventFactory, jsize_GDEventFactory);
    GDEventFactory__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDEventFactory__s_getInstance_0 :: proc() -> i64 {
    if GDEventFactory__sinit != 1 { GDEventFactory__clinit(); if jexc != 0 { return 0; } }
    jfm := jr_enter();
        { return jr_ret(GDEventFactory__sget_instance(), jfm); }
    return 0;
}
GDEventFactory__m_create_1 :: proc(this: i64, p_jsonObject: i64) -> i64 {
    l_jsonObject: i64 = p_jsonObject;
    jfm := jr_enter();
    jbody: {
        l_gdProjectStrings: i64 = jr_own(GDProjectStrings__s_getInstance_0()); defer jr_ldrop(&l_gdProjectStrings);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_eventTypeFactory: i64 = jr_own(GDEventTypeFactory__s_getInstance_0()); defer jr_ldrop(&l_eventTypeFactory);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_type: i64 = jr_own(jm_getString_1(l_jsonObject, (jx(jgetf_TYPE(l_gdProjectStrings)) or_break jbody))); defer jr_ldrop(&l_type);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt((jx(jm_equals_1(jr_str("BuiltinCommonInstructions::JsCode"), l_type)) or_break jbody)), jfm) {
            { return jr_ret(GDEvent__new_2(l_type, l_jsonObject), jfm); }
        }
        jr_lset(&l_type, jm_get_1(l_eventTypeFactory, l_type));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(l_type == (jx(jgetf_COMMENT(l_eventTypeFactory)) or_break jbody))), jfm) {
            { return jr_ret(GDCommentEvent__new_2(l_type, l_jsonObject), jfm); }
        } else if jr_tv(jt(jb(l_type == (jx(jgetf_FOR_EACH(l_eventTypeFactory)) or_break jbody))), jfm) {
            { return jr_ret(GDForEachEvent__new_2(l_type, l_jsonObject), jfm); }
        } else if jr_tv(jt(jb(l_type == (jx(jgetf_FOR_EACH_CHILD(l_eventTypeFactory)) or_break jbody))), jfm) {
            { return jr_ret(GDForEachChildVariableEvent__new_2(l_type, l_jsonObject), jfm); }
        } else if jr_tv(jt(jb(l_type == (jx(jgetf_GROUP(l_eventTypeFactory)) or_break jbody))), jfm) {
            { return jr_ret(GDGroupEvent__new_2(l_type, l_jsonObject), jfm); }
        } else if jr_tv(jt(jb(l_type == (jx(jgetf_LINK(l_eventTypeFactory)) or_break jbody))), jfm) {
            { return jr_ret(GDLinkEvent__new_2(l_type, l_jsonObject), jfm); }
        } else if jr_tv(jt(jb(l_type == (jx(jgetf_REPEAT(l_eventTypeFactory)) or_break jbody))), jfm) {
            { return jr_ret(GDRepeatEvent__new_2(l_type, l_jsonObject), jfm); }
        } else if jr_tv(jt(jb(l_type == (jx(jgetf_STANDARD(l_eventTypeFactory)) or_break jbody))), jfm) {
            { return jr_ret(GDStandardEvent__new_2(l_type, l_jsonObject), jfm); }
        } else if jr_tv(jt(jb(l_type == (jx(jgetf_WHILE(l_eventTypeFactory)) or_break jbody))), jfm) {
            { return jr_ret(GDWhileEvent__new_2(l_type, l_jsonObject), jfm); }
        }
        { return jr_ret(GDEvent__sget_NULL_GDEVENT(), jfm); }
    }
    return 0;
}

