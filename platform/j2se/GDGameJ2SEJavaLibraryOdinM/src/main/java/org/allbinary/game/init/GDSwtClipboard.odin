// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.init
// jimport org.allbinary.game.canvas.GDTextInputFocus
// jimport org.allbinary.game.layout.GDClipboard
// jimport org.eclipse.swt.SWT
// jimport org.eclipse.swt.dnd.Clipboard
// jimport org.eclipse.swt.dnd.TextTransfer
// jimport org.eclipse.swt.dnd.Transfer
// jimport org.eclipse.swt.widgets.Display
// jimport org.eclipse.swt.widgets.Event
// jimport org.eclipse.swt.widgets.Listener

// jclass GDSwtClipboard extends GDClipboard
// jfield GDSwtClipboard isWatching
// jprivate GDSwtClipboard watch_1
GDSwtClipboard__sinit: i64 = 0;
GDSwtClipboard__clinit :: proc() -> i64 {
    if GDSwtClipboard__sinit != 0 { return jr_classInitAgain(GDSwtClipboard__sinit, "org.allbinary.game.init.GDSwtClipboard"); }
    GDSwtClipboard__sinit = 1;
    GDClipboard__clinit();
    if jexc != 0 { GDSwtClipboard__sinit = 2; }
    return 0;
}
GDSwtClipboard__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDSwtClipboard__init_0 :: proc(this: i64) -> i64 {
    GDClipboard__init_0(this);
    if jexc != 0 { return 0; }
    return GDSwtClipboard__initFields(this);
}
GDSwtClipboard__new_0 :: proc() -> i64 {
    if GDSwtClipboard__sinit != 1 { GDSwtClipboard__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDSwtClipboard, jsize_GDSwtClipboard);
    GDSwtClipboard__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDSwtClipboard__m_watchPaste_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        l_display: i64 = jr_own(Display__s_getDefault_0()); defer jr_ldrop(&l_display);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt((jx(jm_isDisposed_0(l_display)) or_break jbody)), jfm) {
            { return 0; }
        }
        jm_asyncExec_1(l_display, (jx(GDSwtClipboard_1__new_2(this, l_display)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDSwtClipboard__m_watch_1 :: proc(this: i64, p_display: i64) -> i64 {
    l_display: i64 = p_display;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jt(GDSwtClipboard__uget_isWatching(this)) || jt((jx(jm_isDisposed_0(l_display)) or_break jbody)))), jfm) {
            { return 0; }
        }
        GDSwtClipboard__uset_isWatching(this, 1);
        jr_tpop(jfm);
        jm_addFilter_2(l_display, SWT__sget_KeyDown(), (jx(GDSwtClipboard_2__new_2(this, l_display)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDSwtClipboard__s_isTaken_2 :: proc(p_display: i64, p_event: i64) -> i64 {
    if GDSwtClipboard__sinit != 1 { GDSwtClipboard__clinit(); if jexc != 0 { return 0; } }
    l_display: i64 = p_display;
    l_event: i64 = p_event;
    jfm := jr_enter();
    jbody: {
        l_keys: i64 = ((jx(jgetf_stateMask(l_event)) or_break jbody) & SWT__sget_MODIFIER_MASK());
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_isControl: i64 = jb(jt(jb(l_keys == (jx(SWT__sget_MOD1()) or_break jbody))) || jt(jb(l_keys == (((jx(SWT__sget_MOD1()) or_break jbody) | SWT__sget_SHIFT())))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt(jb(jt(jb(l_keys == (jx(SWT__sget_MOD1()) or_break jbody))) && jt(jb((jx(jgetf_keyCode(l_event)) or_break jbody) == 118)))) || jt(jb(jt(jb(l_keys == (jx(SWT__sget_SHIFT()) or_break jbody))) && jt(jb((jx(jgetf_keyCode(l_event)) or_break jbody) == (jx(SWT__sget_INSERT()) or_break jbody))))))), jfm) {
            { return jr_tv(GDSwtClipboard__s_paste_1(l_display), jfm); }
        }
        if jr_tv(jt(jb(jt(jb(l_keys == (jx(SWT__sget_MOD1()) or_break jbody))) && jt((jb(jt(jb((jx(jgetf_keyCode(l_event)) or_break jbody) == 99)) || jt(jb((jx(jgetf_keyCode(l_event)) or_break jbody) == 120))))))), jfm) {
            l_text: i64 = jr_own(jm_copy_1(GDTextInputFocus__s_getInstance_0(), jb((jx(jgetf_keyCode(l_event)) or_break jbody) == 120))); defer jr_ldrop(&l_text);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb((jx(jm_length_0(l_text)) or_break jbody) > 0)), jfm) {
                GDSwtClipboard__s_copy_2(l_display, l_text);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return 1; }
            }
        }
        l_typed: i64 = (jr_c16(jgetf_keyCode(l_event)) if jt(jb(jt(jb(jt(l_isControl) && jt(jb(jgetf_keyCode(l_event) > 31)))) && jt(jb(jgetf_keyCode(l_event) < 127)))) else jgetf_character(l_event));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_tv(jm_key_4(GDTextInputFocus__s_getInstance_0(), (jx(GDSwtClipboard__s_key_1((jx(jgetf_keyCode(l_event)) or_break jbody))) or_break jbody), (jr_c16(0) if jt(jb(jt(jb(l_typed < 32)) || jt(jb(l_typed == 127)))) else l_typed), jb(((l_keys & (jx(SWT__sget_SHIFT()) or_break jbody))) != 0), l_isControl), jfm); }
    }
    return 0;
}
GDSwtClipboard__s_key_1 :: proc(p_code: i64) -> i64 {
    if GDSwtClipboard__sinit != 1 { GDSwtClipboard__clinit(); if jexc != 0 { return 0; } }
    l_code: i64 = p_code;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(l_code == SWT__sget_BS())), jfm) {
            { return jr_tv(GDTextInputFocus__sget_KEY_BACKSPACE(), jfm); }
        }
        if jr_tv(jt(jb(l_code == SWT__sget_DEL())), jfm) {
            { return jr_tv(GDTextInputFocus__sget_KEY_DELETE(), jfm); }
        }
        if jr_tv(jt(jb(l_code == (jx(SWT__sget_ARROW_LEFT()) or_break jbody))), jfm) {
            { return jr_tv(GDTextInputFocus__sget_KEY_LEFT(), jfm); }
        }
        if jr_tv(jt(jb(l_code == (jx(SWT__sget_ARROW_RIGHT()) or_break jbody))), jfm) {
            { return jr_tv(GDTextInputFocus__sget_KEY_RIGHT(), jfm); }
        }
        if jr_tv(jt(jb(l_code == (jx(SWT__sget_HOME()) or_break jbody))), jfm) {
            { return jr_tv(GDTextInputFocus__sget_KEY_HOME(), jfm); }
        }
        if jr_tv(jt(jb(l_code == (jx(SWT__sget_END()) or_break jbody))), jfm) {
            { return jr_tv(GDTextInputFocus__sget_KEY_END(), jfm); }
        }
        if jr_tv(jt(jb(jt(jb(l_code == SWT__sget_CR())) || jt(jb(l_code == (jx(SWT__sget_KEYPAD_CR()) or_break jbody))))), jfm) {
            { return jr_tv(GDTextInputFocus__sget_KEY_ENTER(), jfm); }
        }
        { return jr_tv((GDTextInputFocus__sget_KEY_ESCAPE() if jt(jb(l_code == SWT__sget_ESC())) else GDTextInputFocus__sget_KEY_NONE()), jfm); }
    }
    return 0;
}
GDSwtClipboard__s_copy_2 :: proc(p_display: i64, p_text: i64) -> i64 {
    if GDSwtClipboard__sinit != 1 { GDSwtClipboard__clinit(); if jexc != 0 { return 0; } }
    l_display: i64 = p_display;
    l_text: i64 = p_text;
    jfm := jr_enter();
        l_clipboard: i64 = jr_own(Clipboard__new_1(l_display)); defer jr_ldrop(&l_clipboard);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jfin_1: {
        jtry_1: {
            jm_setContents_2(l_clipboard, jr_arrayOfR([]i64{l_text}), jr_arrayOfR([]i64{(jx(TextTransfer__s_getInstance_0()) or_break jtry_1)}));
            jr_tpop(jfm);
            if jexc != 0 { break jtry_1; }
        }
        }
        if true {
            jsave_1 := jr_excTake(); defer jr_ldrop(&jsave_1); jr_tpop(jfm);
            jm_dispose_0(l_clipboard);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jexc == 0 { jexc = jsave_1; jsave_1 = 0; }
        }
        if jexc != 0 { return 0; }
    return 0;
}
GDSwtClipboard__s_paste_1 :: proc(p_display: i64) -> i64 {
    if GDSwtClipboard__sinit != 1 { GDSwtClipboard__clinit(); if jexc != 0 { return 0; } }
    l_display: i64 = p_display;
    jfm := jr_enter();
        l_clipboard: i64 = jr_own(Clipboard__new_1(l_display)); defer jr_ldrop(&l_clipboard);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jgo_3: i64 = 0;
        jret_3: i64 = 0;
        jfin_3: {
        jtry_3: {
            l_text: i64 = jr_own(jm_getContents_1(l_clipboard, (jx(TextTransfer__s_getInstance_0()) or_break jtry_3))); defer jr_ldrop(&l_text);
            jr_tpop(jfm);
            if jexc != 0 { break jtry_3; }
            { jret_3 = (jx(jm_paste_1((jx(GDTextInputFocus__s_getInstance_0()) or_break jtry_3), (jr_str("") if jt(jb(l_text == 0)) else (jx(jm_toString_0(l_text)) or_break jtry_3)))) or_break jtry_3); jgo_3 = 1; break jfin_3; }
        }
        }
        if true {
            jsave_3 := jr_excTake(); defer jr_ldrop(&jsave_3); jr_tpop(jfm);
            jm_dispose_0(l_clipboard);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jexc == 0 { jexc = jsave_3; jsave_3 = 0; }
        }
        if jexc != 0 { return 0; }
        if jgo_3 == 1 { return jret_3; }
    return 0;
}

// jclass GDSwtClipboard_1 extends Runnable
// jfield GDSwtClipboard_1 jouter c_display
// jref GDSwtClipboard_1 jouter c_display
// jouter GDSwtClipboard_1 GDSwtClipboard
GDSwtClipboard_1__clinit :: proc() -> i64 { return 0; }
GDSwtClipboard_1__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDSwtClipboard_1__new_2 :: proc(p_jouter: i64, p_c_display: i64) -> i64 {
    Runnable__clinit(); if jexc != 0 { return 0; }
    this := jnew(jcid_GDSwtClipboard_1, jsize_GDSwtClipboard_1);
    GDSwtClipboard_1__uset_jouter(this, p_jouter);
    GDSwtClipboard_1__uset_c_display(this, p_c_display);
    Runnable__init_0(this);
    if jexc != 0 { return 0; }
    GDSwtClipboard_1__initFields(this);
    if jexc != 0 { return 0; }
    return this;
}
GDSwtClipboard_1__m_run_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
                jm_watch_1(GDSwtClipboard_1__uget_jouter(this), GDSwtClipboard_1__uget_c_display(this));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
    return 0;
}

// jclass GDSwtClipboard_2 extends Listener
// jfield GDSwtClipboard_2 jouter c_display
// jref GDSwtClipboard_2 jouter c_display
// jouter GDSwtClipboard_2 GDSwtClipboard
GDSwtClipboard_2__clinit :: proc() -> i64 { return 0; }
GDSwtClipboard_2__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDSwtClipboard_2__new_2 :: proc(p_jouter: i64, p_c_display: i64) -> i64 {
    Listener__clinit(); if jexc != 0 { return 0; }
    this := jnew(jcid_GDSwtClipboard_2, jsize_GDSwtClipboard_2);
    GDSwtClipboard_2__uset_jouter(this, p_jouter);
    GDSwtClipboard_2__uset_c_display(this, p_c_display);
    Listener__init_0(this);
    if jexc != 0 { return 0; }
    GDSwtClipboard_2__initFields(this);
    if jexc != 0 { return 0; }
    return this;
}
GDSwtClipboard_2__m_handleEvent_1 :: proc(this: i64, p_event: i64) -> i64 {
    l_event: i64 = jr_own(p_event); defer jr_ldrop(&l_event);
    jfm := jr_enter();
    jbody: {
                if jr_tv(jt((jx(GDSwtClipboard__s_isTaken_2(GDSwtClipboard_2__uget_c_display(this), l_event)) or_break jbody)), jfm) {
                    jsetf_type(l_event, SWT__sget_None());
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jsetf_doit(l_event, 0);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
    }
    return 0;
}

