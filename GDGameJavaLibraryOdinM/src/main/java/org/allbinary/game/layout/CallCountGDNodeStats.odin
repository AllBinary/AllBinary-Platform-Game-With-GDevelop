/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
 *  
 * By agreeing to this license you and any business entity you represent are 
 * legally bound to the AllBinary Open License Version 1 legal agreement. 
 *  
 * You may obtain the AllBinary Open License Version 1 legal agreement from 
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
 *  
 * Created By: Travis Berthelot 
 *   
 */
// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.layout
// jimport org.allbinary.string.CommonStrings
// jimport org.allbinary.logic.communication.log.LogUtil
// jimport org.allbinary.logic.string.StringMaker
// jimport org.allbinary.string.CommonSeps

// jclass CallCountGDNodeStats extends Object
// jfield CallCountGDNodeStats logUtil TOTAL_CALLS SIZE totalCalls
CallCountGDNodeStats__sinit: i64 = 0;
CallCountGDNodeStats__clinit :: proc() -> i64 {
    if CallCountGDNodeStats__sinit != 0 { return 0; }
    CallCountGDNodeStats__sinit = 1;
    Object__clinit();
    return 0;
}
CallCountGDNodeStats__initFields :: proc(this: i64) -> i64 {
    CallCountGDNodeStats__uset_logUtil(this, LogUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    CallCountGDNodeStats__uset_TOTAL_CALLS(this, jr_str("total calls: "));
    if jexc != 0 { return 0; }
    CallCountGDNodeStats__uset_SIZE(this, 16);
    if jexc != 0 { return 0; }
    CallCountGDNodeStats__uset_totalCalls(this, jr_newArray2(CallCountGDNodeStats__uget_SIZE(this), 15000));
    if jexc != 0 { return 0; }
    return 0;
}
CallCountGDNodeStats__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return CallCountGDNodeStats__initFields(this);
}
CallCountGDNodeStats__new_0 :: proc() -> i64 {
    CallCountGDNodeStats__clinit();
    this := jnew(jcid_CallCountGDNodeStats, jsize_CallCountGDNodeStats);
    CallCountGDNodeStats__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
CallCountGDNodeStats__m_reset_0 :: proc(this: i64) -> i64 {
        if true {
            l_index2: i64 = 0;
            jfirst_N65906 := true;
            for {
                if !jfirst_N65906 {
                    l_index2 = ji(l_index2 + 1);
                }
                jfirst_N65906 = false;
                if !jt(jb(l_index2 < CallCountGDNodeStats__uget_SIZE(this))) { break; }
            if true {
                l_index: i64 = 0;
                jfirst_N65914 := true;
                for {
                    if !jfirst_N65914 {
                        l_index = ji(l_index + 1);
                    }
                    jfirst_N65914 = false;
                    if !jt(jb(l_index < 15000)) { break; }
                jr_aset(jr_aget(CallCountGDNodeStats__uget_totalCalls(this), l_index2), l_index, 0);
                if jexc != 0 { break; }
                }
            }
            if jexc != 0 { break; }
            }
        }
        if jexc != 0 { return 0; }
    return 0;
}
CallCountGDNodeStats__m_push_2 :: proc(this: i64, p_index: i64, p_name: i64) -> i64 {
    l_index: i64 = p_index;
    l_name: i64 = p_name;
        jr_aset(jr_aget(CallCountGDNodeStats__uget_totalCalls(this), l_index), l_name, ji(jr_aget(jr_aget(CallCountGDNodeStats__uget_totalCalls(this), l_index), l_name) + 1));
        if jexc != 0 { return 0; }
    return 0;
}
CallCountGDNodeStats__m_log_1 :: proc(this: i64, p_stringBuilder: i64) -> i64 {
    l_stringBuilder: i64 = p_stringBuilder;
        l_commonStrings: i64 = CommonStrings__s_getInstance_0();
        if jexc != 0 { return 0; }
        l_commonSeps: i64 = CommonSeps__s_getInstance_0();
        if jexc != 0 { return 0; }
        jm_delete_2(l_stringBuilder, 0, jm_length_0(l_stringBuilder));
        if jexc != 0 { return 0; }
        jm_append_1(l_stringBuilder, CallCountGDNodeStats__uget_TOTAL_CALLS(this));
        if jexc != 0 { return 0; }
        if true {
            l_index: i64 = 0;
            jfirst_N66401 := true;
            for {
                if !jfirst_N66401 {
                    l_index = ji(l_index + 1);
                }
                jfirst_N66401 = false;
                if !jt(jb(l_index < CallCountGDNodeStats__uget_SIZE(this))) { break; }
            if true {
                l_index2: i64 = 0;
                jfirst_N66409 := true;
                for {
                    if !jfirst_N66409 {
                        l_index2 = ji(l_index2 + 1);
                    }
                    jfirst_N66409 = false;
                    if !jt(jb(l_index2 < 15000)) { break; }
                if jt(jb(jr_aget(jr_aget(CallCountGDNodeStats__uget_totalCalls(this), l_index), l_index2) > 20)) {
                    jm_appendint_1(l_stringBuilder, l_index);
                    if jexc != 0 { break; }
                    jm_append_1(l_stringBuilder, jgetf_COLON(l_commonSeps));
                    if jexc != 0 { break; }
                    jm_appendint_1(l_stringBuilder, l_index2);
                    if jexc != 0 { break; }
                    jm_append_1(l_stringBuilder, jgetf_COLON(l_commonSeps));
                    if jexc != 0 { break; }
                    jm_appendlong_1(l_stringBuilder, jr_aget(jr_aget(CallCountGDNodeStats__uget_totalCalls(this), l_index), l_index2));
                    if jexc != 0 { break; }
                }
                }
            }
            if jexc != 0 { break; }
            }
        }
        if jexc != 0 { return 0; }
        jm_append_1(l_stringBuilder, jgetf_NEW_LINE(l_commonSeps));
        if jexc != 0 { return 0; }
        if jt(jb(jm_length_0(l_stringBuilder) > ji(jm_length_0(CallCountGDNodeStats__uget_TOTAL_CALLS(this)) + 1))) {
            jm_putF_3(CallCountGDNodeStats__uget_logUtil(this), jm_toString_0(l_stringBuilder), this, jgetf_PROCESS(l_commonStrings));
            if jexc != 0 { return 0; }
        }
    return 0;
}

