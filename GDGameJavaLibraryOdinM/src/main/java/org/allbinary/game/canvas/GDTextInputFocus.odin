// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.canvas
// jimport org.allbinary.game.layer.GDGameLayer

// jclass GDTextInputFocus extends Object
GDTextInputFocus__sinit: i64 = 0;
GDTextInputFocus__sv_KEY_NONE: i64 = 0;
GDTextInputFocus__sget_KEY_NONE :: proc() -> i64 { return 0; }
GDTextInputFocus__sset_KEY_NONE :: proc(v: i64) -> i64 { if GDTextInputFocus__sinit != 1 { GDTextInputFocus__clinit(); if jexc != 0 { return 0; } } GDTextInputFocus__sv_KEY_NONE = v; return v; }
GDTextInputFocus__sv_KEY_BACKSPACE: i64 = 0;
GDTextInputFocus__sget_KEY_BACKSPACE :: proc() -> i64 { return 1; }
GDTextInputFocus__sset_KEY_BACKSPACE :: proc(v: i64) -> i64 { if GDTextInputFocus__sinit != 1 { GDTextInputFocus__clinit(); if jexc != 0 { return 0; } } GDTextInputFocus__sv_KEY_BACKSPACE = v; return v; }
GDTextInputFocus__sv_KEY_DELETE: i64 = 0;
GDTextInputFocus__sget_KEY_DELETE :: proc() -> i64 { return 2; }
GDTextInputFocus__sset_KEY_DELETE :: proc(v: i64) -> i64 { if GDTextInputFocus__sinit != 1 { GDTextInputFocus__clinit(); if jexc != 0 { return 0; } } GDTextInputFocus__sv_KEY_DELETE = v; return v; }
GDTextInputFocus__sv_KEY_LEFT: i64 = 0;
GDTextInputFocus__sget_KEY_LEFT :: proc() -> i64 { return 3; }
GDTextInputFocus__sset_KEY_LEFT :: proc(v: i64) -> i64 { if GDTextInputFocus__sinit != 1 { GDTextInputFocus__clinit(); if jexc != 0 { return 0; } } GDTextInputFocus__sv_KEY_LEFT = v; return v; }
GDTextInputFocus__sv_KEY_RIGHT: i64 = 0;
GDTextInputFocus__sget_KEY_RIGHT :: proc() -> i64 { return 4; }
GDTextInputFocus__sset_KEY_RIGHT :: proc(v: i64) -> i64 { if GDTextInputFocus__sinit != 1 { GDTextInputFocus__clinit(); if jexc != 0 { return 0; } } GDTextInputFocus__sv_KEY_RIGHT = v; return v; }
GDTextInputFocus__sv_KEY_HOME: i64 = 0;
GDTextInputFocus__sget_KEY_HOME :: proc() -> i64 { return 5; }
GDTextInputFocus__sset_KEY_HOME :: proc(v: i64) -> i64 { if GDTextInputFocus__sinit != 1 { GDTextInputFocus__clinit(); if jexc != 0 { return 0; } } GDTextInputFocus__sv_KEY_HOME = v; return v; }
GDTextInputFocus__sv_KEY_END: i64 = 0;
GDTextInputFocus__sget_KEY_END :: proc() -> i64 { return 6; }
GDTextInputFocus__sset_KEY_END :: proc(v: i64) -> i64 { if GDTextInputFocus__sinit != 1 { GDTextInputFocus__clinit(); if jexc != 0 { return 0; } } GDTextInputFocus__sv_KEY_END = v; return v; }
GDTextInputFocus__sv_KEY_ENTER: i64 = 0;
GDTextInputFocus__sget_KEY_ENTER :: proc() -> i64 { return 7; }
GDTextInputFocus__sset_KEY_ENTER :: proc(v: i64) -> i64 { if GDTextInputFocus__sinit != 1 { GDTextInputFocus__clinit(); if jexc != 0 { return 0; } } GDTextInputFocus__sv_KEY_ENTER = v; return v; }
GDTextInputFocus__sv_KEY_ESCAPE: i64 = 0;
GDTextInputFocus__sget_KEY_ESCAPE :: proc() -> i64 { return 8; }
GDTextInputFocus__sset_KEY_ESCAPE :: proc(v: i64) -> i64 { if GDTextInputFocus__sinit != 1 { GDTextInputFocus__clinit(); if jexc != 0 { return 0; } } GDTextInputFocus__sv_KEY_ESCAPE = v; return v; }
GDTextInputFocus__sv_service: i64 = 0;
GDTextInputFocus__sget_service :: proc() -> i64 { if GDTextInputFocus__sinit != 1 { GDTextInputFocus__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDTextInputFocus__sv_service); }
GDTextInputFocus__sset_service :: proc(v: i64) -> i64 { if GDTextInputFocus__sinit != 1 { GDTextInputFocus__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDTextInputFocus__sv_service, v); return v; }
GDTextInputFocus__sbody :: proc() -> i64 {
    jfm := jr_enter();
    GDTextInputFocus__sv_KEY_NONE = 0;
    jr_tpop(jfm);
    GDTextInputFocus__sv_KEY_BACKSPACE = 1;
    jr_tpop(jfm);
    GDTextInputFocus__sv_KEY_DELETE = 2;
    jr_tpop(jfm);
    GDTextInputFocus__sv_KEY_LEFT = 3;
    jr_tpop(jfm);
    GDTextInputFocus__sv_KEY_RIGHT = 4;
    jr_tpop(jfm);
    GDTextInputFocus__sv_KEY_HOME = 5;
    jr_tpop(jfm);
    GDTextInputFocus__sv_KEY_END = 6;
    jr_tpop(jfm);
    GDTextInputFocus__sv_KEY_ENTER = 7;
    jr_tpop(jfm);
    GDTextInputFocus__sv_KEY_ESCAPE = 8;
    jr_tpop(jfm);
    jr_sset(&GDTextInputFocus__sv_service, GDTextInputFocus__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDTextInputFocus__clinit :: proc() -> i64 {
    if GDTextInputFocus__sinit != 0 { return jr_classInitAgain(GDTextInputFocus__sinit, "org.allbinary.game.canvas.GDTextInputFocus"); }
    GDTextInputFocus__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDTextInputFocus__sinit = 2; return 0; }
    GDTextInputFocus__sbody();
    if jexc != 0 { GDTextInputFocus__sinit = 2; jr_classInitFailed(); }
    return 0;
}
GDTextInputFocus__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDTextInputFocus__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GDTextInputFocus__initFields(this);
}
GDTextInputFocus__new_0 :: proc() -> i64 {
    if GDTextInputFocus__sinit != 1 { GDTextInputFocus__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDTextInputFocus, jsize_GDTextInputFocus);
    GDTextInputFocus__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDTextInputFocus__s_install_1 :: proc(p_service: i64) -> i64 {
    if GDTextInputFocus__sinit != 1 { GDTextInputFocus__clinit(); if jexc != 0 { return 0; } }
    l_service: i64 = p_service;
    jfm := jr_enter();
        GDTextInputFocus__sset_service(l_service);
        jr_tpop(jfm);
    return 0;
}
GDTextInputFocus__s_getInstance_0 :: proc() -> i64 {
    if GDTextInputFocus__sinit != 1 { GDTextInputFocus__clinit(); if jexc != 0 { return 0; } }
    jfm := jr_enter();
        { return jr_ret(GDTextInputFocus__sget_service(), jfm); }
    return 0;
}
GDTextInputFocus__m_focus_1 :: proc(this: i64, p_layer: i64) -> i64 {
    l_layer: i64 = p_layer;
    jfm := jr_enter();
    jbody: {
        jm_setFocus_1((jx(jm_getAnimationBehavior_0((jx(jm_getDimensionalBehavior_0(l_layer)) or_break jbody))) or_break jbody), 1);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDTextInputFocus__m_click_2 :: proc(this: i64, p_layer: i64, p_inside: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_inside: i64 = p_inside;
    jfm := jr_enter();
    jbody: {
        jm_setFocus_1((jx(jm_getAnimationBehavior_0((jx(jm_getDimensionalBehavior_0(l_layer)) or_break jbody))) or_break jbody), l_inside);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDTextInputFocus__m_submissions_1 :: proc(this: i64, p_layer: i64) -> i64 {
    l_layer: i64 = p_layer;
        { return 0; }
    return 0;
}
GDTextInputFocus__m_press_2 :: proc(this: i64, p_layer: i64, p_x: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_x: i64 = p_x;
    return 0;
}
GDTextInputFocus__m_key_4 :: proc(this: i64, p_key: i64, p_character: i64, p_isShift: i64, p_isControl: i64) -> i64 {
    l_key: i64 = p_key;
    l_character: i64 = p_character;
    l_isShift: i64 = p_isShift;
    l_isControl: i64 = p_isControl;
        { return 0; }
    return 0;
}
GDTextInputFocus__m_copy_1 :: proc(this: i64, p_isCut: i64) -> i64 {
    l_isCut: i64 = p_isCut;
    jfm := jr_enter();
        { return jr_ret(jr_str(""), jfm); }
    return 0;
}
GDTextInputFocus__m_paste_1 :: proc(this: i64, p_text: i64) -> i64 {
    l_text: i64 = p_text;
        { return 0; }
    return 0;
}

