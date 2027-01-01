// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.canvas
// jimport java.util.ArrayList
// jimport javax.microedition.lcdui.Font
// jimport javax.microedition.lcdui.Graphics
// jimport org.allbinary.game.layer.GDGameLayer

// jclass GDDialogueBox extends Object
// jfield GDDialogueBox lines ids labels starts ends initialSpeed openOnAdd anywhere initialPause escape initialPortrait closeAtEnd controls widthMode spacing style bounds current focused speed revealed priorScale open pause portrait pendingClose layoutDirty picked inputFrame openedFrame pickedFrame advancedFrame typedFrame finishedFrame
// jref GDDialogueBox lines ids labels starts ends widthMode style bounds picked
// jprivate GDDialogueBox loadLine_0
// jprivate GDDialogueBox choiceBounds_2
// jprivate GDDialogueBox layoutBodyText_3
GDDialogueBox__sinit: i64 = 0;
GDDialogueBox__sv_EMPTY: i64 = 0;
GDDialogueBox__sget_EMPTY :: proc() -> i64 { if GDDialogueBox__sinit != 1 { GDDialogueBox__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDDialogueBox__sv_EMPTY); }
GDDialogueBox__sset_EMPTY :: proc(v: i64) -> i64 { if GDDialogueBox__sinit != 1 { GDDialogueBox__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDDialogueBox__sv_EMPTY, v); return v; }
GDDialogueBox__sv_WIDTH: i64 = 0;
GDDialogueBox__sget_WIDTH :: proc() -> i64 { return 0; }
GDDialogueBox__sset_WIDTH :: proc(v: i64) -> i64 { if GDDialogueBox__sinit != 1 { GDDialogueBox__clinit(); if jexc != 0 { return 0; } } GDDialogueBox__sv_WIDTH = v; return v; }
GDDialogueBox__sv_HEIGHT: i64 = 0;
GDDialogueBox__sget_HEIGHT :: proc() -> i64 { return 1; }
GDDialogueBox__sset_HEIGHT :: proc(v: i64) -> i64 { if GDDialogueBox__sinit != 1 { GDDialogueBox__clinit(); if jexc != 0 { return 0; } } GDDialogueBox__sv_HEIGHT = v; return v; }
GDDialogueBox__sv_BODY_LEFT: i64 = 0;
GDDialogueBox__sget_BODY_LEFT :: proc() -> i64 { return 2; }
GDDialogueBox__sset_BODY_LEFT :: proc(v: i64) -> i64 { if GDDialogueBox__sinit != 1 { GDDialogueBox__clinit(); if jexc != 0 { return 0; } } GDDialogueBox__sv_BODY_LEFT = v; return v; }
GDDialogueBox__sv_BODY_TOP: i64 = 0;
GDDialogueBox__sget_BODY_TOP :: proc() -> i64 { return 3; }
GDDialogueBox__sset_BODY_TOP :: proc(v: i64) -> i64 { if GDDialogueBox__sinit != 1 { GDDialogueBox__clinit(); if jexc != 0 { return 0; } } GDDialogueBox__sv_BODY_TOP = v; return v; }
GDDialogueBox__sv_BODY_WIDTH: i64 = 0;
GDDialogueBox__sget_BODY_WIDTH :: proc() -> i64 { return 4; }
GDDialogueBox__sset_BODY_WIDTH :: proc(v: i64) -> i64 { if GDDialogueBox__sinit != 1 { GDDialogueBox__clinit(); if jexc != 0 { return 0; } } GDDialogueBox__sv_BODY_WIDTH = v; return v; }
GDDialogueBox__sv_FULL_LEFT: i64 = 0;
GDDialogueBox__sget_FULL_LEFT :: proc() -> i64 { return 5; }
GDDialogueBox__sset_FULL_LEFT :: proc(v: i64) -> i64 { if GDDialogueBox__sinit != 1 { GDDialogueBox__clinit(); if jexc != 0 { return 0; } } GDDialogueBox__sv_FULL_LEFT = v; return v; }
GDDialogueBox__sv_BUTTON_WIDTH: i64 = 0;
GDDialogueBox__sget_BUTTON_WIDTH :: proc() -> i64 { return 6; }
GDDialogueBox__sset_BUTTON_WIDTH :: proc(v: i64) -> i64 { if GDDialogueBox__sinit != 1 { GDDialogueBox__clinit(); if jexc != 0 { return 0; } } GDDialogueBox__sv_BUTTON_WIDTH = v; return v; }
GDDialogueBox__sv_BUTTON_HEIGHT: i64 = 0;
GDDialogueBox__sget_BUTTON_HEIGHT :: proc() -> i64 { return 7; }
GDDialogueBox__sset_BUTTON_HEIGHT :: proc(v: i64) -> i64 { if GDDialogueBox__sinit != 1 { GDDialogueBox__clinit(); if jexc != 0 { return 0; } } GDDialogueBox__sv_BUTTON_HEIGHT = v; return v; }
GDDialogueBox__sv_SIDE_MARGIN: i64 = 0;
GDDialogueBox__sget_SIDE_MARGIN :: proc() -> i64 { return 8; }
GDDialogueBox__sset_SIDE_MARGIN :: proc(v: i64) -> i64 { if GDDialogueBox__sinit != 1 { GDDialogueBox__clinit(); if jexc != 0 { return 0; } } GDDialogueBox__sv_SIDE_MARGIN = v; return v; }
GDDialogueBox__sv_MINIMUM_WIDTH: i64 = 0;
GDDialogueBox__sget_MINIMUM_WIDTH :: proc() -> i64 { return 9; }
GDDialogueBox__sset_MINIMUM_WIDTH :: proc(v: i64) -> i64 { if GDDialogueBox__sinit != 1 { GDDialogueBox__clinit(); if jexc != 0 { return 0; } } GDDialogueBox__sv_MINIMUM_WIDTH = v; return v; }
GDDialogueBox__sv_GAP: i64 = 0;
GDDialogueBox__sget_GAP :: proc() -> i64 { return 10; }
GDDialogueBox__sset_GAP :: proc(v: i64) -> i64 { if GDDialogueBox__sinit != 1 { GDDialogueBox__clinit(); if jexc != 0 { return 0; } } GDDialogueBox__sv_GAP = v; return v; }
GDDialogueBox__sbody :: proc() -> i64 {
    jfm := jr_enter();
    jr_sset(&GDDialogueBox__sv_EMPTY, GDDialogueBox__new_11(jd(0.0), 0, 0, 0, 0, 0, 0, 0, jr_str(""), 0, jr_newArray(0)));
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDDialogueBox__sv_WIDTH = 0;
    jr_tpop(jfm);
    GDDialogueBox__sv_HEIGHT = 1;
    jr_tpop(jfm);
    GDDialogueBox__sv_BODY_LEFT = 2;
    jr_tpop(jfm);
    GDDialogueBox__sv_BODY_TOP = 3;
    jr_tpop(jfm);
    GDDialogueBox__sv_BODY_WIDTH = 4;
    jr_tpop(jfm);
    GDDialogueBox__sv_FULL_LEFT = 5;
    jr_tpop(jfm);
    GDDialogueBox__sv_BUTTON_WIDTH = 6;
    jr_tpop(jfm);
    GDDialogueBox__sv_BUTTON_HEIGHT = 7;
    jr_tpop(jfm);
    GDDialogueBox__sv_SIDE_MARGIN = 8;
    jr_tpop(jfm);
    GDDialogueBox__sv_MINIMUM_WIDTH = 9;
    jr_tpop(jfm);
    GDDialogueBox__sv_GAP = 10;
    jr_tpop(jfm);
    return 0;
}
GDDialogueBox__clinit :: proc() -> i64 {
    if GDDialogueBox__sinit != 0 { return jr_classInitAgain(GDDialogueBox__sinit, "org.allbinary.game.canvas.GDDialogueBox"); }
    GDDialogueBox__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDDialogueBox__sinit = 2; return 0; }
    GDDialogueBox__sbody();
    if jexc != 0 { GDDialogueBox__sinit = 2; jr_classInitFailed(); }
    return 0;
}
GDDialogueBox__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDDialogueBox__uset_lines(this, ArrayList__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDDialogueBox__uset_ids(this, ArrayList__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDDialogueBox__uset_labels(this, ArrayList__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDDialogueBox__uset_starts(this, ArrayList__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDDialogueBox__uset_ends(this, ArrayList__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDDialogueBox__uset_bounds(this, jr_newArray(0));
    jr_tpop(jfm);
    GDDialogueBox__uset_priorScale(this, jd(1.0));
    jr_tpop(jfm);
    GDDialogueBox__uset_picked(this, jr_str(""));
    jr_tpop(jfm);
    GDDialogueBox__uset_inputFrame(this, (-1));
    jr_tpop(jfm);
    GDDialogueBox__uset_openedFrame(this, (-1));
    jr_tpop(jfm);
    GDDialogueBox__uset_pickedFrame(this, (-1));
    jr_tpop(jfm);
    GDDialogueBox__uset_advancedFrame(this, (-1));
    jr_tpop(jfm);
    GDDialogueBox__uset_typedFrame(this, (-1));
    jr_tpop(jfm);
    GDDialogueBox__uset_finishedFrame(this, (-1));
    jr_tpop(jfm);
    return 0;
}
GDDialogueBox__init_11 :: proc(this: i64, p_speed: i64, p_openOnAdd: i64, p_anywhere: i64, p_pause: i64, p_escape: i64, p_portrait: i64, p_closeAtEnd: i64, p_controls: i64, p_widthMode: i64, p_spacing: i64, p_style: i64) -> i64 {
    l_speed: i64 = p_speed;
    l_openOnAdd: i64 = p_openOnAdd;
    l_anywhere: i64 = p_anywhere;
    l_pause: i64 = p_pause;
    l_escape: i64 = p_escape;
    l_portrait: i64 = p_portrait;
    l_closeAtEnd: i64 = p_closeAtEnd;
    l_controls: i64 = p_controls;
    l_widthMode: i64 = p_widthMode;
    l_spacing: i64 = p_spacing;
    l_style: i64 = p_style;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDDialogueBox__initFields(this);
    if jexc != 0 { return 0; }
    jfm := jr_enter();
        GDDialogueBox__uset_initialSpeed(this, l_speed);
        jr_tpop(jfm);
        GDDialogueBox__uset_openOnAdd(this, l_openOnAdd);
        jr_tpop(jfm);
        GDDialogueBox__uset_anywhere(this, l_anywhere);
        jr_tpop(jfm);
        GDDialogueBox__uset_initialPause(this, l_pause);
        jr_tpop(jfm);
        GDDialogueBox__uset_escape(this, l_escape);
        jr_tpop(jfm);
        GDDialogueBox__uset_initialPortrait(this, l_portrait);
        jr_tpop(jfm);
        GDDialogueBox__uset_closeAtEnd(this, l_closeAtEnd);
        jr_tpop(jfm);
        GDDialogueBox__uset_controls(this, l_controls);
        jr_tpop(jfm);
        GDDialogueBox__uset_widthMode(this, l_widthMode);
        jr_tpop(jfm);
        GDDialogueBox__uset_spacing(this, l_spacing);
        jr_tpop(jfm);
        GDDialogueBox__uset_style(this, l_style);
        jr_tpop(jfm);
        jm_reset_0(this);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDDialogueBox__new_11 :: proc(p_speed: i64, p_openOnAdd: i64, p_anywhere: i64, p_pause: i64, p_escape: i64, p_portrait: i64, p_closeAtEnd: i64, p_controls: i64, p_widthMode: i64, p_spacing: i64, p_style: i64) -> i64 {
    if GDDialogueBox__sinit != 1 { GDDialogueBox__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDDialogueBox, jsize_GDDialogueBox);
    GDDialogueBox__init_11(this, p_speed, p_openOnAdd, p_anywhere, p_pause, p_escape, p_portrait, p_closeAtEnd, p_controls, p_widthMode, p_spacing, p_style);
    if jexc != 0 { return 0; }
    return this;
}
GDDialogueBox__m_reset_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        jm_clear_0(this);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDDialogueBox__uset_open(this, 0);
        jr_tpop(jfm);
        GDDialogueBox__uset_pause(this, GDDialogueBox__uget_initialPause(this));
        jr_tpop(jfm);
        GDDialogueBox__uset_portrait(this, GDDialogueBox__uget_initialPortrait(this));
        jr_tpop(jfm);
        GDDialogueBox__uset_speed(this, GDDialogueBox__uget_initialSpeed(this));
        jr_tpop(jfm);
        GDDialogueBox__uset_inputFrame(this, (-1));
        jr_tpop(jfm);
        GDDialogueBox__uset_openedFrame(this, (-1));
        jr_tpop(jfm);
        GDDialogueBox__uset_pickedFrame(this, (-1));
        jr_tpop(jfm);
        GDDialogueBox__uset_finishedFrame(this, (-1));
        jr_tpop(jfm);
        GDDialogueBox__uset_advancedFrame(this, (-1));
        jr_tpop(jfm);
        GDDialogueBox__uset_typedFrame(this, (-1));
        jr_tpop(jfm);
        GDDialogueBox__uset_picked(this, jr_str(""));
        jr_tpop(jfm);
    return 0;
}
GDDialogueBox__m_clear_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        jm_clear_0(GDDialogueBox__uget_lines(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDDialogueBox__uget_ids(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDDialogueBox__uget_labels(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDDialogueBox__uset_current(this, 0);
        jr_tpop(jfm);
        GDDialogueBox__uset_focused(this, 0);
        jr_tpop(jfm);
        GDDialogueBox__uset_revealed(this, jd(0.0));
        jr_tpop(jfm);
        GDDialogueBox__uset_layoutDirty(this, 1);
        jr_tpop(jfm);
        GDDialogueBox__uset_bounds(this, jr_newArray(0));
        jr_tpop(jfm);
    return 0;
}
GDDialogueBox__m_setPause_2 :: proc(this: i64, p_state: i64, p_pause: i64) -> i64 {
    l_state: i64 = jr_own(p_state); defer jr_ldrop(&l_state);
    l_pause: i64 = p_pause;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jt(GDDialogueBox__uget_open(this)) && jt(jb(GDDialogueBox__uget_pause(this) != l_pause)))), jfm) {
            if jr_tv(jt(l_pause), jfm) {
                GDDialogueBox__uset_priorScale(this, (jx(jgetf_timeScale(l_state)) or_break jbody));
                jr_tpop(jfm);
                jsetf_timeScale(l_state, jd(0.0));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            } else {
                jsetf_timeScale(l_state, GDDialogueBox__uget_priorScale(this));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
        }
        GDDialogueBox__uset_pause(this, l_pause);
        jr_tpop(jfm);
    }
    return 0;
}
GDDialogueBox__m_setPortrait_1 :: proc(this: i64, p_portrait: i64) -> i64 {
    l_portrait: i64 = p_portrait;
    jfm := jr_enter();
        GDDialogueBox__uset_portrait(this, l_portrait);
        jr_tpop(jfm);
        GDDialogueBox__uset_layoutDirty(this, 1);
        jr_tpop(jfm);
    return 0;
}
GDDialogueBox__m_setSpeed_1 :: proc(this: i64, p_speed: i64) -> i64 {
    l_speed: i64 = p_speed;
    jfm := jr_enter();
        GDDialogueBox__uset_speed(this, l_speed);
        jr_tpop(jfm);
        if jr_tv(jt(jb(jf(l_speed) <= jf(jd(0.0)))), jfm) {
            jm_skip_0(this);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    return 0;
}
GDDialogueBox__m_open_1 :: proc(this: i64, p_state: i64) -> i64 {
    l_state: i64 = jr_own(p_state); defer jr_ldrop(&l_state);
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jt(jnot(GDDialogueBox__uget_open(this))) && jt(GDDialogueBox__uget_pause(this)))), jfm) {
            GDDialogueBox__uset_priorScale(this, (jx(jgetf_timeScale(l_state)) or_break jbody));
            jr_tpop(jfm);
            jsetf_timeScale(l_state, jd(0.0));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        GDDialogueBox__uset_open(this, 1);
        jr_tpop(jfm);
        GDDialogueBox__uset_openedFrame(this, (jx(jm_frameIndex_0(l_state)) or_break jbody));
        jr_tpop(jfm);
        GDDialogueBox__uset_inputFrame(this, GDDialogueBox__uget_openedFrame(this));
        jr_tpop(jfm);
        GDDialogueBox__uset_pendingClose(this, 0);
        jr_tpop(jfm);
        GDDialogueBox__uset_current(this, 0);
        jr_tpop(jfm);
        jm_loadLine_0(this);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDDialogueBox__m_close_1 :: proc(this: i64, p_state: i64) -> i64 {
    l_state: i64 = jr_own(p_state); defer jr_ldrop(&l_state);
    jfm := jr_enter();
        if jr_tv(jt(jb(jt(GDDialogueBox__uget_open(this)) && jt(GDDialogueBox__uget_pause(this)))), jfm) {
            jsetf_timeScale(l_state, GDDialogueBox__uget_priorScale(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        GDDialogueBox__uset_open(this, 0);
        jr_tpop(jfm);
        GDDialogueBox__uset_pendingClose(this, 0);
        jr_tpop(jfm);
    return 0;
}
GDDialogueBox__m_addLine_5 :: proc(this: i64, p_state: i64, p_speaker: i64, p_body: i64, p_portrait: i64, p_replace: i64) -> i64 {
    l_state: i64 = p_state;
    l_speaker: i64 = p_speaker;
    l_body: i64 = p_body;
    l_portrait: i64 = p_portrait;
    l_replace: i64 = p_replace;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(l_replace), jfm) {
            jm_clear_0(this);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        jm_add_1(GDDialogueBox__uget_lines(this), (jx(Line__new_3(l_speaker, l_body, l_portrait)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDDialogueBox__uset_pendingClose(this, 0);
        jr_tpop(jfm);
        if jr_tv(jt(jb(jt(jnot(GDDialogueBox__uget_open(this))) && jt((jb(jt(GDDialogueBox__uget_openOnAdd(this)) || jt(l_replace)))))), jfm) {
            jm_open_1(this, l_state);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        } else if jr_tv(jt(jb((jx(jm_size_0(GDDialogueBox__uget_lines(this))) or_break jbody) == 1)), jfm) {
            jm_loadLine_0(this);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDDialogueBox__m_addChoice_2 :: proc(this: i64, p_id: i64, p_label: i64) -> i64 {
    l_id: i64 = p_id;
    l_label: i64 = p_label;
    jfm := jr_enter();
        jm_add_1(GDDialogueBox__uget_ids(this), l_id);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_add_1(GDDialogueBox__uget_labels(this), l_label);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDDialogueBox__uset_layoutDirty(this, 1);
        jr_tpop(jfm);
    return 0;
}
GDDialogueBox__m_loadLine_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        GDDialogueBox__uset_focused(this, 0);
        jr_tpop(jfm);
        GDDialogueBox__uset_revealed(this, jd(0.0));
        jr_tpop(jfm);
        GDDialogueBox__uset_layoutDirty(this, 1);
        jr_tpop(jfm);
        if jr_tv(jt(jb(jf(GDDialogueBox__uget_speed(this)) <= jf(jd(0.0)))), jfm) {
            jm_skip_0(this);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    return 0;
}
GDDialogueBox__m_skip_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(GDDialogueBox__uget_current(this) < (jx(jm_size_0(GDDialogueBox__uget_lines(this))) or_break jbody))), jfm) {
            GDDialogueBox__uset_revealed(this, (jx(jl2d(jm_length_0((jx(jgetf_body(jm_get_1(GDDialogueBox__uget_lines(this), GDDialogueBox__uget_current(this)))) or_break jbody)))) or_break jbody));
            jr_tpop(jfm);
        }
    }
    return 0;
}
GDDialogueBox__m_typing_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        { return jr_tv(jb(jt(jb(jt(GDDialogueBox__uget_open(this)) && jt(jb(GDDialogueBox__uget_current(this) < (jx(jm_size_0(GDDialogueBox__uget_lines(this))) or_break jbody))))) && jt(jb(jf(GDDialogueBox__uget_revealed(this)) < jf(jl2d(jm_length_0((jx(jgetf_body(jm_get_1(GDDialogueBox__uget_lines(this), GDDialogueBox__uget_current(this)))) or_break jbody))))))), jfm); }
    }
    return 0;
}
GDDialogueBox__m_waiting_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        { return jr_tv(jb(jt(jb(jt(jb(jt(GDDialogueBox__uget_open(this)) && jt(jnot((jx(jm_typing_0(this)) or_break jbody))))) && jt(jb(ji(GDDialogueBox__uget_current(this) + 1) == (jx(jm_size_0(GDDialogueBox__uget_lines(this))) or_break jbody))))) && jt(jnot(jm_isEmpty_0(GDDialogueBox__uget_ids(this))))), jfm); }
    }
    return 0;
}
GDDialogueBox__m_isOpen_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(GDDialogueBox__uget_open(this), jfm); }
    return 0;
}
GDDialogueBox__m_finished_1 :: proc(this: i64, p_frame: i64) -> i64 {
    l_frame: i64 = p_frame;
    jfm := jr_enter();
        { return jr_tv(jb(GDDialogueBox__uget_finishedFrame(this) == l_frame), jfm); }
    return 0;
}
GDDialogueBox__m_advanced_1 :: proc(this: i64, p_frame: i64) -> i64 {
    l_frame: i64 = p_frame;
    jfm := jr_enter();
        { return jr_tv(jb(GDDialogueBox__uget_advancedFrame(this) == l_frame), jfm); }
    return 0;
}
GDDialogueBox__m_typed_1 :: proc(this: i64, p_frame: i64) -> i64 {
    l_frame: i64 = p_frame;
    jfm := jr_enter();
        { return jr_tv(jb(GDDialogueBox__uget_typedFrame(this) == l_frame), jfm); }
    return 0;
}
GDDialogueBox__m_chose_1 :: proc(this: i64, p_frame: i64) -> i64 {
    l_frame: i64 = p_frame;
    jfm := jr_enter();
        { return jr_tv(jb(GDDialogueBox__uget_pickedFrame(this) == l_frame), jfm); }
    return 0;
}
GDDialogueBox__m_picked_1 :: proc(this: i64, p_frame: i64) -> i64 {
    l_frame: i64 = p_frame;
    jfm := jr_enter();
        { return jr_ret((GDDialogueBox__uget_picked(this) if jt(jm_chose_1(this, l_frame)) else jr_str("")), jfm); }
    return 0;
}
GDDialogueBox__m_focusedChoice_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        { return jr_ret((jm_get_1(GDDialogueBox__uget_ids(this), GDDialogueBox__uget_focused(this)) if jt((jx(jm_waiting_0(this)) or_break jbody)) else jr_str("")), jfm); }
    }
    return 0;
}
GDDialogueBox__m_speaker_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        { return jr_ret((jr_str("") if jt((jx(jm_isEmpty_0(GDDialogueBox__uget_lines(this))) or_break jbody)) else jgetf_speaker(jm_get_1(GDDialogueBox__uget_lines(this), GDDialogueBox__uget_current(this)))), jfm); }
    }
    return 0;
}
GDDialogueBox__m_portrait_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        { return jr_ret((jr_str("") if jt((jx(jm_isEmpty_0(GDDialogueBox__uget_lines(this))) or_break jbody)) else jgetf_portrait(jm_get_1(GDDialogueBox__uget_lines(this), GDDialogueBox__uget_current(this)))), jfm); }
    }
    return 0;
}
GDDialogueBox__m_lineIndex_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(GDDialogueBox__uget_current(this), jfm); }
    return 0;
}
GDDialogueBox__m_lineCount_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(jm_size_0(GDDialogueBox__uget_lines(this)), jfm); }
    return 0;
}
GDDialogueBox__m_advance_1 :: proc(this: i64, p_state: i64) -> i64 {
    l_state: i64 = p_state;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jt(jnot(GDDialogueBox__uget_open(this))) || jt((jx(jm_isEmpty_0(GDDialogueBox__uget_lines(this))) or_break jbody)))), jfm) {
            { return 0; }
        }
        if jr_tv(jt((jx(jm_typing_0(this)) or_break jbody)), jfm) {
            jm_skip_0(this);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        } else if jr_tv(jt((jx(jm_waiting_0(this)) or_break jbody)), jfm) {
            GDDialogueBox__uset_picked(this, (jx(jm_get_1(GDDialogueBox__uget_ids(this), GDDialogueBox__uget_focused(this))) or_break jbody));
            jr_tpop(jfm);
            GDDialogueBox__uset_pickedFrame(this, (jx(jm_frameIndex_0(l_state)) or_break jbody));
            jr_tpop(jfm);
            jm_clear_0(this);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            GDDialogueBox__uset_pendingClose(this, GDDialogueBox__uget_closeAtEnd(this));
            jr_tpop(jfm);
        } else if jr_tv(jt(jb(ji(GDDialogueBox__uget_current(this) + 1) < (jx(jm_size_0(GDDialogueBox__uget_lines(this))) or_break jbody))), jfm) {
            GDDialogueBox__uset_current(this, ji(GDDialogueBox__uget_current(this) + 1));
            jr_tpop(jfm);
            GDDialogueBox__uset_advancedFrame(this, (jx(jm_frameIndex_0(l_state)) or_break jbody));
            jr_tpop(jfm);
            jm_loadLine_0(this);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        } else {
            GDDialogueBox__uset_finishedFrame(this, (jx(jm_frameIndex_0(l_state)) or_break jbody));
            jr_tpop(jfm);
            jm_clear_0(this);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(GDDialogueBox__uget_closeAtEnd(this)), jfm) {
                jm_close_1(this, l_state);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
        }
    }
    return 0;
}
GDDialogueBox__m_input_2 :: proc(this: i64, p_state: i64, p_layer: i64) -> i64 {
    l_state: i64 = p_state;
    l_layer: i64 = p_layer;
    jfm := jr_enter();
    jbody: {
        l_frame: i64 = jm_frameIndex_0(l_state);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt(jnot(GDDialogueBox__uget_open(this))) || jt(jb(GDDialogueBox__uget_inputFrame(this) == l_frame)))), jfm) {
            { return 0; }
        }
        GDDialogueBox__uset_inputFrame(this, l_frame);
        jr_tpop(jfm);
        if jr_tv(jt(GDDialogueBox__uget_pendingClose(this)), jfm) {
            jm_close_1(this, l_state);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            { return 0; }
        }
        if jr_tv(jt((jx(jm_typing_0(this)) or_break jbody)), jfm) {
            l_before: i64 = jr_d2i(GDDialogueBox__uget_revealed(this));
            jr_tpop(jfm);
            GDDialogueBox__uset_revealed(this, jr_dmin(jl2d(jm_length_0((jx(jgetf_body(jm_get_1(GDDialogueBox__uget_lines(this), GDDialogueBox__uget_current(this)))) or_break jbody))), jd(jf(GDDialogueBox__uget_revealed(this)) + jf(jd(jf(GDDialogueBox__uget_speed(this)) * jf((jx(jgetf_dialogueDelta(l_state)) or_break jbody)))))));
            jr_tpop(jfm);
            if jr_tv(jt(jb(jr_d2i(GDDialogueBox__uget_revealed(this)) > l_before)), jfm) {
                GDDialogueBox__uset_typedFrame(this, l_frame);
                jr_tpop(jfm);
            }
        }
        if jr_tv(jt(jb(jt(jb(jt(jb(jt(jnot(GDDialogueBox__uget_controls(this))) || jt(jnot((jx(jm_isVisible_0(l_layer)) or_break jbody))))) || jt(jnot((jx(jm_layerVisible_1(l_state, (jx(jgetf_gdLayerName(jgetf_gdObject(l_layer))) or_break jbody))) or_break jbody))))) || jt(jb(jlsub(l_frame, GDDialogueBox__uget_openedFrame(this)) < 2)))), jfm) {
            { return 0; }
        }
        if jr_tv(jt(jb(jt(GDDialogueBox__uget_escape(this)) && jt((jx(jm_justPressed_1(l_state, jr_str("Escape"))) or_break jbody)))), jfm) {
            jm_close_1(this, l_state);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            { return 0; }
        }
        if jr_tv(jt((jx(jm_waiting_0(this)) or_break jbody)), jfm) {
            if jr_tv(jt(jb((jx(jr_alen(GDDialogueBox__uget_bounds(this))) or_break jbody) != ji(2 + ji(4 * (jx(jm_size_0(GDDialogueBox__uget_ids(this))) or_break jbody))))), jfm) {
                jm_choiceBounds_2(this, (jx(jm_getYP_0(l_layer)) or_break jbody), jr_newArray(0));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            l_hit: i64 = jm_titleHit_2(l_state, l_layer, GDDialogueBox__uget_bounds(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(l_hit >= 0)), jfm) {
                GDDialogueBox__uset_focused(this, l_hit);
                jr_tpop(jfm);
                jm_advance_1(this, l_state);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return 0; }
            }
            if jr_tv(jt(jb(jt((jx(jm_justPressed_1(l_state, jr_str("Up"))) or_break jbody)) || jt((jx(jm_justPressed_1(l_state, jr_str("w"))) or_break jbody)))), jfm) {
                GDDialogueBox__uset_focused(this, (jx(jirem((ji(ji(GDDialogueBox__uget_focused(this) + (jx(jm_size_0(GDDialogueBox__uget_ids(this))) or_break jbody)) - 1)), jm_size_0(GDDialogueBox__uget_ids(this)))) or_break jbody));
                jr_tpop(jfm);
            } else if jr_tv(jt(jb(jt((jx(jm_justPressed_1(l_state, jr_str("Down"))) or_break jbody)) || jt((jx(jm_justPressed_1(l_state, jr_str("s"))) or_break jbody)))), jfm) {
                GDDialogueBox__uset_focused(this, (jx(jirem((ji(GDDialogueBox__uget_focused(this) + 1)), jm_size_0(GDDialogueBox__uget_ids(this)))) or_break jbody));
                jr_tpop(jfm);
            }
        } else if jr_tv(jt(((jx(jm_hasDialogueClick_0(l_state)) or_break jbody) if jt(GDDialogueBox__uget_anywhere(this)) else (jx(jm_clicked_1(l_state, l_layer)) or_break jbody))), jfm) {
            jm_advance_1(this, l_state);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            { return 0; }
        }
        if jr_tv(jt(jb(jt((jx(jm_justPressed_1(l_state, jr_str("Space"))) or_break jbody)) || jt((jx(jm_justPressed_1(l_state, jr_str("Return"))) or_break jbody)))), jfm) {
            jm_advance_1(this, l_state);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDDialogueBox__m_choiceBounds_2 :: proc(this: i64, p_originY: i64, p_measured: i64) -> i64 {
    l_originY: i64 = p_originY;
    l_measured: i64 = p_measured;
    jfm := jr_enter();
    jbody: {
        l_width: i64 = jr_aget(GDDialogueBox__uget_style(this), GDDialogueBox__sget_WIDTH());
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_height: i64 = jr_aget(GDDialogueBox__uget_style(this), GDDialogueBox__sget_HEIGHT());
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_margin: i64 = jr_aget(GDDialogueBox__uget_style(this), GDDialogueBox__sget_SIDE_MARGIN());
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_h: i64 = jr_aget(GDDialogueBox__uget_style(this), GDDialogueBox__sget_BUTTON_HEIGHT());
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_stack: i64 = ji(ji(jm_size_0(GDDialogueBox__uget_ids(this)) * (ji(l_h + GDDialogueBox__uget_spacing(this)))) - GDDialogueBox__uget_spacing(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_gap: i64 = jr_aget(GDDialogueBox__uget_style(this), GDDialogueBox__sget_GAP());
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_top: i64 = (ji(ji(0 - l_stack) - l_gap) if jt(jb(l_originY >= ji(ji(l_stack + l_gap) + 8))) else ji(l_height + l_gap));
        jr_tpop(jfm);
        l_shape: i64 = jr_own(jr_newArray(ji(2 + ji(4 * jm_size_0(GDDialogueBox__uget_ids(this)))))); defer jr_ldrop(&l_shape);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jr_aset(l_shape, 0, l_width);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jr_aset(l_shape, 1, l_height);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_widest: i64 = 0;
        if true {
            jiterable_1 := jr_own(l_measured); defer jr_ldrop(&jiterable_1); jr_tpop(jfm);
            jindex_1: i64 = 0;
            for jindex_1 < jr_alen(jiterable_1) {
                l_label: i64 = jr_aget(jiterable_1, jindex_1); jr_tpop(jfm);
                jindex_1 += 1;
            l_widest = jr_lmax(l_widest, l_label);
            jr_tpop(jfm);
            }
        }
        if jexc != 0 { return 0; }
        if true {
            l_i: i64 = 0; jr_tpop(jfm);
            jfirst_2 := true;
            for {
                if !jfirst_2 {
                    l_i = ji(l_i + 1); jr_tpop(jfm);
                }
                jfirst_2 = false;
                if !jr_tv(jt(jb(l_i < (jx(jm_size_0(GDDialogueBox__uget_ids(this))) or_break jbody))), jfm) { break; }
            l_w: i64 = jr_aget(GDDialogueBox__uget_style(this), GDDialogueBox__sget_BUTTON_WIDTH());
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(jt(jb(l_i < (jx(jr_alen(l_measured)) or_break jbody))) && jt((jx(jm_startsWith_1(GDDialogueBox__uget_widthMode(this), jr_str("Fit to"))) or_break jbody)))), jfm) {
                l_text: i64 = (jr_aget(l_measured, l_i) if jt(jm_equals_1(GDDialogueBox__uget_widthMode(this), jr_str("Fit to each label"))) else l_widest);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_w = jr_lmin(ji(l_width - ji(2 * l_margin)), jr_lmax(jr_aget(GDDialogueBox__uget_style(this), GDDialogueBox__sget_MINIMUM_WIDTH()), ji(l_text + l_h)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            l_start: i64 = ji(2 + ji(l_i * 4));
            jr_tpop(jfm);
            jr_aset(l_shape, l_start, ji(ji(l_width - l_margin) - l_w));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jr_aset(l_shape, ji(l_start + 1), ji(l_top + ji(l_i * (ji(l_h + GDDialogueBox__uget_spacing(this))))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jr_aset(l_shape, ji(l_start + 2), l_w);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jr_aset(l_shape, ji(l_start + 3), l_h);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
        GDDialogueBox__uset_bounds(this, l_shape);
        jr_tpop(jfm);
    }
    return 0;
}
GDDialogueBox__m_layoutBodyText_3 :: proc(this: i64, p_text: i64, p_font: i64, p_width: i64) -> i64 {
    l_text: i64 = p_text;
    l_font: i64 = p_font;
    l_width: i64 = p_width;
    jfm := jr_enter();
    jbody: {
        jm_clear_0(GDDialogueBox__uget_starts(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDDialogueBox__uget_ends(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_first: i64 = 0;
        for jr_tv(jt(jb(l_first < (jx(jm_length_0(l_text)) or_break jbody))), jfm) {
            l_end: i64 = l_first;
            l_space: i64 = (-1);
            for jr_tv(jt(jb(jt(jb(l_end < (jx(jm_length_0(l_text)) or_break jbody))) && jt(jb((jx(jm_charAt_1(l_text, l_end)) or_break jbody) != 10)))), jfm) {
                if jr_tv(jt(jb(jt(jb(l_end > l_first)) && jt(jb((jx(jm_stringWidth_1(l_font, (jx(jm_substring_2(l_text, l_first, ji(l_end + 1))) or_break jbody))) or_break jbody) > l_width)))), jfm) {
                    { break; }
                }
                if jr_tv(jt(jb((jx(jm_charAt_1(l_text, l_end)) or_break jbody) == 32)), jfm) {
                    l_space = l_end;
                    jr_tpop(jfm);
                }
                l_end = ji(l_end + 1);
            }
            if jr_tv(jt(jb(jt(jb(jt(jb(l_end < (jx(jm_length_0(l_text)) or_break jbody))) && jt(jb((jx(jm_charAt_1(l_text, l_end)) or_break jbody) != 10)))) && jt(jb(l_space > l_first)))), jfm) {
                l_end = l_space;
                jr_tpop(jfm);
            }
            jm_add_1(GDDialogueBox__uget_starts(this), Integer__s_valueOf_1(l_first));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_add_1(GDDialogueBox__uget_ends(this), Integer__s_valueOf_1(l_end));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_first = l_end;
            jr_tpop(jfm);
            for jr_tv(jt(jb(jt(jb(l_first < (jx(jm_length_0(l_text)) or_break jbody))) && jt(jb((jx(jm_charAt_1(l_text, l_first)) or_break jbody) == 32)))), jfm) {
                l_first = ji(l_first + 1);
            }
            if jr_tv(jt(jb(jt(jb(l_first < (jx(jm_length_0(l_text)) or_break jbody))) && jt(jb((jx(jm_charAt_1(l_text, l_first)) or_break jbody) == 10)))), jfm) {
                l_first = ji(l_first + 1);
            }
        }
    }
    return 0;
}
GDDialogueBox__m_paint_5 :: proc(this: i64, p_graphics: i64, p_x: i64, p_y: i64, p_width: i64, p_height: i64) -> i64 {
    l_graphics: i64 = p_graphics;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jt(jb(jt(jb(jt(jnot(GDDialogueBox__uget_open(this))) || jt((jx(jm_isEmpty_0(GDDialogueBox__uget_lines(this))) or_break jbody)))) || jt(jb(l_width <= 0)))) || jt(jb(l_height <= 0)))), jfm) {
            { return 0; }
        }
        l_line: i64 = jr_own(jm_get_1(GDDialogueBox__uget_lines(this), GDDialogueBox__uget_current(this))); defer jr_ldrop(&l_line);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_previous: i64 = jr_own(jm_getFont_0(l_graphics)); defer jr_ldrop(&l_previous);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_color: i64 = jm_getColor_0(l_graphics);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_sx: i64 = jd(jf(jl2d(l_width)) / jf(jl2d(jr_aget(GDDialogueBox__uget_style(this), GDDialogueBox__sget_WIDTH()))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_sy: i64 = jd(jf(jl2d(l_height)) / jf(jl2d(jr_aget(GDDialogueBox__uget_style(this), GDDialogueBox__sget_HEIGHT()))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_hasPortrait: i64 = jb(jt(jb(jt(GDDialogueBox__uget_portrait(this)) && jt(jnot(jm_isEmpty_0((jx(jgetf_portrait(l_line)) or_break jbody)))))) && jt(jb(jr_aget(GDDialogueBox__uget_style(this), GDDialogueBox__sget_FULL_LEFT()) < jr_aget(GDDialogueBox__uget_style(this), GDDialogueBox__sget_BODY_LEFT()))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_left: i64 = (jr_aget(GDDialogueBox__uget_style(this), GDDialogueBox__sget_BODY_LEFT()) if jt(l_hasPortrait) else jr_aget(GDDialogueBox__uget_style(this), GDDialogueBox__sget_FULL_LEFT()));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_textWidth: i64 = jr_lmax(1, jr_d2i((jd(jf(jl2d((ji(ji(jr_aget(GDDialogueBox__uget_style(this), GDDialogueBox__sget_BODY_WIDTH()) + jr_aget(GDDialogueBox__uget_style(this), GDDialogueBox__sget_BODY_LEFT())) - l_left)))) * jf(l_sx)))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_top: i64 = ji(l_y + jr_d2i((jd(jf(jl2d(jr_aget(GDDialogueBox__uget_style(this), GDDialogueBox__sget_BODY_TOP()))) * jf(l_sy)))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_accent: i64 = (0x296451 if jt(jb(jr_aget(GDDialogueBox__uget_style(this), GDDialogueBox__sget_WIDTH()) > 800)) else 0x246181);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jfin_6: {
        jtry_6: {
            l_normal: i64 = jr_own(Font__s_getFont_3(Font__sget_FACE_SYSTEM(), Font__sget_STYLE_PLAIN(), jr_lmax(10, jidiv(l_height, 11)))); defer jr_ldrop(&l_normal);
            jr_tpop(jfm);
            if jexc != 0 { break jtry_6; }
            l_bold: i64 = jr_own(Font__s_getFont_3(Font__sget_FACE_SYSTEM(), Font__sget_STYLE_BOLD(), jr_lmax(10, jidiv(l_height, 11)))); defer jr_ldrop(&l_bold);
            jr_tpop(jfm);
            if jexc != 0 { break jtry_6; }
            if jr_tv(jt(GDDialogueBox__uget_layoutDirty(this)), jfm) {
                jm_layoutBodyText_3(this, (jx(jgetf_body(l_line)) or_break jtry_6), l_normal, l_textWidth);
                jr_tpop(jfm);
                if jexc != 0 { break jtry_6; }
                l_widths: i64 = jr_own(jr_newArray(jm_size_0(GDDialogueBox__uget_labels(this)))); defer jr_ldrop(&l_widths);
                jr_tpop(jfm);
                if jexc != 0 { break jtry_6; }
                if true {
                    l_i: i64 = 0; jr_tpop(jfm);
                    jfirst_8 := true;
                    for {
                        if !jfirst_8 {
                            l_i = ji(l_i + 1); jr_tpop(jfm);
                        }
                        jfirst_8 = false;
                        if !jr_tv(jt(jb(l_i < (jx(jr_alen(l_widths)) or_break jtry_6))), jfm) { break; }
                    jr_aset(l_widths, l_i, jr_d2i(Math__s_ceil_1(jd(jf((jx(jl2d(jm_stringWidth_1(l_bold, (jx(jm_get_1(GDDialogueBox__uget_labels(this), l_i)) or_break jtry_6)))) or_break jtry_6)) / jf(l_sx)))));
                    jr_tpop(jfm);
                    if jexc != 0 { break jtry_6; }
                    }
                }
                jm_choiceBounds_2(this, jr_d2i((jd(jf(jl2d(l_y)) / jf(l_sy)))), l_widths);
                jr_tpop(jfm);
                if jexc != 0 { break jtry_6; }
                GDDialogueBox__uset_layoutDirty(this, 0);
                jr_tpop(jfm);
            }
            GDSettingsDialog__s_box_6(l_graphics, l_x, ji(l_y + jidiv(l_height, 8)), l_width, jidiv(ji(l_height * 7), 8), l_accent);
            jr_tpop(jfm);
            if jexc != 0 { break jtry_6; }
            GDSettingsDialog__s_box_6(l_graphics, ji(l_x + 4), ji(ji(l_y + jidiv(l_height, 8)) + 4), ji(l_width - 8), ji(jidiv(ji(l_height * 7), 8) - 8), 0x162338);
            jr_tpop(jfm);
            if jexc != 0 { break jtry_6; }
            jm_setFont_1(l_graphics, l_bold);
            jr_tpop(jfm);
            if jexc != 0 { break jtry_6; }
            if jr_tv(jt(jnot((jx(jm_isEmpty_0((jx(jgetf_speaker(l_line)) or_break jtry_6))) or_break jtry_6))), jfm) {
                l_plate: i64 = jr_lmin(jidiv(ji(l_width * 4), 5), jr_lmax(jidiv(l_width, 4), ji(jm_stringWidth_1(l_bold, (jx(jgetf_speaker(l_line)) or_break jtry_6)) + 40)));
                jr_tpop(jfm);
                if jexc != 0 { break jtry_6; }
                GDSettingsDialog__s_box_6(l_graphics, ji(l_x + jidiv(l_width, 16)), l_y, l_plate, jidiv(l_height, 4), l_accent);
                jr_tpop(jfm);
                if jexc != 0 { break jtry_6; }
                GDSettingsDialog__s_center_4(l_graphics, (jx(jgetf_speaker(l_line)) or_break jtry_6), ji(ji(l_x + jidiv(l_width, 16)) + jidiv(l_plate, 2)), ji(l_y + jidiv(l_height, 8)));
                jr_tpop(jfm);
                if jexc != 0 { break jtry_6; }
            }
            if jr_tv(jt(l_hasPortrait), jfm) {
                l_inset: i64 = ji(l_x + jr_d2i((jd(jf(jl2d(jr_aget(GDDialogueBox__uget_style(this), GDDialogueBox__sget_FULL_LEFT()))) * jf(l_sx)))));
                jr_tpop(jfm);
                if jexc != 0 { break jtry_6; }
                l_size: i64 = ji(jr_d2i((jd(jf(jl2d((ji(l_left - jr_aget(GDDialogueBox__uget_style(this), GDDialogueBox__sget_FULL_LEFT()))))) * jf(l_sx)))) - 14);
                jr_tpop(jfm);
                if jexc != 0 { break jtry_6; }
                GDSettingsDialog__s_box_6(l_graphics, l_inset, l_top, l_size, l_size, l_accent);
                jr_tpop(jfm);
                if jexc != 0 { break jtry_6; }
                GDSettingsDialog__s_center_4(l_graphics, (jx(jgetf_portrait(l_line)) or_break jtry_6), ji(l_inset + jidiv(l_size, 2)), ji(l_top + jidiv(l_size, 2)));
                jr_tpop(jfm);
                if jexc != 0 { break jtry_6; }
            }
            jm_setFont_1(l_graphics, l_normal);
            jr_tpop(jfm);
            if jexc != 0 { break jtry_6; }
            if true {
                l_i: i64 = 0; jr_tpop(jfm);
                jfirst_9 := true;
                for {
                    if !jfirst_9 {
                        l_i = ji(l_i + 1); jr_tpop(jfm);
                    }
                    jfirst_9 = false;
                    if !jr_tv(jt(jb(l_i < (jx(jm_size_0(GDDialogueBox__uget_starts(this))) or_break jtry_6))), jfm) { break; }
                l_start: i64 = jm_intValue_0(jm_get_1(GDDialogueBox__uget_starts(this), l_i));
                jr_tpop(jfm);
                if jexc != 0 { break jtry_6; }
                l_end: i64 = jr_lmin(jm_intValue_0(jm_get_1(GDDialogueBox__uget_ends(this), l_i)), jr_d2i(GDDialogueBox__uget_revealed(this)));
                jr_tpop(jfm);
                if jexc != 0 { break jtry_6; }
                if jr_tv(jt(jb(l_end <= l_start)), jfm) {
                    { continue; }
                }
                GDSettingsDialog__s_text_5(l_graphics, (jx(jm_substring_2((jx(jgetf_body(l_line)) or_break jtry_6), l_start, l_end)) or_break jtry_6), ji(l_x + jr_d2i((jd(jf(jl2d(l_left)) * jf(l_sx))))), ji(ji(l_top + ji(l_i * (jx(jm_getHeight_0(l_normal)) or_break jtry_6))) + jidiv((jx(jm_getHeight_0(l_normal)) or_break jtry_6), 2)), 0xffffff);
                jr_tpop(jfm);
                if jexc != 0 { break jtry_6; }
                }
            }
            if jr_tv(jt((jx(jm_waiting_0(this)) or_break jtry_6)), jfm) {
                jm_setFont_1(l_graphics, l_bold);
                jr_tpop(jfm);
                if jexc != 0 { break jtry_6; }
                if true {
                    l_i: i64 = 0; jr_tpop(jfm);
                    jfirst_10 := true;
                    for {
                        if !jfirst_10 {
                            l_i = ji(l_i + 1); jr_tpop(jfm);
                        }
                        jfirst_10 = false;
                        if !jr_tv(jt(jb(l_i < (jx(jm_size_0(GDDialogueBox__uget_ids(this))) or_break jtry_6))), jfm) { break; }
                    l_start: i64 = ji(2 + ji(4 * l_i));
                    jr_tpop(jfm);
                    l_bx: i64 = ji(l_x + jr_d2i((jd(jf(jl2d(jr_aget(GDDialogueBox__uget_bounds(this), l_start))) * jf(l_sx)))));
                    jr_tpop(jfm);
                    if jexc != 0 { break jtry_6; }
                    l_by: i64 = ji(l_y + jr_d2i((jd(jf(jl2d(jr_aget(GDDialogueBox__uget_bounds(this), ji(l_start + 1)))) * jf(l_sy)))));
                    jr_tpop(jfm);
                    if jexc != 0 { break jtry_6; }
                    l_w: i64 = jr_d2i((jd(jf(jl2d(jr_aget(GDDialogueBox__uget_bounds(this), ji(l_start + 2)))) * jf(l_sx))));
                    jr_tpop(jfm);
                    if jexc != 0 { break jtry_6; }
                    l_h: i64 = jr_d2i((jd(jf(jl2d(jr_aget(GDDialogueBox__uget_bounds(this), ji(l_start + 3)))) * jf(l_sy))));
                    jr_tpop(jfm);
                    if jexc != 0 { break jtry_6; }
                    GDSettingsDialog__s_box_6(l_graphics, l_bx, l_by, l_w, l_h, (0x8c5b26 if jt(jb(l_i == GDDialogueBox__uget_focused(this))) else l_accent));
                    jr_tpop(jfm);
                    if jexc != 0 { break jtry_6; }
                    GDSettingsDialog__s_center_4(l_graphics, (jx(jm_get_1(GDDialogueBox__uget_labels(this), l_i)) or_break jtry_6), ji(l_bx + jidiv(l_w, 2)), ji(l_by + jidiv(l_h, 2)));
                    jr_tpop(jfm);
                    if jexc != 0 { break jtry_6; }
                    }
                }
            } else if jr_tv(jt(jnot((jx(jm_typing_0(this)) or_break jtry_6))), jfm) {
                GDSettingsDialog__s_text_5(l_graphics, jr_str(">"), ji(ji(l_x + l_width) - 46), ji(ji(l_y + l_height) - 34), 0xffdc84);
                jr_tpop(jfm);
                if jexc != 0 { break jtry_6; }
            }
        }
        }
        if true {
            jsave_6 := jr_excTake(); defer jr_ldrop(&jsave_6); jr_tpop(jfm);
            jm_setFont_1(l_graphics, l_previous);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_setColor_1(l_graphics, l_color);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jexc == 0 { jexc = jsave_6; jsave_6 = 0; }
        }
        if jexc != 0 { return 0; }
    }
    return 0;
}

// jclass Line extends Object
// jfield Line speaker body portrait
// jref Line speaker body portrait
// jouter Line GDDialogueBox
Line__sinit: i64 = 0;
Line__clinit :: proc() -> i64 {
    if Line__sinit != 0 { return jr_classInitAgain(Line__sinit, "org.allbinary.game.canvas.GDDialogueBox$Line"); }
    Line__sinit = 1;
    Object__clinit();
    if jexc != 0 { Line__sinit = 2; }
    return 0;
}
Line__initFields :: proc(this: i64) -> i64 {
    return 0;
}
Line__init_3 :: proc(this: i64, p_speaker: i64, p_body: i64, p_portrait: i64) -> i64 {
    l_speaker: i64 = p_speaker;
    l_body: i64 = p_body;
    l_portrait: i64 = p_portrait;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    Line__initFields(this);
    jfm := jr_enter();
            Line__uset_speaker(this, l_speaker);
            jr_tpop(jfm);
            Line__uset_body(this, l_body);
            jr_tpop(jfm);
            Line__uset_portrait(this, l_portrait);
            jr_tpop(jfm);
    return 0;
}
Line__new_3 :: proc(p_speaker: i64, p_body: i64, p_portrait: i64) -> i64 {
    if Line__sinit != 1 { Line__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_Line, jsize_Line);
    Line__init_3(this, p_speaker, p_body, p_portrait);
    if jexc != 0 { return 0; }
    return this;
}

