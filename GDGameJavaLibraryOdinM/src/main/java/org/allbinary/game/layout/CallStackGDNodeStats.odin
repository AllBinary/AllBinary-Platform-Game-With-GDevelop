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

// jclass CallStackGDNodeStats extends Object
// jfield CallStackGDNodeStats logUtil SIZE callStack total
CallStackGDNodeStats__sinit: i64 = 0;
CallStackGDNodeStats__clinit :: proc() -> i64 {
    if CallStackGDNodeStats__sinit != 0 { return 0; }
    CallStackGDNodeStats__sinit = 1;
    Object__clinit();
    return 0;
}
CallStackGDNodeStats__initFields :: proc(this: i64) -> i64 {
    CallStackGDNodeStats__uset_logUtil(this, LogUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    CallStackGDNodeStats__uset_SIZE(this, 16);
    if jexc != 0 { return 0; }
    CallStackGDNodeStats__uset_callStack(this, jr_newArray2(CallStackGDNodeStats__uget_SIZE(this), 6000));
    if jexc != 0 { return 0; }
    CallStackGDNodeStats__uset_total(this, 0);
    if jexc != 0 { return 0; }
    return 0;
}
CallStackGDNodeStats__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return CallStackGDNodeStats__initFields(this);
}
CallStackGDNodeStats__new_0 :: proc() -> i64 {
    CallStackGDNodeStats__clinit();
    this := jnew(jcid_CallStackGDNodeStats, jsize_CallStackGDNodeStats);
    CallStackGDNodeStats__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
CallStackGDNodeStats__m_reset_0 :: proc(this: i64) -> i64 {
        if true {
            l_index2: i64 = 0;
            jfirst_N65898 := true;
            for {
                if !jfirst_N65898 {
                    l_index2 = ji(l_index2 + 1);
                }
                jfirst_N65898 = false;
                if !jt(jb(l_index2 < CallStackGDNodeStats__uget_SIZE(this))) { break; }
            if true {
                l_index: i64 = 0;
                jfirst_N65906 := true;
                for {
                    if !jfirst_N65906 {
                        l_index = ji(l_index + 1);
                    }
                    jfirst_N65906 = false;
                    if !jt(jb(l_index < CallStackGDNodeStats__uget_total(this))) { break; }
                jr_aset(jr_aget(CallStackGDNodeStats__uget_callStack(this), l_index2), l_index, 0);
                if jexc != 0 { break; }
                }
            }
            if jexc != 0 { break; }
            }
        }
        if jexc != 0 { return 0; }
        CallStackGDNodeStats__uset_total(this, 0);
    return 0;
}
CallStackGDNodeStats__m_push_2 :: proc(this: i64, p_index: i64, p_name: i64) -> i64 {
    l_index: i64 = p_index;
    l_name: i64 = p_name;
        jr_aset(jr_aget(CallStackGDNodeStats__uget_callStack(this), l_index), ji(CallStackGDNodeStats__uset_total(this, ji(CallStackGDNodeStats__uget_total(this) + 1)) - 1), l_name);
        if jexc != 0 { return 0; }
    return 0;
}
CallStackGDNodeStats__m_log_2 :: proc(this: i64, p_stringBuilder: i64, p_anyType: i64) -> i64 {
    l_stringBuilder: i64 = p_stringBuilder;
    l_anyType: i64 = p_anyType;
        l_commonStrings: i64 = CommonStrings__s_getInstance_0();
        if jexc != 0 { return 0; }
        l_commonSeps: i64 = CommonSeps__s_getInstance_0();
        if jexc != 0 { return 0; }
        jm_delete_2(l_stringBuilder, 0, jm_length_0(l_stringBuilder));
        if jexc != 0 { return 0; }
        if true {
            l_index2: i64 = 0;
            jfirst_N66406 := true;
            for {
                if !jfirst_N66406 {
                    l_index2 = ji(l_index2 + 1);
                }
                jfirst_N66406 = false;
                if !jt(jb(l_index2 < CallStackGDNodeStats__uget_total(this))) { break; }
            if true {
                l_index: i64 = 0;
                jfirst_N66414 := true;
                for {
                    if !jfirst_N66414 {
                        l_index = ji(l_index + 1);
                    }
                    jfirst_N66414 = false;
                    if !jt(jb(l_index < CallStackGDNodeStats__uget_SIZE(this))) { break; }
                if jt(jb(jr_aget(jr_aget(CallStackGDNodeStats__uget_callStack(this), l_index), l_index2) != 0)) {
                    jm_appendint_1(l_stringBuilder, l_index2);
                    if jexc != 0 { break; }
                    jm_append_1(l_stringBuilder, jgetf_COLON(l_commonSeps));
                    if jexc != 0 { break; }
                    jm_appendint_1(l_stringBuilder, l_index);
                    if jexc != 0 { break; }
                    jm_append_1(l_stringBuilder, jgetf_COLON(l_commonSeps));
                    if jexc != 0 { break; }
                    jm_appendint_1(l_stringBuilder, ji(jr_aget(jr_aget(CallStackGDNodeStats__uget_callStack(this), l_index), l_index2)));
                    if jexc != 0 { break; }
                    jm_append_1(l_stringBuilder, jgetf_SEMICOLON(l_commonSeps));
                    if jexc != 0 { break; }
                    if jt(jb(jm_length_0(l_stringBuilder) > 256)) {
                        jm_putF_3(CallStackGDNodeStats__uget_logUtil(this), jm_toString_0(l_stringBuilder), l_anyType, jgetf_PROCESS(l_commonStrings));
                        if jexc != 0 { break; }
                        jm_delete_2(l_stringBuilder, 0, jm_length_0(l_stringBuilder));
                        if jexc != 0 { break; }
                    }
                }
                }
            }
            if jexc != 0 { break; }
            }
        }
        if jexc != 0 { return 0; }
        if jt(jb(jm_length_0(l_stringBuilder) > 0)) {
            jm_putF_3(CallStackGDNodeStats__uget_logUtil(this), jm_toString_0(l_stringBuilder), l_anyType, jgetf_PROCESS(l_commonStrings));
            if jexc != 0 { return 0; }
        }
    return 0;
}

