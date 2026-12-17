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
// jpackage org.allbinary.game.canvas
// jimport org.allbinary.animation.Animation
// jimport org.allbinary.animation.special.SpecialAnimation
// jimport org.allbinary.game.input.GameInputStrings
// jimport org.allbinary.game.input.PlayerGameInput
// jimport org.allbinary.game.input.PlayerInput
// jimport org.allbinary.game.input.event.GameKeyEvent
// jimport org.allbinary.layer.AllBinaryLayerManager
// jimport org.allbinary.string.CommonStrings
// jimport org.allbinary.logic.communication.log.LogUtil
// jimport org.allbinary.util.BasicArrayList
// jimport org.allbinary.util.BasicArrayListD

// jclass GDGameInputProcessor extends Object
// jfield GDGameInputProcessor logUtil gameInputStrings gameKeyEventList removalGameKeyEventList keyEventList removalKeyEventList playerGameInput
GDGameInputProcessor__sinit: i64 = 0;
GDGameInputProcessor__clinit :: proc() -> i64 {
    if GDGameInputProcessor__sinit != 0 { return 0; }
    GDGameInputProcessor__sinit = 1;
    Object__clinit();
    return 0;
}
GDGameInputProcessor__initFields :: proc(this: i64) -> i64 {
    GDGameInputProcessor__uset_logUtil(this, LogUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDGameInputProcessor__uset_gameInputStrings(this, GameInputStrings__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDGameInputProcessor__uset_gameKeyEventList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    GDGameInputProcessor__uset_removalGameKeyEventList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    GDGameInputProcessor__uset_keyEventList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    GDGameInputProcessor__uset_removalKeyEventList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    GDGameInputProcessor__uset_playerGameInput(this, PlayerInput__new_5(GDGameInputProcessor__uget_keyEventList(this), GDGameInputProcessor__uget_removalKeyEventList(this), GDGameInputProcessor__uget_gameKeyEventList(this), GDGameInputProcessor__uget_removalGameKeyEventList(this), 0));
    if jexc != 0 { return 0; }
    return 0;
}
GDGameInputProcessor__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GDGameInputProcessor__initFields(this);
}
GDGameInputProcessor__new_0 :: proc() -> i64 {
    GDGameInputProcessor__clinit();
    this := jnew(jcid_GDGameInputProcessor, jsize_GDGameInputProcessor);
    GDGameInputProcessor__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDGameInputProcessor__m_process_2 :: proc(this: i64, p_allbinaryLayerManager: i64, p_specialAnimation: i64) -> i64 {
    l_allbinaryLayerManager: i64 = p_allbinaryLayerManager;
    l_specialAnimation: i64 = p_specialAnimation;
        if jt(jb(l_specialAnimation == SpecialAnimation__s_getInstance_0())) {
            { return 0; }
        }
        l_globals: i64 = jm_getGlobals_0((l_specialAnimation));
        if jexc != 0 { return 0; }
        l_gameKeyEvent: i64 = 0;
        l_size: i64 = jm_size_0(GDGameInputProcessor__uget_gameKeyEventList(this));
        if jexc != 0 { return 0; }
        if true {
            l_index: i64 = 0;
            jfirst_N66493 := true;
            for {
                if !jfirst_N66493 {
                    l_index = ji(l_index + 1);
                }
                jfirst_N66493 = false;
                if !jt(jb(l_index < l_size)) { break; }
            l_gameKeyEvent = jm_get_1(GDGameInputProcessor__uget_gameKeyEventList(this), l_index);
            if jexc != 0 { break; }
            jm_processEvent_2(jr_aget(jgetf_inputProcessorArray(l_globals), jm_getKey_0(l_gameKeyEvent)), l_allbinaryLayerManager, l_gameKeyEvent);
            if jexc != 0 { break; }
            }
        }
        if jexc != 0 { return 0; }
        l_size2: i64 = jm_size_0(GDGameInputProcessor__uget_removalGameKeyEventList(this));
        if jexc != 0 { return 0; }
        if true {
            l_index: i64 = 0;
            jfirst_N66750 := true;
            for {
                if !jfirst_N66750 {
                    l_index = ji(l_index + 1);
                }
                jfirst_N66750 = false;
                if !jt(jb(l_index < l_size2)) { break; }
            l_gameKeyEvent = jm_get_1(GDGameInputProcessor__uget_removalGameKeyEventList(this), l_index);
            if jexc != 0 { break; }
            jm_processReleasedEvent_2(jr_aget(jgetf_inputProcessorArray(l_globals), jm_getKey_0(l_gameKeyEvent)), l_allbinaryLayerManager, l_gameKeyEvent);
            if jexc != 0 { break; }
            }
        }
        if jexc != 0 { return 0; }
        l_keyAsInteger: i64 = 0;
        l_size3: i64 = jm_size_0(GDGameInputProcessor__uget_keyEventList(this));
        if jexc != 0 { return 0; }
        if jt(jb(l_size3 > 0)) {
            l_keyAsInteger = jm_get_1(GDGameInputProcessor__uget_keyEventList(this), 0);
            if jexc != 0 { return 0; }
            jm_process_2(jr_aget(jgetf_anyKeyProcessorArray(l_globals), 0), l_allbinaryLayerManager, l_keyAsInteger);
            if jexc != 0 { return 0; }
        }
        if true {
            l_index: i64 = 0;
            jfirst_N67172 := true;
            for {
                if !jfirst_N67172 {
                    l_index = ji(l_index + 1);
                }
                jfirst_N67172 = false;
                if !jt(jb(l_index < l_size3)) { break; }
            l_keyAsInteger = jm_get_1(GDGameInputProcessor__uget_keyEventList(this), l_index);
            if jexc != 0 { break; }
            jm_process_2(jr_aget(jgetf_unmappedInputProcessorArray(l_globals), jm_intValue_0(l_keyAsInteger)), l_allbinaryLayerManager, l_keyAsInteger);
            if jexc != 0 { break; }
            }
        }
        if jexc != 0 { return 0; }
        l_size4: i64 = jm_size_0(GDGameInputProcessor__uget_removalKeyEventList(this));
        if jexc != 0 { return 0; }
        if true {
            l_index: i64 = 0;
            jfirst_N67429 := true;
            for {
                if !jfirst_N67429 {
                    l_index = ji(l_index + 1);
                }
                jfirst_N67429 = false;
                if !jt(jb(l_index < l_size4)) { break; }
            l_keyAsInteger = jm_get_1(GDGameInputProcessor__uget_removalKeyEventList(this), l_index);
            if jexc != 0 { break; }
            jm_processReleased_2(jr_aget(jgetf_unmappedInputProcessorArray(l_globals), jm_intValue_0(l_keyAsInteger)), l_allbinaryLayerManager, l_keyAsInteger);
            if jexc != 0 { break; }
            }
        }
        if jexc != 0 { return 0; }
        jm_processInput_1(this, l_allbinaryLayerManager);
        if jexc != 0 { return 0; }
    return 0;
}
GDGameInputProcessor__m_processInput_1 :: proc(this: i64, p_allbinaryLayerManager: i64) -> i64 {
    l_allbinaryLayerManager: i64 = p_allbinaryLayerManager;
        for {
            jm_update_0(GDGameInputProcessor__uget_playerGameInput(this));
            if jexc != 0 { break; }
            break;
        }
        if jexc != 0 && (jr_catch(jcid_Exception)) {
            l_e: i64 = jexc;
            jexc = 0;
            l_commonStrings: i64 = CommonStrings__s_getInstance_0();
            if jexc != 0 { return 0; }
            jm_putF_3(GDGameInputProcessor__uget_logUtil(this), jgetf_EXCEPTION(l_commonStrings), this, jgetf_PROCESS_INPUT(GDGameInputProcessor__uget_gameInputStrings(this)));
            if jexc != 0 { return 0; }
        }
        if jexc != 0 { return 0; }
    return 0;
}
GDGameInputProcessor__m_getPlayerGameInput_0 :: proc(this: i64) -> i64 {
        { return GDGameInputProcessor__uget_playerGameInput(this); }
    return 0;
}
GDGameInputProcessor__m_getGameKeyEventList_0 :: proc(this: i64) -> i64 {
        { return GDGameInputProcessor__uget_gameKeyEventList(this); }
    return 0;
}

