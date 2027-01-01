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
// jpackage org.allbinary.game.input
// jimport org.allbinary.game.input.event.DownKeyEventListenerInterface
// jimport org.allbinary.game.input.event.UpKeyEventListenerInterface
// jimport org.allbinary.logic.communication.log.LogUtil
// jimport org.allbinary.util.BasicArrayList

// jclass PlayerInput extends PlayerGameInput implements DownKeyEventListenerInterface UpKeyEventListenerInterface
// jfield PlayerInput keyEventList removalKeyEventList
// jref PlayerInput keyEventList removalKeyEventList
PlayerInput__sinit: i64 = 0;
PlayerInput__clinit :: proc() -> i64 {
    if PlayerInput__sinit != 0 { return jr_classInitAgain(PlayerInput__sinit, "org.allbinary.game.input.PlayerInput"); }
    PlayerInput__sinit = 1;
    PlayerGameInput__clinit();
    if jexc != 0 { PlayerInput__sinit = 2; }
    return 0;
}
PlayerInput__initFields :: proc(this: i64) -> i64 {
    return 0;
}
PlayerInput__init_5 :: proc(this: i64, p_keyEventList: i64, p_removalKeyEventList: i64, p_gameKeyEventList: i64, p_removalGameKeyEventList: i64, p_playerInputId: i64) -> i64 {
    l_keyEventList: i64 = p_keyEventList;
    l_removalKeyEventList: i64 = p_removalKeyEventList;
    l_gameKeyEventList: i64 = p_gameKeyEventList;
    l_removalGameKeyEventList: i64 = p_removalGameKeyEventList;
    l_playerInputId: i64 = p_playerInputId;
    jfm := jr_enter();
        PlayerGameInput__init_3(this, l_gameKeyEventList, l_removalGameKeyEventList, l_playerInputId);
        if jexc != 0 { return 0; }
        PlayerInput__initFields(this);
        jr_tpop(jfm);
        PlayerInput__uset_keyEventList(this, l_keyEventList);
        jr_tpop(jfm);
        PlayerInput__uset_removalKeyEventList(this, l_removalKeyEventList);
        jr_tpop(jfm);
    return 0;
}
PlayerInput__new_5 :: proc(p_keyEventList: i64, p_removalKeyEventList: i64, p_gameKeyEventList: i64, p_removalGameKeyEventList: i64, p_playerInputId: i64) -> i64 {
    if PlayerInput__sinit != 1 { PlayerInput__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_PlayerInput, jsize_PlayerInput);
    PlayerInput__init_5(this, p_keyEventList, p_removalKeyEventList, p_gameKeyEventList, p_removalGameKeyEventList, p_playerInputId);
    if jexc != 0 { return 0; }
    return this;
}
PlayerInput__m_onDownKey_1 :: proc(this: i64, p_keyInteger: i64) -> i64 {
    l_keyInteger: i64 = p_keyInteger;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb((jx(jm_intValue_0(l_keyInteger)) or_break jbody) > 0)), jfm) {
            jm_addKey_1(this, l_keyInteger);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        } else {
        }
    }
    return 0;
}
PlayerInput__m_onUpKeyEvent_1 :: proc(this: i64, p_keyInteger: i64) -> i64 {
    l_keyInteger: i64 = p_keyInteger;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb((jx(jm_intValue_0(l_keyInteger)) or_break jbody) > 0)), jfm) {
            jm_addKeyForRemoval_1(this, l_keyInteger);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        } else {
        }
    }
    return 0;
}
PlayerInput__m_addKey_1 :: proc(this: i64, p_keyInteger: i64) -> i64 {
    l_keyInteger: i64 = p_keyInteger;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jt(PlayerInput__uget_isRemoveDuplicateKeyPresses(this)) && jt((jx(jm_contains_1(PlayerInput__uget_keyEventList(this), l_keyInteger)) or_break jbody)))), jfm) {
            { return 0; }
        }
        if jr_tv(jt(jb(l_keyInteger != 0)), jfm) {
            jm_add_1(PlayerInput__uget_keyEventList(this), l_keyInteger);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        } else {
            jm_putF_3(PlayerInput__uget_logUtil(this), jr_str("Danger Passed Null KeyEvent"), this, (jx(jgetf_ADD(PlayerInput__uget_commonStrings(this))) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
PlayerInput__m_addKeyForRemoval_1 :: proc(this: i64, p_keyInteger: i64) -> i64 {
    l_keyInteger: i64 = p_keyInteger;
    jfm := jr_enter();
        jm_add_1(PlayerInput__uget_removalKeyEventList(this), l_keyInteger);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
PlayerInput__m_isKeyForRemoval_1 :: proc(this: i64, p_keyInteger: i64) -> i64 {
    l_keyInteger: i64 = p_keyInteger;
    jfm := jr_enter();
        { return jr_tv(jm_contains_1(PlayerInput__uget_removalKeyEventList(this), l_keyInteger), jfm); }
    return 0;
}
PlayerInput__m_clear_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        PlayerGameInput__m_clear_0(this);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(PlayerInput__uget_keyEventList(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
PlayerInput__m_removeNonAIInputGameKeyEvents_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        PlayerGameInput__m_removeNonAIInputGameKeyEvents_0(this);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_list: i64 = jr_own(PlayerInput__uget_keyEventList(this)); defer jr_ldrop(&l_list);
        jr_tpop(jfm);
        if true {
            l_index: i64 = jm_size_0(l_list); jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jfirst_1 := true;
            for {
                jfirst_1 = false;
                if !jr_tv(jt(jb(jr_predec(&l_index) >= 0)), jfm) { break; }
            jm_removeAt_1(l_list, l_index);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
    return 0;
}
PlayerInput__m_update_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        PlayerGameInput__m_update_0(this);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_removeList: i64 = jr_own(PlayerInput__uget_removalKeyEventList(this)); defer jr_ldrop(&l_removeList);
        jr_tpop(jfm);
        l_list: i64 = jr_own(PlayerInput__uget_keyEventList(this)); defer jr_ldrop(&l_list);
        jr_tpop(jfm);
        l_size: i64 = jm_size_0(l_removeList);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            l_index: i64 = 0; jr_tpop(jfm);
            jfirst_2 := true;
            for {
                if !jfirst_2 {
                    l_index = ji(l_index + 1); jr_tpop(jfm);
                }
                jfirst_2 = false;
                if !jr_tv(jt(jb(l_index < l_size)), jfm) { break; }
            l_anyType: i64 = jr_own(jr_aget(jgetf_objectArray(l_removeList), l_index)); defer jr_ldrop(&l_anyType);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if true {
                l_index2: i64 = jm_size_0(l_list); jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jfirst_3 := true;
                for {
                    jfirst_3 = false;
                    if !jr_tv(jt(jb(jr_predec(&l_index2) >= 0)), jfm) { break; }
                if jr_tv(jt(jb((jx(jr_aget(jgetf_objectArray(l_list), l_index2)) or_break jbody) == l_anyType)), jfm) {
                    jm_removeAt_1(l_list, l_index2);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                }
            }
            }
        }
        jm_clear_0(l_removeList);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}

