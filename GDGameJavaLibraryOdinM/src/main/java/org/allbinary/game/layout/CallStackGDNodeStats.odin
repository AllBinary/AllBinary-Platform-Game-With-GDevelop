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
// jref CallStackGDNodeStats logUtil callStack
CallStackGDNodeStats__sinit: i64 = 0;
CallStackGDNodeStats__clinit :: proc() -> i64 {
    if CallStackGDNodeStats__sinit != 0 { return jr_classInitAgain(CallStackGDNodeStats__sinit, "org.allbinary.game.layout.CallStackGDNodeStats"); }
    CallStackGDNodeStats__sinit = 1;
    Object__clinit();
    if jexc != 0 { CallStackGDNodeStats__sinit = 2; }
    return 0;
}
CallStackGDNodeStats__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    CallStackGDNodeStats__uset_logUtil(this, LogUtil__s_getInstance_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    CallStackGDNodeStats__uset_SIZE(this, 16);
    jr_tpop(jfm);
    CallStackGDNodeStats__uset_callStack(this, jr_newArray2(CallStackGDNodeStats__uget_SIZE(this), 6000));
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    CallStackGDNodeStats__uset_total(this, 0);
    jr_tpop(jfm);
    return 0;
}
CallStackGDNodeStats__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return CallStackGDNodeStats__initFields(this);
}
CallStackGDNodeStats__new_0 :: proc() -> i64 {
    if CallStackGDNodeStats__sinit != 1 { CallStackGDNodeStats__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_CallStackGDNodeStats, jsize_CallStackGDNodeStats);
    CallStackGDNodeStats__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
CallStackGDNodeStats__m_reset_0 :: proc(this: i64) -> i64 {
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
                if !jr_tv(jt(jb(l_index2 < CallStackGDNodeStats__uget_SIZE(this))), jfm) { break; }
            if true {
                l_index: i64 = 0; jr_tpop(jfm);
                jfirst_2 := true;
                for {
                    if !jfirst_2 {
                        l_index = ji(l_index + 1); jr_tpop(jfm);
                    }
                    jfirst_2 = false;
                    if !jr_tv(jt(jb(l_index < CallStackGDNodeStats__uget_total(this))), jfm) { break; }
                jr_aset((jx(jr_aget(CallStackGDNodeStats__uget_callStack(this), l_index2)) or_break jbody), l_index, 0);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                }
            }
            }
        }
        CallStackGDNodeStats__uset_total(this, 0);
        jr_tpop(jfm);
    }
    return 0;
}
CallStackGDNodeStats__m_push_2 :: proc(this: i64, p_index: i64, p_name: i64) -> i64 {
    l_index: i64 = p_index;
    l_name: i64 = p_name;
    jfm := jr_enter();
    jbody: {
        jr_aset((jx(jr_aget(CallStackGDNodeStats__uget_callStack(this), l_index)) or_break jbody), ji(CallStackGDNodeStats__uset_total(this, ji(CallStackGDNodeStats__uget_total(this) + 1)) - 1), l_name);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
CallStackGDNodeStats__m_log_2 :: proc(this: i64, p_stringBuilder: i64, p_anyType: i64) -> i64 {
    l_stringBuilder: i64 = p_stringBuilder;
    l_anyType: i64 = p_anyType;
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
        if true {
            l_index2: i64 = 0; jr_tpop(jfm);
            jfirst_3 := true;
            for {
                if !jfirst_3 {
                    l_index2 = ji(l_index2 + 1); jr_tpop(jfm);
                }
                jfirst_3 = false;
                if !jr_tv(jt(jb(l_index2 < CallStackGDNodeStats__uget_total(this))), jfm) { break; }
            if true {
                l_index: i64 = 0; jr_tpop(jfm);
                jfirst_4 := true;
                for {
                    if !jfirst_4 {
                        l_index = ji(l_index + 1); jr_tpop(jfm);
                    }
                    jfirst_4 = false;
                    if !jr_tv(jt(jb(l_index < CallStackGDNodeStats__uget_SIZE(this))), jfm) { break; }
                if jr_tv(jt(jb((jx(jr_aget(jr_aget(CallStackGDNodeStats__uget_callStack(this), l_index), l_index2)) or_break jbody) != 0)), jfm) {
                    jm_appendint_1(l_stringBuilder, l_index2);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jm_append_1(l_stringBuilder, (jx(jgetf_COLON(l_commonSeps)) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jm_appendint_1(l_stringBuilder, l_index);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jm_append_1(l_stringBuilder, (jx(jgetf_COLON(l_commonSeps)) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jm_appendint_1(l_stringBuilder, (jx(jr_aget(jr_aget(CallStackGDNodeStats__uget_callStack(this), l_index), l_index2)) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jm_append_1(l_stringBuilder, (jx(jgetf_SEMICOLON(l_commonSeps)) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    if jr_tv(jt(jb((jx(jm_length_0(l_stringBuilder)) or_break jbody) > 256)), jfm) {
                        jm_putF_3(CallStackGDNodeStats__uget_logUtil(this), jm_toString_0(l_stringBuilder), l_anyType, (jx(jgetf_PROCESS(l_commonStrings)) or_break jbody));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        jm_delete_2(l_stringBuilder, 0, (jx(jm_length_0(l_stringBuilder)) or_break jbody));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                    }
                }
                }
            }
            }
        }
        if jr_tv(jt(jb((jx(jm_length_0(l_stringBuilder)) or_break jbody) > 0)), jfm) {
            jm_putF_3(CallStackGDNodeStats__uget_logUtil(this), jm_toString_0(l_stringBuilder), l_anyType, (jx(jgetf_PROCESS(l_commonStrings)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}

