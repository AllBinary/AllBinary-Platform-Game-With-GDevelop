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
// jimport org.allbinary.gdevelop.json.event.GDInstruction
// jimport org.allbinary.string.CommonStrings
// jimport org.allbinary.logic.communication.log.LogUtil
// jimport org.allbinary.util.BasicArrayList
// jimport org.allbinary.util.BasicArrayListD
// jimport org.json.JSONArray
// jimport org.json.JSONObject

// jclass GDStandardEvent extends GDEvent
// jfield GDStandardEvent conditionList actionList eventList
GDStandardEvent__sinit: i64 = 0;
GDStandardEvent__clinit :: proc() -> i64 {
    if GDStandardEvent__sinit != 0 { return 0; }
    GDStandardEvent__sinit = 1;
    GDEvent__clinit();
    return 0;
}
GDStandardEvent__initFields :: proc(this: i64) -> i64 {
    GDStandardEvent__uset_conditionList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    GDStandardEvent__uset_actionList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    GDStandardEvent__uset_eventList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    return 0;
}
GDStandardEvent__init_2 :: proc(this: i64, p_type: i64, p_jsonObject: i64) -> i64 {
    l_type: i64 = p_type;
    l_jsonObject: i64 = p_jsonObject;
        GDEvent__init_2(this, l_type, l_jsonObject);
        if jexc != 0 { return 0; }
        GDStandardEvent__initFields(this);
        l_gdProjectStrings: i64 = GDProjectStrings__s_getInstance_0();
        if jexc != 0 { return 0; }
        l_eventFactory: i64 = GDEventFactory__s_getInstance_0();
        if jexc != 0 { return 0; }
        l_conditionJSONArray: i64 = jm_getJSONArray_1(l_jsonObject, jgetf_CONDITIIONS(l_gdProjectStrings));
        if jexc != 0 { return 0; }
        l_size: i64 = jm_length_0(l_conditionJSONArray);
        if jexc != 0 { return 0; }
        l_nextJSONObject: i64 = 0;
        if true {
            l_index: i64 = 0;
            jfirst_N66263 := true;
            for {
                if !jfirst_N66263 {
                    l_index = ji(l_index + 1);
                }
                jfirst_N66263 = false;
                if !jt(jb(l_index < l_size)) { break; }
            l_nextJSONObject = jm_getJSONObject_1(l_conditionJSONArray, l_index);
            if jexc != 0 { break; }
            jm_add_1(GDStandardEvent__uget_conditionList(this), GDInstruction__new_1(l_nextJSONObject));
            if jexc != 0 { break; }
            }
        }
        if jexc != 0 { return 0; }
        l_actionJSONArray: i64 = jm_getJSONArray_1(l_jsonObject, jgetf_ACTIONS(l_gdProjectStrings));
        if jexc != 0 { return 0; }
        l_size = jm_length_0(l_actionJSONArray);
        if jexc != 0 { return 0; }
        if true {
            l_index: i64 = 0;
            jfirst_N66532 := true;
            for {
                if !jfirst_N66532 {
                    l_index = ji(l_index + 1);
                }
                jfirst_N66532 = false;
                if !jt(jb(l_index < l_size)) { break; }
            l_nextJSONObject = jm_getJSONObject_1(l_actionJSONArray, l_index);
            if jexc != 0 { break; }
            jm_add_1(GDStandardEvent__uget_actionList(this), GDInstruction__new_1(l_nextJSONObject));
            if jexc != 0 { break; }
            }
        }
        if jexc != 0 { return 0; }
        if jt(jm_has_1(l_jsonObject, jgetf_EVENTS(l_gdProjectStrings))) {
            l_eventJSONArray: i64 = jm_getJSONArray_1(l_jsonObject, jgetf_EVENTS(l_gdProjectStrings));
            if jexc != 0 { return 0; }
            l_size = jm_length_0(l_eventJSONArray);
            if jexc != 0 { return 0; }
            if true {
                l_index: i64 = 0;
                jfirst_N66844 := true;
                for {
                    if !jfirst_N66844 {
                        l_index = ji(l_index + 1);
                    }
                    jfirst_N66844 = false;
                    if !jt(jb(l_index < l_size)) { break; }
                l_nextJSONObject = jm_getJSONObject_1(l_eventJSONArray, l_index);
                if jexc != 0 { break; }
                jm_add_1(GDStandardEvent__uget_eventList(this), jm_create_1(l_eventFactory, l_nextJSONObject));
                if jexc != 0 { break; }
                }
            }
            if jexc != 0 { return 0; }
        }
    return 0;
}
GDStandardEvent__new_2 :: proc(p_type: i64, p_jsonObject: i64) -> i64 {
    GDStandardEvent__clinit();
    this := jnew(jcid_GDStandardEvent, jsize_GDStandardEvent);
    GDStandardEvent__init_2(this, p_type, p_jsonObject);
    if jexc != 0 { return 0; }
    return this;
}

