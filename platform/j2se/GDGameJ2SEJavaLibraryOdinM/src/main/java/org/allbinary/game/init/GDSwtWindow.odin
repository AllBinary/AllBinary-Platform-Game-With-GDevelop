// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.init
// jimport org.allbinary.game.canvas.GDProjectEditor
// jimport org.allbinary.game.layout.GDWindow
// jimport org.eclipse.swt.SWT
// jimport org.eclipse.swt.widgets.Display
// jimport org.eclipse.swt.widgets.Event
// jimport org.eclipse.swt.widgets.Listener
// jimport org.eclipse.swt.widgets.Shell

// jclass GDSwtWindow extends GDWindow
// jfield GDSwtWindow isWatching
// jprivate GDSwtWindow watch_1
GDSwtWindow__sinit: i64 = 0;
GDSwtWindow__clinit :: proc() -> i64 {
    if GDSwtWindow__sinit != 0 { return jr_classInitAgain(GDSwtWindow__sinit, "org.allbinary.game.init.GDSwtWindow"); }
    GDSwtWindow__sinit = 1;
    GDWindow__clinit();
    if jexc != 0 { GDSwtWindow__sinit = 2; }
    return 0;
}
GDSwtWindow__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDSwtWindow__init_0 :: proc(this: i64) -> i64 {
    GDWindow__init_0(this);
    if jexc != 0 { return 0; }
    return GDSwtWindow__initFields(this);
}
GDSwtWindow__new_0 :: proc() -> i64 {
    if GDSwtWindow__sinit != 1 { GDSwtWindow__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDSwtWindow, jsize_GDSwtWindow);
    GDSwtWindow__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDSwtWindow__m_watchClose_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        l_display: i64 = jr_own(Display__s_getDefault_0()); defer jr_ldrop(&l_display);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt((jx(jm_isDisposed_0(l_display)) or_break jbody)), jfm) {
            { return 0; }
        }
        jm_asyncExec_1(l_display, (jx(GDSwtWindow_1__new_2(this, l_display)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDSwtWindow__m_watch_1 :: proc(this: i64, p_display: i64) -> i64 {
    l_display: i64 = p_display;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jt(GDSwtWindow__uget_isWatching(this)) || jt((jx(jm_isDisposed_0(l_display)) or_break jbody)))), jfm) {
            { return 0; }
        }
        GDSwtWindow__uset_isWatching(this, 1);
        jr_tpop(jfm);
        jm_addFilter_2(l_display, SWT__sget_Close(), (jx(GDSwtWindow_2__new_1(this)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDSwtWindow__m_close_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        l_display: i64 = jr_own(Display__s_getDefault_0()); defer jr_ldrop(&l_display);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt((jx(jm_isDisposed_0(l_display)) or_break jbody)), jfm) {
            { return 0; }
        }
        jm_asyncExec_1(l_display, (jx(GDSwtWindow_3__new_2(this, l_display)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDSwtWindow__s_closeShells_1 :: proc(p_display: i64) -> i64 {
    if GDSwtWindow__sinit != 1 { GDSwtWindow__clinit(); if jexc != 0 { return 0; } }
    l_display: i64 = p_display;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt((jx(jm_isDisposed_0(l_display)) or_break jbody)), jfm) {
            { return 0; }
        }
        l_shells: i64 = jr_own(jm_getShells_0(l_display)); defer jr_ldrop(&l_shells);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            l_index: i64 = 0; jr_tpop(jfm);
            jfirst_1 := true;
            for {
                if !jfirst_1 {
                    l_index = ji(l_index + 1); jr_tpop(jfm);
                }
                jfirst_1 = false;
                if !jr_tv(jt(jb(l_index < (jx(jr_alen(l_shells)) or_break jbody))), jfm) { break; }
            if jr_tv(jt(jb(jt(jnot((jx(jm_isDisposed_0((jx(jr_aget(l_shells, l_index)) or_break jbody))) or_break jbody))) && jt(jb((jx(jm_getParent_0((jx(jr_aget(l_shells, l_index)) or_break jbody))) or_break jbody) == 0)))), jfm) {
                jm_dispose_0((jx(jr_aget(l_shells, l_index)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            }
        }
    }
    return 0;
}

// jclass GDSwtWindow_1 extends Runnable
// jfield GDSwtWindow_1 jouter c_display
// jref GDSwtWindow_1 jouter c_display
// jouter GDSwtWindow_1 GDSwtWindow
GDSwtWindow_1__clinit :: proc() -> i64 { return 0; }
GDSwtWindow_1__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDSwtWindow_1__new_2 :: proc(p_jouter: i64, p_c_display: i64) -> i64 {
    Runnable__clinit(); if jexc != 0 { return 0; }
    this := jnew(jcid_GDSwtWindow_1, jsize_GDSwtWindow_1);
    GDSwtWindow_1__uset_jouter(this, p_jouter);
    GDSwtWindow_1__uset_c_display(this, p_c_display);
    Runnable__init_0(this);
    if jexc != 0 { return 0; }
    GDSwtWindow_1__initFields(this);
    if jexc != 0 { return 0; }
    return this;
}
GDSwtWindow_1__m_run_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
                jm_watch_1(GDSwtWindow_1__uget_jouter(this), GDSwtWindow_1__uget_c_display(this));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
    return 0;
}

// jclass GDSwtWindow_2 extends Listener
// jfield GDSwtWindow_2 jouter
// jref GDSwtWindow_2 jouter
// jouter GDSwtWindow_2 GDSwtWindow
GDSwtWindow_2__clinit :: proc() -> i64 { return 0; }
GDSwtWindow_2__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDSwtWindow_2__new_1 :: proc(p_jouter: i64) -> i64 {
    Listener__clinit(); if jexc != 0 { return 0; }
    this := jnew(jcid_GDSwtWindow_2, jsize_GDSwtWindow_2);
    GDSwtWindow_2__uset_jouter(this, p_jouter);
    Listener__init_0(this);
    if jexc != 0 { return 0; }
    GDSwtWindow_2__initFields(this);
    if jexc != 0 { return 0; }
    return this;
}
GDSwtWindow_2__m_handleEvent_1 :: proc(this: i64, p_event: i64) -> i64 {
    l_event: i64 = jr_own(p_event); defer jr_ldrop(&l_event);
    jfm := jr_enter();
    jbody: {
                if jr_tv(jt(jnot((jb(jisa(jclass((jx(jgetf_widget(l_event)) or_break jbody)), jcid_Shell))))), jfm) {
                    { return 0; }
                }
                l_shell: i64 = jr_own(jgetf_widget(l_event)); defer jr_ldrop(&l_shell);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb(jt(jb((jx(jm_getParent_0(l_shell)) or_break jbody) != 0)) || jt((jx(jm_mayClose_0((jx(GDProjectEditor__s_getInstance_0()) or_break jbody))) or_break jbody)))), jfm) {
                    { return 0; }
                }
                jsetf_doit(l_event, 0);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jsetf_type(l_event, SWT__sget_None());
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt((jx(jm_getMinimized_0(l_shell)) or_break jbody)), jfm) {
                    jm_setMinimized_1(l_shell, 0);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                jm_setActive_0(l_shell);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
    }
    return 0;
}

// jclass GDSwtWindow_3 extends Runnable
// jfield GDSwtWindow_3 jouter c_display
// jref GDSwtWindow_3 jouter c_display
// jouter GDSwtWindow_3 GDSwtWindow
GDSwtWindow_3__clinit :: proc() -> i64 { return 0; }
GDSwtWindow_3__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDSwtWindow_3__new_2 :: proc(p_jouter: i64, p_c_display: i64) -> i64 {
    Runnable__clinit(); if jexc != 0 { return 0; }
    this := jnew(jcid_GDSwtWindow_3, jsize_GDSwtWindow_3);
    GDSwtWindow_3__uset_jouter(this, p_jouter);
    GDSwtWindow_3__uset_c_display(this, p_c_display);
    Runnable__init_0(this);
    if jexc != 0 { return 0; }
    GDSwtWindow_3__initFields(this);
    if jexc != 0 { return 0; }
    return this;
}
GDSwtWindow_3__m_run_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
                GDSwtWindow__s_closeShells_1(GDSwtWindow_3__uget_c_display(this));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
    return 0;
}

