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
// jref CallCountGDNodeStats logUtil TOTAL_CALLS totalCalls
CallCountGDNodeStats__sinit: i64 = 0;
CallCountGDNodeStats__clinit :: proc() -> i64 {
    if CallCountGDNodeStats__sinit != 0 { return jr_classInitAgain(CallCountGDNodeStats__sinit, "org.allbinary.game.layout.CallCountGDNodeStats"); }
    CallCountGDNodeStats__sinit = 1;
    Object__clinit();
    if jexc != 0 { CallCountGDNodeStats__sinit = 2; }
    return 0;
}
CallCountGDNodeStats__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    CallCountGDNodeStats__uset_logUtil(this, LogUtil__s_getInstance_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    CallCountGDNodeStats__uset_TOTAL_CALLS(this, jr_str("total calls: "));
    jr_tpop(jfm);
    CallCountGDNodeStats__uset_SIZE(this, 16);
    jr_tpop(jfm);
    CallCountGDNodeStats__uset_totalCalls(this, jr_newArray2(CallCountGDNodeStats__uget_SIZE(this), 15000));
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
CallCountGDNodeStats__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return CallCountGDNodeStats__initFields(this);
}
CallCountGDNodeStats__new_0 :: proc() -> i64 {
    if CallCountGDNodeStats__sinit != 1 { CallCountGDNodeStats__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_CallCountGDNodeStats, jsize_CallCountGDNodeStats);
    CallCountGDNodeStats__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
CallCountGDNodeStats__m_reset_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        if true {
            l_index2: i64 = 0; jr_tpop(jfm);
            jfirst_1 := true;
            for {
                if !jfirst_1 {
                    l_index2 = ji(l_index2 + 1); jr_tpop(jfm);
                }
                jfirst_1 = false;
                if !jr_tv(jt(jb(l_index2 < CallCountGDNodeStats__uget_SIZE(this))), jfm) { break; }
            if true {
                l_index: i64 = 0; jr_tpop(jfm);
                jfirst_2 := true;
                for {
                    if !jfirst_2 {
                        l_index = ji(l_index + 1); jr_tpop(jfm);
                    }
                    jfirst_2 = false;
                    if !jr_tv(jt(jb(l_index < 15000)), jfm) { break; }
                jr_aset((jx(jr_aget(CallCountGDNodeStats__uget_totalCalls(this), l_index2)) or_break jbody), l_index, 0);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                }
            }
            }
        }
    }
    return 0;
}
CallCountGDNodeStats__m_push_2 :: proc(this: i64, p_index: i64, p_name: i64) -> i64 {
    l_index: i64 = p_index;
    l_name: i64 = p_name;
    jfm := jr_enter();
    jbody: {
        jr_aset((jx(jr_aget(CallCountGDNodeStats__uget_totalCalls(this), l_index)) or_break jbody), l_name, jladd(jr_aget((jx(jr_aget(CallCountGDNodeStats__uget_totalCalls(this), l_index)) or_break jbody), l_name), 1));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
CallCountGDNodeStats__m_log_1 :: proc(this: i64, p_stringBuilder: i64) -> i64 {
    l_stringBuilder: i64 = p_stringBuilder;
    jfm := jr_enter();
    jbody: {
        l_commonStrings: i64 = jr_own(CommonStrings__s_getInstance_0()); defer jr_ldrop(&l_commonStrings);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_commonSeps: i64 = jr_own(CommonSeps__s_getInstance_0()); defer jr_ldrop(&l_commonSeps);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_delete_2(l_stringBuilder, 0, (jx(jm_length_0(l_stringBuilder)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_append_1(l_stringBuilder, CallCountGDNodeStats__uget_TOTAL_CALLS(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            l_index: i64 = 0; jr_tpop(jfm);
            jfirst_3 := true;
            for {
                if !jfirst_3 {
                    l_index = ji(l_index + 1); jr_tpop(jfm);
                }
                jfirst_3 = false;
                if !jr_tv(jt(jb(l_index < CallCountGDNodeStats__uget_SIZE(this))), jfm) { break; }
            if true {
                l_index2: i64 = 0; jr_tpop(jfm);
                jfirst_4 := true;
                for {
                    if !jfirst_4 {
                        l_index2 = ji(l_index2 + 1); jr_tpop(jfm);
                    }
                    jfirst_4 = false;
                    if !jr_tv(jt(jb(l_index2 < 15000)), jfm) { break; }
                if jr_tv(jt(jb((jx(jr_aget(jr_aget(CallCountGDNodeStats__uget_totalCalls(this), l_index), l_index2)) or_break jbody) > 20)), jfm) {
                    jm_appendint_1(l_stringBuilder, l_index);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jm_append_1(l_stringBuilder, (jx(jgetf_COLON(l_commonSeps)) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jm_appendint_1(l_stringBuilder, l_index2);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jm_append_1(l_stringBuilder, (jx(jgetf_COLON(l_commonSeps)) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jm_appendlong_1(l_stringBuilder, (jx(jr_aget(jr_aget(CallCountGDNodeStats__uget_totalCalls(this), l_index), l_index2)) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                }
            }
            }
        }
        jm_append_1(l_stringBuilder, (jx(jgetf_NEW_LINE(l_commonSeps)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb((jx(jm_length_0(l_stringBuilder)) or_break jbody) > ji((jx(jm_length_0(CallCountGDNodeStats__uget_TOTAL_CALLS(this))) or_break jbody) + 1))), jfm) {
            jm_putF_3(CallCountGDNodeStats__uget_logUtil(this), jm_toString_0(l_stringBuilder), this, (jx(jgetf_PROCESS(l_commonStrings)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}

