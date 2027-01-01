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
// jimport java.util.WeakHashMap
// jimport java.util.concurrent.ConcurrentLinkedQueue
// jimport javax.microedition.lcdui.Canvas
// jimport org.allbinary.animation.Animation
// jimport org.allbinary.game.input.GDRGameInputProcessor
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
// jfield GDGameInputProcessor logUtil gameInputStrings heldLetters currentLetters digitEvents physicalSpace physicalControl gameKeyEventList removalGameKeyEventList keyEventList removalKeyEventList playerGameInput
// jref GDGameInputProcessor logUtil gameInputStrings heldLetters currentLetters digitEvents physicalSpace physicalControl gameKeyEventList removalGameKeyEventList keyEventList removalKeyEventList playerGameInput
// jprivate GDGameInputProcessor processLetters_2
// jprivate GDGameInputProcessor createDigitEvents_0
GDGameInputProcessor__sinit: i64 = 0;
GDGameInputProcessor__sv_LETTER_SCENES: i64 = 0;
GDGameInputProcessor__sget_LETTER_SCENES :: proc() -> i64 { if GDGameInputProcessor__sinit != 1 { GDGameInputProcessor__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDGameInputProcessor__sv_LETTER_SCENES); }
GDGameInputProcessor__sset_LETTER_SCENES :: proc(v: i64) -> i64 { if GDGameInputProcessor__sinit != 1 { GDGameInputProcessor__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDGameInputProcessor__sv_LETTER_SCENES, v); return v; }
GDGameInputProcessor__sv_NO_LETTERS: i64 = 0;
GDGameInputProcessor__sget_NO_LETTERS :: proc() -> i64 { if GDGameInputProcessor__sinit != 1 { GDGameInputProcessor__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDGameInputProcessor__sv_NO_LETTERS); }
GDGameInputProcessor__sset_NO_LETTERS :: proc(v: i64) -> i64 { if GDGameInputProcessor__sinit != 1 { GDGameInputProcessor__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDGameInputProcessor__sv_NO_LETTERS, v); return v; }
GDGameInputProcessor__sv_activeLetters: i64 = 0;
GDGameInputProcessor__sget_activeLetters :: proc() -> i64 { if GDGameInputProcessor__sinit != 1 { GDGameInputProcessor__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDGameInputProcessor__sv_activeLetters); }
GDGameInputProcessor__sset_activeLetters :: proc(v: i64) -> i64 { if GDGameInputProcessor__sinit != 1 { GDGameInputProcessor__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDGameInputProcessor__sv_activeLetters, v); return v; }
GDGameInputProcessor__sv_boundLetters: i64 = 0;
GDGameInputProcessor__sget_boundLetters :: proc() -> i64 { if GDGameInputProcessor__sinit != 1 { GDGameInputProcessor__clinit(); if jexc != 0 { return 0; } } return GDGameInputProcessor__sv_boundLetters; }
GDGameInputProcessor__sset_boundLetters :: proc(v: i64) -> i64 { if GDGameInputProcessor__sinit != 1 { GDGameInputProcessor__clinit(); if jexc != 0 { return 0; } } GDGameInputProcessor__sv_boundLetters = v; return v; }
GDGameInputProcessor__sv_SPACE: i64 = 0;
GDGameInputProcessor__sget_SPACE :: proc() -> i64 { if GDGameInputProcessor__sinit != 1 { GDGameInputProcessor__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDGameInputProcessor__sv_SPACE); }
GDGameInputProcessor__sset_SPACE :: proc(v: i64) -> i64 { if GDGameInputProcessor__sinit != 1 { GDGameInputProcessor__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDGameInputProcessor__sv_SPACE, v); return v; }
GDGameInputProcessor__sv_CONTROL: i64 = 0;
GDGameInputProcessor__sget_CONTROL :: proc() -> i64 { if GDGameInputProcessor__sinit != 1 { GDGameInputProcessor__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDGameInputProcessor__sv_CONTROL); }
GDGameInputProcessor__sset_CONTROL :: proc(v: i64) -> i64 { if GDGameInputProcessor__sinit != 1 { GDGameInputProcessor__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDGameInputProcessor__sv_CONTROL, v); return v; }
GDGameInputProcessor__sv_RETURN: i64 = 0;
GDGameInputProcessor__sget_RETURN :: proc() -> i64 { if GDGameInputProcessor__sinit != 1 { GDGameInputProcessor__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDGameInputProcessor__sv_RETURN); }
GDGameInputProcessor__sset_RETURN :: proc(v: i64) -> i64 { if GDGameInputProcessor__sinit != 1 { GDGameInputProcessor__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDGameInputProcessor__sv_RETURN, v); return v; }
GDGameInputProcessor__sv_DIGITS: i64 = 0;
GDGameInputProcessor__sget_DIGITS :: proc() -> i64 { if GDGameInputProcessor__sinit != 1 { GDGameInputProcessor__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDGameInputProcessor__sv_DIGITS); }
GDGameInputProcessor__sset_DIGITS :: proc(v: i64) -> i64 { if GDGameInputProcessor__sinit != 1 { GDGameInputProcessor__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDGameInputProcessor__sv_DIGITS, v); return v; }
GDGameInputProcessor__sbody :: proc() -> i64 {
    jfm := jr_enter();
    jr_sset(&GDGameInputProcessor__sv_LETTER_SCENES, WeakHashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    jr_sset(&GDGameInputProcessor__sv_NO_LETTERS, ConcurrentLinkedQueue__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    jr_sset(&GDGameInputProcessor__sv_activeLetters, GDGameInputProcessor__sget_NO_LETTERS());
    jr_tpop(jfm);
    jr_sset(&GDGameInputProcessor__sv_SPACE, PhysicalKey__new_1(32));
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    jr_sset(&GDGameInputProcessor__sv_CONTROL, PhysicalKey__new_1(17));
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    jr_sset(&GDGameInputProcessor__sv_RETURN, PhysicalKey__new_1(Canvas__sget_KEY_NUM0()));
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    jr_sset(&GDGameInputProcessor__sv_DIGITS, GDGameInputProcessor__s_createDigitKeys_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDGameInputProcessor__clinit :: proc() -> i64 {
    if GDGameInputProcessor__sinit != 0 { return jr_classInitAgain(GDGameInputProcessor__sinit, "org.allbinary.game.canvas.GDGameInputProcessor"); }
    GDGameInputProcessor__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDGameInputProcessor__sinit = 2; return 0; }
    GDGameInputProcessor__sbody();
    if jexc != 0 { GDGameInputProcessor__sinit = 2; jr_classInitFailed(); }
    return 0;
}
GDGameInputProcessor__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
    GDGameInputProcessor__uset_logUtil(this, LogUtil__s_getInstance_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDGameInputProcessor__uset_gameInputStrings(this, GameInputStrings__s_getInstance_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDGameInputProcessor__uset_heldLetters(this, jr_newArray(26));
    jr_tpop(jfm);
    GDGameInputProcessor__uset_currentLetters(this, GDGameInputProcessor__sget_NO_LETTERS());
    jr_tpop(jfm);
    GDGameInputProcessor__uset_digitEvents(this, jm_createDigitEvents_0(this));
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDGameInputProcessor__uset_physicalSpace(this, GameKeyEvent__s_createEvent_3(this, 0, (jx(jgetf_code(GDGameInputProcessor__sget_SPACE())) or_break jbody)));
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDGameInputProcessor__uset_physicalControl(this, GameKeyEvent__s_createEvent_3(this, 0, (jx(jgetf_code(GDGameInputProcessor__sget_CONTROL())) or_break jbody)));
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDGameInputProcessor__uset_gameKeyEventList(this, BasicArrayListD__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDGameInputProcessor__uset_removalGameKeyEventList(this, BasicArrayListD__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDGameInputProcessor__uset_keyEventList(this, BasicArrayListD__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDGameInputProcessor__uset_removalKeyEventList(this, BasicArrayListD__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDGameInputProcessor__uset_playerGameInput(this, PlayerInput__new_5(GDGameInputProcessor__uget_keyEventList(this), GDGameInputProcessor__uget_removalKeyEventList(this), GDGameInputProcessor__uget_gameKeyEventList(this), GDGameInputProcessor__uget_removalGameKeyEventList(this), 0));
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    }
    return 0;
}
GDGameInputProcessor__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GDGameInputProcessor__initFields(this);
}
GDGameInputProcessor__new_0 :: proc() -> i64 {
    if GDGameInputProcessor__sinit != 1 { GDGameInputProcessor__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDGameInputProcessor, jsize_GDGameInputProcessor);
    GDGameInputProcessor__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDGameInputProcessor__s_enqueueBoundLetter_2 :: proc(p_letter: i64, p_down: i64) -> i64 {
    if GDGameInputProcessor__sinit != 1 { GDGameInputProcessor__clinit(); if jexc != 0 { return 0; } }
    l_letter: i64 = p_letter;
    l_down: i64 = p_down;
    jfm := jr_enter();
        if jr_tv(jt(jb(jt(jb(jt(jb(l_letter < 65)) || jt(jb(l_letter > 90)))) || jt(jb(((GDGameInputProcessor__sget_boundLetters() & (jishl(1, (ji(l_letter - 65)))))) == 0)))), jfm) {
            { return 0; }
        }
        { return jr_tv(GDGameInputProcessor__s_enqueueLetter_2(l_letter, l_down), jfm); }
    return 0;
}
GDGameInputProcessor__s_registerLetterInput_1 :: proc(p_scene: i64) -> i64 {
    if GDGameInputProcessor__sinit != 1 { GDGameInputProcessor__clinit(); if jexc != 0 { return 0; } }
    l_scene: i64 = p_scene;
    jfm := jr_enter();
    jbody: {
        if true {
            jlock: i64 = jr_own(GDGameInputProcessor__sget_LETTER_SCENES()); defer jr_ldrop(&jlock); jr_tpop(jfm);
            if jlock == 0 { jr_npe(); return 0; }
            if jr_tv(jt(jnot((jx(jm_containsKey_1(GDGameInputProcessor__sget_LETTER_SCENES(), l_scene)) or_break jbody))), jfm) {
                jm_put_2(GDGameInputProcessor__sget_LETTER_SCENES(), l_scene, (jx(ConcurrentLinkedQueue__new_0()) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
        }
    }
    return 0;
}
GDGameInputProcessor__s_enqueueLetter_2 :: proc(p_letter: i64, p_down: i64) -> i64 {
    if GDGameInputProcessor__sinit != 1 { GDGameInputProcessor__clinit(); if jexc != 0 { return 0; } }
    l_letter: i64 = p_letter;
    l_down: i64 = p_down;
    jfm := jr_enter();
        l_events: i64 = jr_own(GDGameInputProcessor__sget_activeLetters()); defer jr_ldrop(&l_events);
        jr_tpop(jfm);
        if jr_tv(jt(jb(jt(jb(jt(jb(l_events == GDGameInputProcessor__sget_NO_LETTERS())) || jt(jb(l_letter < 65)))) || jt(jb(l_letter > 90)))), jfm) {
            { return 0; }
        }
        jm_offer_1(l_events, Integer__s_valueOf_1((l_letter if jt(l_down) else ji(0 - l_letter))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return 1; }
    return 0;
}
GDGameInputProcessor__m_processLetters_2 :: proc(this: i64, p_globals: i64, p_manager: i64) -> i64 {
    l_globals: i64 = p_globals;
    l_manager: i64 = p_manager;
    jfm := jr_enter();
    jbody: {
        l_events: i64 = 0; defer jr_ldrop(&l_events);
        l_polled: i64 = jm_polledLetterMask_0((jx(jgetf_instructions(l_globals)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            jlock: i64 = jr_own(GDGameInputProcessor__sget_LETTER_SCENES()); defer jr_ldrop(&jlock); jr_tpop(jfm);
            if jlock == 0 { jr_npe(); return 0; }
            if jr_tv(jt(jb(jt(jb(l_polled != 0)) && jt(jnot((jx(jm_containsKey_1(GDGameInputProcessor__sget_LETTER_SCENES(), l_globals)) or_break jbody))))), jfm) {
                GDGameInputProcessor__s_registerLetterInput_1(l_globals);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            if jr_tv(jt(jnot((jx(jm_containsKey_1(GDGameInputProcessor__sget_LETTER_SCENES(), l_globals)) or_break jbody))), jfm) {
                if true {
                    l_key: i64 = 97; jr_tpop(jfm);
                    jfirst_1 := true;
                    for {
                        if !jfirst_1 {
                            l_key = ji(l_key + 1); jr_tpop(jfm);
                        }
                        jfirst_1 = false;
                        if !jr_tv(jt(jb(jt(jb(l_key <= 122)) && jt(jb(l_key < (jx(jr_alen(jgetf_inputProcessorArray(l_globals))) or_break jbody))))), jfm) { break; }
                    if jr_tv(jt(jb(jisa(jclass((jx(jr_aget(jgetf_inputProcessorArray(l_globals), l_key)) or_break jbody)), jcid_GDRGameInputProcessor))), jfm) {
                        GDGameInputProcessor__s_registerLetterInput_1(l_globals);
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        { break; }
                    }
                    }
                }
            }
            jr_lset(&l_events, jm_getOrDefault_2(GDGameInputProcessor__sget_LETTER_SCENES(), l_globals, GDGameInputProcessor__sget_NO_LETTERS()));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        if jr_tv(jt(jb(GDGameInputProcessor__uget_currentLetters(this) != l_events)), jfm) {
            if true {
                l_i: i64 = 0; jr_tpop(jfm);
                jfirst_2 := true;
                for {
                    if !jfirst_2 {
                        l_i = ji(l_i + 1); jr_tpop(jfm);
                    }
                    jfirst_2 = false;
                    if !jr_tv(jt(jb(l_i < (jx(jr_alen(GDGameInputProcessor__uget_heldLetters(this))) or_break jbody))), jfm) { break; }
                jr_aset(GDGameInputProcessor__uget_heldLetters(this), l_i, 0);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                }
            }
            GDGameInputProcessor__uset_currentLetters(this, l_events);
            jr_tpop(jfm);
        }
        GDGameInputProcessor__sset_activeLetters(l_events);
        jr_tpop(jfm);
        if jr_tv(jt(jb(l_events == GDGameInputProcessor__sget_NO_LETTERS())), jfm) {
            GDGameInputProcessor__sset_boundLetters(0);
            jr_tpop(jfm);
            { return 0; }
        }
        l_edge: i64 = jr_own(jm_poll_0(l_events)); defer jr_ldrop(&l_edge);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(l_edge != 0)), jfm) {
            l_letter: i64 = jr_iabs(jm_intValue_0(l_edge));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_key_2(jgetf_instructions(l_globals), l_letter, jb((jx(jm_intValue_0(l_edge)) or_break jbody) > 0));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jr_aset(GDGameInputProcessor__uget_heldLetters(this), ji(l_letter - 65), jb((jx(jm_intValue_0(l_edge)) or_break jbody) > 0));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        l_bindings: i64 = l_polled;
        if true {
            l_i: i64 = 0; jr_tpop(jfm);
            jfirst_3 := true;
            for {
                if !jfirst_3 {
                    l_i = ji(l_i + 1); jr_tpop(jfm);
                }
                jfirst_3 = false;
                if !jr_tv(jt(jb(l_i < (jx(jr_alen(GDGameInputProcessor__uget_heldLetters(this))) or_break jbody))), jfm) { break; }
            l_code: i64 = ji(97 + l_i);
            jr_tpop(jfm);
            if jr_tv(jt(jb(jt(jb(l_code >= (jx(jr_alen(jgetf_inputProcessorArray(l_globals))) or_break jbody))) || jt(jnot((jb(jisa(jclass((jx(jr_aget(jgetf_inputProcessorArray(l_globals), l_code)) or_break jbody)), jcid_GDRGameInputProcessor))))))), jfm) {
                { continue; }
            }
            l_bindings = (l_bindings | jishl(1, l_i));
            jr_tpop(jfm);
            l_released: i64 = jb(jt(jb(l_edge != 0)) && jt(jb(jm_intValue_0(l_edge) == ji(0 - (ji(65 + l_i))))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(jt(jnot((jx(jr_aget(GDGameInputProcessor__uget_heldLetters(this), l_i)) or_break jbody))) && jt(jnot(l_released)))), jfm) {
                { continue; }
            }
            l_key: i64 = jr_own(GameKeyEvent__s_createEvent_3(this, 0, l_code)); defer jr_ldrop(&l_key);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(l_released), jfm) {
                jm_processReleasedEvent_2((jx(jr_aget(jgetf_inputProcessorArray(l_globals), l_code)) or_break jbody), l_manager, l_key);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            } else {
                jm_processEvent_2((jx(jr_aget(jgetf_inputProcessorArray(l_globals), l_code)) or_break jbody), l_manager, l_key);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            }
        }
        GDGameInputProcessor__sset_boundLetters(l_bindings);
        jr_tpop(jfm);
    }
    return 0;
}
GDGameInputProcessor__s_createDigitKeys_0 :: proc() -> i64 {
    if GDGameInputProcessor__sinit != 1 { GDGameInputProcessor__clinit(); if jexc != 0 { return 0; } }
    jfm := jr_enter();
    jbody: {
        l_keys: i64 = jr_own(jr_newArrayR(10)); defer jr_ldrop(&l_keys);
        jr_tpop(jfm);
        jr_aset(l_keys, 0, GDGameInputProcessor__sget_RETURN());
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            l_digit: i64 = 1; jr_tpop(jfm);
            jfirst_4 := true;
            for {
                if !jfirst_4 {
                    l_digit = ji(l_digit + 1); jr_tpop(jfm);
                }
                jfirst_4 = false;
                if !jr_tv(jt(jb(l_digit < (jx(jr_alen(l_keys)) or_break jbody))), jfm) { break; }
            jr_aset(l_keys, l_digit, (jx(PhysicalKey__new_1(ji(Canvas__sget_KEY_NUM0() + l_digit))) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
        { return jr_ret(l_keys, jfm); }
    }
    return 0;
}
GDGameInputProcessor__m_createDigitEvents_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        l_events: i64 = jr_own(jr_newArrayR(jr_alen(GDGameInputProcessor__sget_DIGITS()))); defer jr_ldrop(&l_events);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            l_digit: i64 = 0; jr_tpop(jfm);
            jfirst_5 := true;
            for {
                if !jfirst_5 {
                    l_digit = ji(l_digit + 1); jr_tpop(jfm);
                }
                jfirst_5 = false;
                if !jr_tv(jt(jb(l_digit < (jx(jr_alen(l_events)) or_break jbody))), jfm) { break; }
            jr_aset(l_events, l_digit, (jx(GameKeyEvent__s_createEvent_3(this, 0, (jx(jgetf_code(jr_aget(GDGameInputProcessor__sget_DIGITS(), l_digit))) or_break jbody))) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
        { return jr_ret(l_events, jfm); }
    }
    return 0;
}
GDGameInputProcessor__s_enqueueDigit_2 :: proc(p_digit: i64, p_down: i64) -> i64 {
    if GDGameInputProcessor__sinit != 1 { GDGameInputProcessor__clinit(); if jexc != 0 { return 0; } }
    l_digit: i64 = p_digit;
    l_down: i64 = p_down;
    jfm := jr_enter();
    jbody: {
        { return jr_tv(jm_enqueue_1((jx(jr_aget(GDGameInputProcessor__sget_DIGITS(), l_digit)) or_break jbody), l_down), jfm); }
    }
    return 0;
}
GDGameInputProcessor__s_enqueueControl_1 :: proc(p_down: i64) -> i64 {
    if GDGameInputProcessor__sinit != 1 { GDGameInputProcessor__clinit(); if jexc != 0 { return 0; } }
    l_down: i64 = p_down;
    jfm := jr_enter();
        { return jr_tv(jm_enqueue_1(GDGameInputProcessor__sget_CONTROL(), l_down), jfm); }
    return 0;
}
GDGameInputProcessor__s_enqueueSpace_1 :: proc(p_down: i64) -> i64 {
    if GDGameInputProcessor__sinit != 1 { GDGameInputProcessor__clinit(); if jexc != 0 { return 0; } }
    l_down: i64 = p_down;
    jfm := jr_enter();
        { return jr_tv(jm_enqueue_1(GDGameInputProcessor__sget_SPACE(), l_down), jfm); }
    return 0;
}
GDGameInputProcessor__s_enqueueReturn_1 :: proc(p_down: i64) -> i64 {
    if GDGameInputProcessor__sinit != 1 { GDGameInputProcessor__clinit(); if jexc != 0 { return 0; } }
    l_down: i64 = p_down;
    jfm := jr_enter();
        { return jr_tv(jm_enqueue_1(GDGameInputProcessor__sget_RETURN(), l_down), jfm); }
    return 0;
}
GDGameInputProcessor__m_process_2 :: proc(this: i64, p_allbinaryLayerManager: i64, p_specialAnimation: i64) -> i64 {
    l_allbinaryLayerManager: i64 = p_allbinaryLayerManager;
    l_specialAnimation: i64 = p_specialAnimation;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(l_specialAnimation == (jx(SpecialAnimation__s_getInstance_0()) or_break jbody))), jfm) {
            { return 0; }
        }
        l_globals: i64 = jr_own(jm_getGlobals_0((l_specialAnimation))); defer jr_ldrop(&l_globals);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_processLetters_2(this, l_globals, l_allbinaryLayerManager);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_process_3(GDGameInputProcessor__sget_SPACE(), l_globals, l_allbinaryLayerManager, GDGameInputProcessor__uget_physicalSpace(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_process_3(GDGameInputProcessor__sget_CONTROL(), l_globals, l_allbinaryLayerManager, GDGameInputProcessor__uget_physicalControl(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            l_digit: i64 = 0; jr_tpop(jfm);
            jfirst_6 := true;
            for {
                if !jfirst_6 {
                    l_digit = ji(l_digit + 1); jr_tpop(jfm);
                }
                jfirst_6 = false;
                if !jr_tv(jt(jb(l_digit < (jx(jr_alen(GDGameInputProcessor__sget_DIGITS())) or_break jbody))), jfm) { break; }
            jm_process_3(jr_aget(GDGameInputProcessor__sget_DIGITS(), l_digit), l_globals, l_allbinaryLayerManager, (jx(jr_aget(GDGameInputProcessor__uget_digitEvents(this), l_digit)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
        l_gameKeyEvent: i64 = 0; defer jr_ldrop(&l_gameKeyEvent);
        l_size: i64 = jm_size_0(GDGameInputProcessor__uget_gameKeyEventList(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            l_index: i64 = 0; jr_tpop(jfm);
            jfirst_7 := true;
            for {
                if !jfirst_7 {
                    l_index = ji(l_index + 1); jr_tpop(jfm);
                }
                jfirst_7 = false;
                if !jr_tv(jt(jb(l_index < l_size)), jfm) { break; }
            jr_lset(&l_gameKeyEvent, jm_get_1(GDGameInputProcessor__uget_gameKeyEventList(this), l_index));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_key_2((jx(jgetf_instructions(l_globals)) or_break jbody), (jx(jm_getKey_0(l_gameKeyEvent)) or_break jbody), 1);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_processEvent_2((jx(jr_aget((jx(jgetf_inputProcessorArray(l_globals)) or_break jbody), jm_getKey_0(l_gameKeyEvent))) or_break jbody), l_allbinaryLayerManager, l_gameKeyEvent);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
        l_size2: i64 = jm_size_0(GDGameInputProcessor__uget_removalGameKeyEventList(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            l_index: i64 = 0; jr_tpop(jfm);
            jfirst_8 := true;
            for {
                if !jfirst_8 {
                    l_index = ji(l_index + 1); jr_tpop(jfm);
                }
                jfirst_8 = false;
                if !jr_tv(jt(jb(l_index < l_size2)), jfm) { break; }
            jr_lset(&l_gameKeyEvent, jm_get_1(GDGameInputProcessor__uget_removalGameKeyEventList(this), l_index));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_key_2((jx(jgetf_instructions(l_globals)) or_break jbody), (jx(jm_getKey_0(l_gameKeyEvent)) or_break jbody), 0);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_processReleasedEvent_2((jx(jr_aget((jx(jgetf_inputProcessorArray(l_globals)) or_break jbody), jm_getKey_0(l_gameKeyEvent))) or_break jbody), l_allbinaryLayerManager, l_gameKeyEvent);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
        l_keyAsInteger: i64 = 0; defer jr_ldrop(&l_keyAsInteger);
        l_size3: i64 = jm_size_0(GDGameInputProcessor__uget_keyEventList(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(l_size3 > 0)), jfm) {
            jr_lset(&l_keyAsInteger, jm_get_1(GDGameInputProcessor__uget_keyEventList(this), 0));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_process_2((jx(jr_aget(jgetf_anyKeyProcessorArray(l_globals), 0)) or_break jbody), l_allbinaryLayerManager, l_keyAsInteger);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        if true {
            l_index: i64 = 0; jr_tpop(jfm);
            jfirst_9 := true;
            for {
                if !jfirst_9 {
                    l_index = ji(l_index + 1); jr_tpop(jfm);
                }
                jfirst_9 = false;
                if !jr_tv(jt(jb(l_index < l_size3)), jfm) { break; }
            jr_lset(&l_keyAsInteger, jm_get_1(GDGameInputProcessor__uget_keyEventList(this), l_index));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_process_2((jx(jr_aget((jx(jgetf_unmappedInputProcessorArray(l_globals)) or_break jbody), jm_intValue_0(l_keyAsInteger))) or_break jbody), l_allbinaryLayerManager, l_keyAsInteger);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
        l_size4: i64 = jm_size_0(GDGameInputProcessor__uget_removalKeyEventList(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            l_index: i64 = 0; jr_tpop(jfm);
            jfirst_10 := true;
            for {
                if !jfirst_10 {
                    l_index = ji(l_index + 1); jr_tpop(jfm);
                }
                jfirst_10 = false;
                if !jr_tv(jt(jb(l_index < l_size4)), jfm) { break; }
            jr_lset(&l_keyAsInteger, jm_get_1(GDGameInputProcessor__uget_removalKeyEventList(this), l_index));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_processReleased_2((jx(jr_aget((jx(jgetf_unmappedInputProcessorArray(l_globals)) or_break jbody), jm_intValue_0(l_keyAsInteger))) or_break jbody), l_allbinaryLayerManager, l_keyAsInteger);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
        jm_processInput_1(this, l_allbinaryLayerManager);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDGameInputProcessor__m_processInput_1 :: proc(this: i64, p_allbinaryLayerManager: i64) -> i64 {
    l_allbinaryLayerManager: i64 = p_allbinaryLayerManager;
    jfm := jr_enter();
    jbody: {
        jtry_11: {
            jm_update_0(GDGameInputProcessor__uget_playerGameInput(this));
            jr_tpop(jfm);
            if jexc != 0 { break jtry_11; }
        }
        if jexc != 0 && (jr_catch(jcid_Exception)) {
            l_e: i64 = jr_excTake(); defer jr_ldrop(&l_e); jr_tpop(jfm);
            l_commonStrings: i64 = jr_own(CommonStrings__s_getInstance_0()); defer jr_ldrop(&l_commonStrings);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_putF_3(GDGameInputProcessor__uget_logUtil(this), jgetf_EXCEPTION(l_commonStrings), this, (jx(jgetf_PROCESS_INPUT(GDGameInputProcessor__uget_gameInputStrings(this))) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDGameInputProcessor__m_getPlayerGameInput_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_ret(GDGameInputProcessor__uget_playerGameInput(this), jfm); }
    return 0;
}
GDGameInputProcessor__m_getGameKeyEventList_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_ret(GDGameInputProcessor__uget_gameKeyEventList(this), jfm); }
    return 0;
}

// jclass PhysicalKey extends Object
// jfield PhysicalKey code edges bound held
// jref PhysicalKey edges
// jouter PhysicalKey GDGameInputProcessor
// jprivate PhysicalKey enqueue_1
// jprivate PhysicalKey process_3
PhysicalKey__sinit: i64 = 0;
PhysicalKey__clinit :: proc() -> i64 {
    if PhysicalKey__sinit != 0 { return jr_classInitAgain(PhysicalKey__sinit, "org.allbinary.game.canvas.GDGameInputProcessor$PhysicalKey"); }
    PhysicalKey__sinit = 1;
    Object__clinit();
    if jexc != 0 { PhysicalKey__sinit = 2; }
    return 0;
}
PhysicalKey__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    PhysicalKey__uset_edges(this, ConcurrentLinkedQueue__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
PhysicalKey__init_1 :: proc(this: i64, p_code: i64) -> i64 {
    l_code: i64 = p_code;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    PhysicalKey__initFields(this);
    if jexc != 0 { return 0; }
    jfm := jr_enter();
            PhysicalKey__uset_code(this, l_code);
            jr_tpop(jfm);
    return 0;
}
PhysicalKey__new_1 :: proc(p_code: i64) -> i64 {
    if PhysicalKey__sinit != 1 { PhysicalKey__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_PhysicalKey, jsize_PhysicalKey);
    PhysicalKey__init_1(this, p_code);
    if jexc != 0 { return 0; }
    return this;
}
PhysicalKey__m_enqueue_1 :: proc(this: i64, p_down: i64) -> i64 {
    l_down: i64 = p_down;
    jfm := jr_enter();
            if jr_tv(jt(jnot(PhysicalKey__uget_bound(this))), jfm) {
                { return 0; }
            }
            jm_offer_1(PhysicalKey__uget_edges(this), Boolean__s_valueOf_1(l_down));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            { return 1; }
    return 0;
}
PhysicalKey__m_process_3 :: proc(this: i64, p_globals: i64, p_manager: i64, p_key: i64) -> i64 {
    l_globals: i64 = p_globals;
    l_manager: i64 = p_manager;
    l_key: i64 = p_key;
    jfm := jr_enter();
    jbody: {
            l_hasHandler: i64 = jb(jisa(jclass(jr_aget(jgetf_inputProcessorArray(l_globals), PhysicalKey__uget_code(this))), jcid_GDRGameInputProcessor));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(jt(jnot(l_hasHandler)) && jt(jnot((jx(jm_pollsPhysicalKey_1((jx(jgetf_instructions(l_globals)) or_break jbody), PhysicalKey__uget_code(this))) or_break jbody))))), jfm) {
                if jr_tv(jt(PhysicalKey__uget_bound(this)), jfm) {
                    PhysicalKey__uset_bound(this, 0);
                    jr_tpop(jfm);
                    jm_clear_0(PhysicalKey__uget_edges(this));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                PhysicalKey__uset_held(this, 0);
                jr_tpop(jfm);
                { return 0; }
            }
            PhysicalKey__uset_bound(this, 1);
            jr_tpop(jfm);
            l_edge: i64 = jr_own(jm_poll_0(PhysicalKey__uget_edges(this))); defer jr_ldrop(&l_edge);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(l_edge != 0)), jfm) {
                PhysicalKey__uset_held(this, (jx(jm_booleanValue_0(l_edge)) or_break jbody));
                jr_tpop(jfm);
                jm_key_2((jx(jgetf_instructions(l_globals)) or_break jbody), PhysicalKey__uget_code(this), PhysicalKey__uget_held(this));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb(jt(jnot(PhysicalKey__uget_held(this))) && jt(l_hasHandler))), jfm) {
                    jm_processReleasedEvent_2((jx(jr_aget(jgetf_inputProcessorArray(l_globals), PhysicalKey__uget_code(this))) or_break jbody), l_manager, l_key);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
            }
            if jr_tv(jt(jb(jt(PhysicalKey__uget_held(this)) && jt(l_hasHandler))), jfm) {
                jm_processEvent_2((jx(jr_aget(jgetf_inputProcessorArray(l_globals), PhysicalKey__uget_code(this))) or_break jbody), l_manager, l_key);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
    }
    return 0;
}

