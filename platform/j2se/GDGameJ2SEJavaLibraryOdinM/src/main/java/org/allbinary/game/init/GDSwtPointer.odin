// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.init
// jimport org.allbinary.game.layout.GDPointer
// jimport org.eclipse.swt.SWT
// jimport org.eclipse.swt.graphics.Cursor
// jimport org.eclipse.swt.graphics.ImageData
// jimport org.eclipse.swt.graphics.PaletteData
// jimport org.eclipse.swt.widgets.Display
// jimport org.eclipse.swt.widgets.Event
// jimport org.eclipse.swt.widgets.Listener
// jimport org.eclipse.swt.widgets.Shell

// jclass GDSwtPointer extends GDPointer
// jfield GDSwtPointer tracking
// jprivate GDSwtPointer track_1
// jprivate GDSwtPointer updateShells_2
// jprivate GDSwtPointer hiddenCursor_2
GDSwtPointer__sinit: i64 = 0;
GDSwtPointer__clinit :: proc() -> i64 {
    if GDSwtPointer__sinit != 0 { return jr_classInitAgain(GDSwtPointer__sinit, "org.allbinary.game.init.GDSwtPointer"); }
    GDSwtPointer__sinit = 1;
    GDPointer__clinit();
    if jexc != 0 { GDSwtPointer__sinit = 2; }
    return 0;
}
GDSwtPointer__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDSwtPointer__init_0 :: proc(this: i64) -> i64 {
    GDPointer__init_0(this);
    if jexc != 0 { return 0; }
    return GDSwtPointer__initFields(this);
}
GDSwtPointer__new_0 :: proc() -> i64 {
    if GDSwtPointer__sinit != 1 { GDSwtPointer__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDSwtPointer, jsize_GDSwtPointer);
    GDSwtPointer__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDSwtPointer__m_watchButtons_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        l_display: i64 = jr_own(Display__s_getDefault_0()); defer jr_ldrop(&l_display);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt((jx(jm_isDisposed_0(l_display)) or_break jbody)), jfm) {
            { return 0; }
        }
        jm_asyncExec_1(l_display, (jx(GDSwtPointer_1__new_2(this, l_display)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDSwtPointer__m_track_1 :: proc(this: i64, p_display: i64) -> i64 {
    l_display: i64 = p_display;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jt(GDSwtPointer__uget_tracking(this)) || jt((jx(jm_isDisposed_0(l_display)) or_break jbody)))), jfm) {
            { return 0; }
        }
        GDSwtPointer__uset_tracking(this, 1);
        jr_tpop(jfm);
        jm_addFilter_2(l_display, SWT__sget_MouseDown(), (jx(GDSwtPointer_2__new_1(this)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDSwtPointer__m_updateCursor_1 :: proc(this: i64, p_show: i64) -> i64 {
    l_show: i64 = p_show;
    jfm := jr_enter();
    jbody: {
        l_display: i64 = jr_own(Display__s_getDefault_0()); defer jr_ldrop(&l_display);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt((jx(jm_isDisposed_0(l_display)) or_break jbody)), jfm) {
            { return 0; }
        }
        jm_asyncExec_1(l_display, (jx(GDSwtPointer_3__new_3(this, l_display, l_show)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDSwtPointer__m_updateShells_2 :: proc(this: i64, p_display: i64, p_show: i64) -> i64 {
    l_display: i64 = p_display;
    l_show: i64 = p_show;
    jfm := jr_enter();
    jbody: {
        l_key: i64 = jr_own(jm_getName_0(jr_classRef(jcid_GDSwtPointer))); defer jr_ldrop(&l_key);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            jiterable_1 := jr_own((jx(jm_getShells_0(l_display)) or_break jbody)); defer jr_ldrop(&jiterable_1); jr_tpop(jfm);
            jindex_1: i64 = 0;
            for jindex_1 < jr_alen(jiterable_1) {
                l_shell: i64 = jr_own(jr_aget(jiterable_1, jindex_1)); defer jr_ldrop(&l_shell); jr_tpop(jfm);
                jindex_1 += 1;
            if jr_tv(jt(jb(jt((jx(jm_isDisposed_0(l_shell)) or_break jbody)) || jt(jb((jx(jm_getParent_0(l_shell)) or_break jbody) != 0)))), jfm) {
                { continue; }
            }
            if jr_tv(jt(l_show), jfm) {
                if jr_tv(jt(jb(jisa(jclass((jx(jm_getData_1(l_shell, l_key)) or_break jbody)), jcid_Cursor))), jfm) {
                    jm_setCursor_1(l_shell, (jx(jm_getData_1(l_shell, jr_concat(l_key, jr_str(".original")))) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
            } else {
                if jr_tv(jt(jnot((jb(jisa(jclass((jx(jm_getData_1(l_shell, l_key)) or_break jbody)), jcid_Cursor))))), jfm) {
                    jm_setData_2(l_shell, l_key, (jx(jm_hiddenCursor_2(this, l_display, l_shell)) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                if jr_tv(jt(jb((jx(jm_getCursor_0(l_shell)) or_break jbody) != (jx(jm_getData_1(l_shell, l_key)) or_break jbody))), jfm) {
                    jm_setData_2(l_shell, jr_concat(l_key, jr_str(".original")), (jx(jm_getCursor_0(l_shell)) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jm_setCursor_1(l_shell, (jx(jm_getData_1(l_shell, l_key)) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
            }
            }
        }
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDSwtPointer__m_hiddenCursor_2 :: proc(this: i64, p_display: i64, p_shell: i64) -> i64 {
    l_display: i64 = p_display;
    l_shell: i64 = p_shell;
    jfm := jr_enter();
    jbody: {
        l_image: i64 = jr_own(ImageData__new_4(16, 16, 24, (jx(PaletteData__new_3(0xff0000, 0xff00, 0xff)) or_break jbody))); defer jr_ldrop(&l_image);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_alphaData(l_image, jr_newArray(256));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_hidden: i64 = jr_own(Cursor__new_4(l_display, l_image, 0, 0)); defer jr_ldrop(&l_hidden);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_addListener_2(l_shell, SWT__sget_Dispose(), (jx(GDSwtPointer_4__new_2(this, l_hidden)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_ret(l_hidden, jfm); }
    }
    return 0;
}

// jclass GDSwtPointer_1 extends Runnable
// jfield GDSwtPointer_1 jouter c_display
// jref GDSwtPointer_1 jouter c_display
// jouter GDSwtPointer_1 GDSwtPointer
GDSwtPointer_1__clinit :: proc() -> i64 { return 0; }
GDSwtPointer_1__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDSwtPointer_1__new_2 :: proc(p_jouter: i64, p_c_display: i64) -> i64 {
    Runnable__clinit(); if jexc != 0 { return 0; }
    this := jnew(jcid_GDSwtPointer_1, jsize_GDSwtPointer_1);
    GDSwtPointer_1__uset_jouter(this, p_jouter);
    GDSwtPointer_1__uset_c_display(this, p_c_display);
    Runnable__init_0(this);
    if jexc != 0 { return 0; }
    GDSwtPointer_1__initFields(this);
    if jexc != 0 { return 0; }
    return this;
}
GDSwtPointer_1__m_run_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
                jm_track_1(GDSwtPointer_1__uget_jouter(this), GDSwtPointer_1__uget_c_display(this));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
    return 0;
}

// jclass GDSwtPointer_2 extends Listener
// jfield GDSwtPointer_2 jouter
// jref GDSwtPointer_2 jouter
// jouter GDSwtPointer_2 GDSwtPointer
GDSwtPointer_2__clinit :: proc() -> i64 { return 0; }
GDSwtPointer_2__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDSwtPointer_2__new_1 :: proc(p_jouter: i64) -> i64 {
    Listener__clinit(); if jexc != 0 { return 0; }
    this := jnew(jcid_GDSwtPointer_2, jsize_GDSwtPointer_2);
    GDSwtPointer_2__uset_jouter(this, p_jouter);
    Listener__init_0(this);
    if jexc != 0 { return 0; }
    GDSwtPointer_2__initFields(this);
    if jexc != 0 { return 0; }
    return this;
}
GDSwtPointer_2__m_handleEvent_1 :: proc(this: i64, p_event: i64) -> i64 {
    l_event: i64 = p_event;
    jfm := jr_enter();
    jbody: {
                jm_recordButton_1(GDSwtPointer_2__uget_jouter(this), (jx(jgetf_button(l_event)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
    }
    return 0;
}

// jclass GDSwtPointer_3 extends Runnable
// jfield GDSwtPointer_3 jouter c_display c_show
// jref GDSwtPointer_3 jouter c_display
// jouter GDSwtPointer_3 GDSwtPointer
GDSwtPointer_3__clinit :: proc() -> i64 { return 0; }
GDSwtPointer_3__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDSwtPointer_3__new_3 :: proc(p_jouter: i64, p_c_display: i64, p_c_show: i64) -> i64 {
    Runnable__clinit(); if jexc != 0 { return 0; }
    this := jnew(jcid_GDSwtPointer_3, jsize_GDSwtPointer_3);
    GDSwtPointer_3__uset_jouter(this, p_jouter);
    GDSwtPointer_3__uset_c_display(this, p_c_display);
    GDSwtPointer_3__uset_c_show(this, p_c_show);
    Runnable__init_0(this);
    if jexc != 0 { return 0; }
    GDSwtPointer_3__initFields(this);
    if jexc != 0 { return 0; }
    return this;
}
GDSwtPointer_3__m_run_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
                jm_updateShells_2(GDSwtPointer_3__uget_jouter(this), GDSwtPointer_3__uget_c_display(this), GDSwtPointer_3__uget_c_show(this));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
    return 0;
}

// jclass GDSwtPointer_4 extends Listener
// jfield GDSwtPointer_4 jouter c_hidden
// jref GDSwtPointer_4 jouter c_hidden
// jouter GDSwtPointer_4 GDSwtPointer
GDSwtPointer_4__clinit :: proc() -> i64 { return 0; }
GDSwtPointer_4__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDSwtPointer_4__new_2 :: proc(p_jouter: i64, p_c_hidden: i64) -> i64 {
    Listener__clinit(); if jexc != 0 { return 0; }
    this := jnew(jcid_GDSwtPointer_4, jsize_GDSwtPointer_4);
    GDSwtPointer_4__uset_jouter(this, p_jouter);
    GDSwtPointer_4__uset_c_hidden(this, p_c_hidden);
    Listener__init_0(this);
    if jexc != 0 { return 0; }
    GDSwtPointer_4__initFields(this);
    if jexc != 0 { return 0; }
    return this;
}
GDSwtPointer_4__m_handleEvent_1 :: proc(this: i64, p_event: i64) -> i64 {
    l_event: i64 = p_event;
    jfm := jr_enter();
                jm_dispose_0(GDSwtPointer_4__uget_c_hidden(this));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
    return 0;
}

