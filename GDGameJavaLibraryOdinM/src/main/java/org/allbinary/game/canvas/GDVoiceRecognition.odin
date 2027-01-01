// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.canvas

// jclass GDVoiceRecognition extends Object
// jfield GDVoiceRecognition status error result success failed
// jref GDVoiceRecognition status error result
GDVoiceRecognition__sinit: i64 = 0;
GDVoiceRecognition__clinit :: proc() -> i64 {
    if GDVoiceRecognition__sinit != 0 { return jr_classInitAgain(GDVoiceRecognition__sinit, "org.allbinary.game.canvas.GDVoiceRecognition"); }
    GDVoiceRecognition__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDVoiceRecognition__sinit = 2; }
    return 0;
}
GDVoiceRecognition__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDVoiceRecognition__uset_status(this, jr_str(""));
    jr_tpop(jfm);
    GDVoiceRecognition__uset_error(this, jr_str(""));
    jr_tpop(jfm);
    GDVoiceRecognition__uset_result(this, jr_str(""));
    jr_tpop(jfm);
    return 0;
}
GDVoiceRecognition__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GDVoiceRecognition__initFields(this);
}
GDVoiceRecognition__new_0 :: proc() -> i64 {
    if GDVoiceRecognition__sinit != 1 { GDVoiceRecognition__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDVoiceRecognition, jsize_GDVoiceRecognition);
    GDVoiceRecognition__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDVoiceRecognition__m_listen_1 :: proc(this: i64, p_language: i64) -> i64 {
    l_language: i64 = p_language;
    jfm := jr_enter();
        jm_reject_1(this, jr_str("Speech recognition unavailable"));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDVoiceRecognition__m_begin_1 :: proc(this: i64, p_message: i64) -> i64 {
    l_message: i64 = p_message;
    jfm := jr_enter();
        GDVoiceRecognition__uset_success(this, 0);
        jr_tpop(jfm);
        GDVoiceRecognition__uset_failed(this, 0);
        jr_tpop(jfm);
        GDVoiceRecognition__uset_error(this, jr_str(""));
        jr_tpop(jfm);
        GDVoiceRecognition__uset_result(this, jr_str(""));
        jr_tpop(jfm);
        GDVoiceRecognition__uset_status(this, l_message);
        jr_tpop(jfm);
    return 0;
}
GDVoiceRecognition__m_reject_1 :: proc(this: i64, p_message: i64) -> i64 {
    l_message: i64 = p_message;
    jfm := jr_enter();
        jm_begin_1(this, l_message);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDVoiceRecognition__uset_error(this, l_message);
        jr_tpop(jfm);
        GDVoiceRecognition__uset_failed(this, 1);
        jr_tpop(jfm);
    return 0;
}
GDVoiceRecognition__m_recognized_1 :: proc(this: i64, p_text: i64) -> i64 {
    l_text: i64 = p_text;
    jfm := jr_enter();
        jm_begin_1(this, jr_str("Recognized"));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDVoiceRecognition__uset_result(this, l_text);
        jr_tpop(jfm);
        GDVoiceRecognition__uset_success(this, 1);
        jr_tpop(jfm);
    return 0;
}
GDVoiceRecognition__m_success_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(GDVoiceRecognition__uget_success(this), jfm); }
    return 0;
}
GDVoiceRecognition__m_failed_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(GDVoiceRecognition__uget_failed(this), jfm); }
    return 0;
}
GDVoiceRecognition__m_status_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_ret(GDVoiceRecognition__uget_status(this), jfm); }
    return 0;
}
GDVoiceRecognition__m_error_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_ret(GDVoiceRecognition__uget_error(this), jfm); }
    return 0;
}
GDVoiceRecognition__m_result_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_ret(GDVoiceRecognition__uget_result(this), jfm); }
    return 0;
}

