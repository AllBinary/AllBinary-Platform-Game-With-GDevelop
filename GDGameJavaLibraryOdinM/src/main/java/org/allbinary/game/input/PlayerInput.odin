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
PlayerInput__sinit: i64 = 0;
PlayerInput__clinit :: proc() -> i64 {
    if PlayerInput__sinit != 0 { return 0; }
    PlayerInput__sinit = 1;
    PlayerGameInput__clinit();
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
        PlayerGameInput__init_3(this, l_gameKeyEventList, l_removalGameKeyEventList, l_playerInputId);
        if jexc != 0 { return 0; }
        PlayerInput__initFields(this);
        PlayerInput__uset_keyEventList(this, l_keyEventList);
        PlayerInput__uset_removalKeyEventList(this, l_removalKeyEventList);
    return 0;
}
PlayerInput__new_5 :: proc(p_keyEventList: i64, p_removalKeyEventList: i64, p_gameKeyEventList: i64, p_removalGameKeyEventList: i64, p_playerInputId: i64) -> i64 {
    PlayerInput__clinit();
    this := jnew(jcid_PlayerInput, jsize_PlayerInput);
    PlayerInput__init_5(this, p_keyEventList, p_removalKeyEventList, p_gameKeyEventList, p_removalGameKeyEventList, p_playerInputId);
    if jexc != 0 { return 0; }
    return this;
}
PlayerInput__m_onDownKey_1 :: proc(this: i64, p_keyInteger: i64) -> i64 {
    l_keyInteger: i64 = p_keyInteger;
        if jt(jb(jm_intValue_0(l_keyInteger) > 0)) {
            jm_addKey_1(this, l_keyInteger);
            if jexc != 0 { return 0; }
        } else {
        }
    return 0;
}
PlayerInput__m_onUpKeyEvent_1 :: proc(this: i64, p_keyInteger: i64) -> i64 {
    l_keyInteger: i64 = p_keyInteger;
        if jt(jb(jm_intValue_0(l_keyInteger) > 0)) {
            jm_addKeyForRemoval_1(this, l_keyInteger);
            if jexc != 0 { return 0; }
        } else {
        }
    return 0;
}
PlayerInput__m_addKey_1 :: proc(this: i64, p_keyInteger: i64) -> i64 {
    l_keyInteger: i64 = p_keyInteger;
        if jt(jb(jt(PlayerInput__uget_isRemoveDuplicateKeyPresses(this)) && jt(jm_contains_1(PlayerInput__uget_keyEventList(this), l_keyInteger)))) {
            { return 0; }
        }
        if jt(jb(l_keyInteger != 0)) {
            jm_add_1(PlayerInput__uget_keyEventList(this), l_keyInteger);
            if jexc != 0 { return 0; }
        } else {
            jm_putF_3(PlayerInput__uget_logUtil(this), jr_str("Danger Passed Null KeyEvent"), this, jgetf_ADD(PlayerInput__uget_commonStrings(this)));
            if jexc != 0 { return 0; }
        }
    return 0;
}
PlayerInput__m_addKeyForRemoval_1 :: proc(this: i64, p_keyInteger: i64) -> i64 {
    l_keyInteger: i64 = p_keyInteger;
        jm_add_1(PlayerInput__uget_removalKeyEventList(this), l_keyInteger);
        if jexc != 0 { return 0; }
    return 0;
}
PlayerInput__m_isKeyForRemoval_1 :: proc(this: i64, p_keyInteger: i64) -> i64 {
    l_keyInteger: i64 = p_keyInteger;
        { return jm_contains_1(PlayerInput__uget_removalKeyEventList(this), l_keyInteger); }
    return 0;
}
PlayerInput__m_clear_0 :: proc(this: i64) -> i64 {
        PlayerGameInput__m_clear_0(this);
        if jexc != 0 { return 0; }
        jm_clear_0(PlayerInput__uget_keyEventList(this));
        if jexc != 0 { return 0; }
    return 0;
}
PlayerInput__m_removeNonAIInputGameKeyEvents_0 :: proc(this: i64) -> i64 {
        PlayerGameInput__m_removeNonAIInputGameKeyEvents_0(this);
        if jexc != 0 { return 0; }
        l_list: i64 = PlayerInput__uget_keyEventList(this);
        if true {
            l_index: i64 = jm_size_0(l_list);
            jfirst_N66867 := true;
            for {
                jfirst_N66867 = false;
                if !jt(jb(jr_predec(&l_index) >= 0)) { break; }
            jm_removeAt_1(l_list, l_index);
            if jexc != 0 { break; }
            }
        }
        if jexc != 0 { return 0; }
    return 0;
}
PlayerInput__m_update_0 :: proc(this: i64) -> i64 {
        PlayerGameInput__m_update_0(this);
        if jexc != 0 { return 0; }
        l_removeList: i64 = PlayerInput__uget_removalKeyEventList(this);
        l_list: i64 = PlayerInput__uget_keyEventList(this);
        l_size: i64 = jm_size_0(l_removeList);
        if jexc != 0 { return 0; }
        if true {
            l_index: i64 = 0;
            jfirst_N67147 := true;
            for {
                if !jfirst_N67147 {
                    l_index = ji(l_index + 1);
                }
                jfirst_N67147 = false;
                if !jt(jb(l_index < l_size)) { break; }
            l_anyType: i64 = jr_aget(jgetf_objectArray(l_removeList), l_index);
            if jexc != 0 { break; }
            if true {
                l_index2: i64 = jm_size_0(l_list);
                jfirst_N67210 := true;
                for {
                    jfirst_N67210 = false;
                    if !jt(jb(jr_predec(&l_index2) >= 0)) { break; }
                if jt(jb(jr_aget(jgetf_objectArray(l_list), l_index2) == l_anyType)) {
                    jm_removeAt_1(l_list, l_index2);
                    if jexc != 0 { break; }
                }
                }
            }
            if jexc != 0 { break; }
            }
        }
        if jexc != 0 { return 0; }
        jm_clear_0(l_removeList);
        if jexc != 0 { return 0; }
    return 0;
}

