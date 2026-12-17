/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.gdevelop.json.event
// jimport org.allbinary.gdevelop.json.GDProjectStrings
// jimport org.allbinary.util.BasicArrayList
// jimport org.allbinary.util.BasicArrayListD
// jimport org.json.JSONArray
// jimport org.json.JSONObject

// jclass GDInstruction extends Object
// jfield GDInstruction typeValue parametersExpressionList
GDInstruction__sinit: i64 = 0;
GDInstruction__clinit :: proc() -> i64 {
    if GDInstruction__sinit != 0 { return 0; }
    GDInstruction__sinit = 1;
    Object__clinit();
    return 0;
}
GDInstruction__initFields :: proc(this: i64) -> i64 {
    GDInstruction__uset_parametersExpressionList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    return 0;
}
GDInstruction__init_1 :: proc(this: i64, p_jsonObject: i64) -> i64 {
    l_jsonObject: i64 = p_jsonObject;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDInstruction__initFields(this);
        l_gdProjectStrings: i64 = GDProjectStrings__s_getInstance_0();
        if jexc != 0 { return 0; }
        l_typeJSONObject: i64 = jm_getJSONObject_1(l_jsonObject, jgetf_TYPE(l_gdProjectStrings));
        if jexc != 0 { return 0; }
        GDInstruction__uset_typeValue(this, jm_getString_1(l_typeJSONObject, jgetf_VALUE(l_gdProjectStrings)));
        if jexc != 0 { return 0; }
        l_expressionJSONArray: i64 = jm_getJSONArray_1(l_jsonObject, jgetf_PARAMETERS(l_gdProjectStrings));
        if jexc != 0 { return 0; }
        l_size: i64 = jm_length_0(l_expressionJSONArray);
        if jexc != 0 { return 0; }
        if true {
            l_index: i64 = 0;
            jfirst_N66090 := true;
            for {
                if !jfirst_N66090 {
                    l_index = ji(l_index + 1);
                }
                jfirst_N66090 = false;
                if !jt(jb(l_index < l_size)) { break; }
            jm_add_1(GDInstruction__uget_parametersExpressionList(this), GDExpression__new_1(jm_getString_1(l_expressionJSONArray, l_index)));
            if jexc != 0 { break; }
            }
        }
        if jexc != 0 { return 0; }
    return 0;
}
GDInstruction__new_1 :: proc(p_jsonObject: i64) -> i64 {
    GDInstruction__clinit();
    this := jnew(jcid_GDInstruction, jsize_GDInstruction);
    GDInstruction__init_1(this, p_jsonObject);
    if jexc != 0 { return 0; }
    return this;
}

