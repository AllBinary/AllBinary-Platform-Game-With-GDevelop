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
// jimport org.allbinary.gdevelop.json.event.GDExpression
// jimport org.allbinary.gdevelop.json.event.GDInstruction
// jimport org.allbinary.util.BasicArrayList
// jimport org.allbinary.util.BasicArrayListD
// jimport org.json.JSONObject
// jimport org.json.JSONArray

// jclass GDWhileEvent extends GDStandardEvent
// jfield GDWhileEvent whileConditionInstructionList infiniteLoopWarning justCreatedByTheUser
GDWhileEvent__sinit: i64 = 0;
GDWhileEvent__clinit :: proc() -> i64 {
    if GDWhileEvent__sinit != 0 { return 0; }
    GDWhileEvent__sinit = 1;
    GDStandardEvent__clinit();
    return 0;
}
GDWhileEvent__initFields :: proc(this: i64) -> i64 {
    GDWhileEvent__uset_whileConditionInstructionList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    return 0;
}
GDWhileEvent__init_2 :: proc(this: i64, p_type: i64, p_jsonObject: i64) -> i64 {
    l_type: i64 = p_type;
    l_jsonObject: i64 = p_jsonObject;
        GDStandardEvent__init_2(this, l_type, l_jsonObject);
        if jexc != 0 { return 0; }
        GDWhileEvent__initFields(this);
        l_gdProjectStrings: i64 = GDProjectStrings__s_getInstance_0();
        if jexc != 0 { return 0; }
        GDWhileEvent__uset_justCreatedByTheUser(this, 0);
        GDWhileEvent__uset_infiniteLoopWarning(this, jm_getBoolean_1(l_jsonObject, jgetf_INFINITE_LOOP_WARNING(l_gdProjectStrings)));
        if jexc != 0 { return 0; }
        l_whileConditionJSONArray: i64 = jm_getJSONArray_1(l_jsonObject, jgetf_WHILE_CONDITIONS(l_gdProjectStrings));
        if jexc != 0 { return 0; }
        l_size: i64 = jm_length_0(l_whileConditionJSONArray);
        if jexc != 0 { return 0; }
        l_nextJSONObject: i64 = 0;
        if true {
            l_index: i64 = 0;
            jfirst_N66200 := true;
            for {
                if !jfirst_N66200 {
                    l_index = ji(l_index + 1);
                }
                jfirst_N66200 = false;
                if !jt(jb(l_index < l_size)) { break; }
            l_nextJSONObject = jm_getJSONObject_1(l_whileConditionJSONArray, l_index);
            if jexc != 0 { break; }
            jm_add_1(GDWhileEvent__uget_whileConditionInstructionList(this), GDInstruction__new_1(l_nextJSONObject));
            if jexc != 0 { break; }
            }
        }
        if jexc != 0 { return 0; }
    return 0;
}
GDWhileEvent__new_2 :: proc(p_type: i64, p_jsonObject: i64) -> i64 {
    GDWhileEvent__clinit();
    this := jnew(jcid_GDWhileEvent, jsize_GDWhileEvent);
    GDWhileEvent__init_2(this, p_type, p_jsonObject);
    if jexc != 0 { return 0; }
    return this;
}

