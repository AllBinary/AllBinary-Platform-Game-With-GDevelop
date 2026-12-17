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
// jimport org.allbinary.gdevelop.json.event.GDExpression
// jimport org.allbinary.util.BasicArrayList
// jimport org.allbinary.util.BasicArrayListD
// jimport org.json.JSONArray
// jimport org.json.JSONObject

// jclass GDGroupEvent extends GDEvent
// jfield GDGroupEvent name source creationTime colorR colorG colorB parametersExpressionList eventList
GDGroupEvent__sinit: i64 = 0;
GDGroupEvent__clinit :: proc() -> i64 {
    if GDGroupEvent__sinit != 0 { return 0; }
    GDGroupEvent__sinit = 1;
    GDEvent__clinit();
    return 0;
}
GDGroupEvent__initFields :: proc(this: i64) -> i64 {
    GDGroupEvent__uset_parametersExpressionList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    GDGroupEvent__uset_eventList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    return 0;
}
GDGroupEvent__init_2 :: proc(this: i64, p_type: i64, p_jsonObject: i64) -> i64 {
    l_type: i64 = p_type;
    l_jsonObject: i64 = p_jsonObject;
        GDEvent__init_2(this, l_type, l_jsonObject);
        if jexc != 0 { return 0; }
        GDGroupEvent__initFields(this);
        l_gdProjectStrings: i64 = GDProjectStrings__s_getInstance_0();
        if jexc != 0 { return 0; }
        l_eventFactory: i64 = GDEventFactory__s_getInstance_0();
        if jexc != 0 { return 0; }
        GDGroupEvent__uset_name(this, jm_getString_1(l_jsonObject, jgetf_NAME(l_gdProjectStrings)));
        if jexc != 0 { return 0; }
        GDGroupEvent__uset_source(this, jm_getString_1(l_jsonObject, jgetf_SOURCE(l_gdProjectStrings)));
        if jexc != 0 { return 0; }
        GDGroupEvent__uset_creationTime(this, jm_getInt_1(l_jsonObject, jgetf_CREATION_TIME(l_gdProjectStrings)));
        if jexc != 0 { return 0; }
        GDGroupEvent__uset_colorR(this, jm_getInt_1(l_jsonObject, jgetf_COLOR_R(l_gdProjectStrings)));
        if jexc != 0 { return 0; }
        GDGroupEvent__uset_colorG(this, jm_getInt_1(l_jsonObject, jgetf_COLOR_G(l_gdProjectStrings)));
        if jexc != 0 { return 0; }
        GDGroupEvent__uset_colorB(this, jm_getInt_1(l_jsonObject, jgetf_COLOR_B(l_gdProjectStrings)));
        if jexc != 0 { return 0; }
        l_expressionJSONArray: i64 = jm_getJSONArray_1(l_jsonObject, jgetf_PARAMETERS(l_gdProjectStrings));
        if jexc != 0 { return 0; }
        l_size: i64 = jm_length_0(l_expressionJSONArray);
        if jexc != 0 { return 0; }
        l_nextJSONObject: i64 = 0;
        if true {
            l_index: i64 = 0;
            jfirst_N66691 := true;
            for {
                if !jfirst_N66691 {
                    l_index = ji(l_index + 1);
                }
                jfirst_N66691 = false;
                if !jt(jb(l_index < l_size)) { break; }
            jm_add_1(GDGroupEvent__uget_parametersExpressionList(this), GDExpression__new_1(jm_getString_1(l_expressionJSONArray, l_index)));
            if jexc != 0 { break; }
            }
        }
        if jexc != 0 { return 0; }
        l_eventJSONArray: i64 = jm_getJSONArray_1(l_jsonObject, jgetf_EVENTS(l_gdProjectStrings));
        if jexc != 0 { return 0; }
        l_size = jm_length_0(l_eventJSONArray);
        if jexc != 0 { return 0; }
        if true {
            l_index: i64 = 0;
            jfirst_N66935 := true;
            for {
                if !jfirst_N66935 {
                    l_index = ji(l_index + 1);
                }
                jfirst_N66935 = false;
                if !jt(jb(l_index < l_size)) { break; }
            l_nextJSONObject = jm_getJSONObject_1(l_eventJSONArray, l_index);
            if jexc != 0 { break; }
            jm_add_1(GDGroupEvent__uget_eventList(this), jm_create_1(l_eventFactory, l_nextJSONObject));
            if jexc != 0 { break; }
            }
        }
        if jexc != 0 { return 0; }
    return 0;
}
GDGroupEvent__new_2 :: proc(p_type: i64, p_jsonObject: i64) -> i64 {
    GDGroupEvent__clinit();
    this := jnew(jcid_GDGroupEvent, jsize_GDGroupEvent);
    GDGroupEvent__init_2(this, p_type, p_jsonObject);
    if jexc != 0 { return 0; }
    return this;
}

