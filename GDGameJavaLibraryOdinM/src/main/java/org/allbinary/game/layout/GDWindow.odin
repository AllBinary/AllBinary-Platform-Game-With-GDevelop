// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.layout

// jclass GDWindow extends Object
GDWindow__sinit: i64 = 0;
GDWindow__sv_instance: i64 = 0;
GDWindow__sget_instance :: proc() -> i64 { if GDWindow__sinit != 1 { GDWindow__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDWindow__sv_instance); }
GDWindow__sset_instance :: proc(v: i64) -> i64 { if GDWindow__sinit != 1 { GDWindow__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDWindow__sv_instance, v); return v; }
GDWindow__sbody :: proc() -> i64 {
    jfm := jr_enter();
    jr_sset(&GDWindow__sv_instance, GDWindow__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDWindow__clinit :: proc() -> i64 {
    if GDWindow__sinit != 0 { return jr_classInitAgain(GDWindow__sinit, "org.allbinary.game.layout.GDWindow"); }
    GDWindow__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDWindow__sinit = 2; return 0; }
    GDWindow__sbody();
    if jexc != 0 { GDWindow__sinit = 2; jr_classInitFailed(); }
    return 0;
}
GDWindow__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDWindow__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GDWindow__initFields(this);
}
GDWindow__new_0 :: proc() -> i64 {
    if GDWindow__sinit != 1 { GDWindow__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDWindow, jsize_GDWindow);
    GDWindow__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDWindow__s_getInstance_0 :: proc() -> i64 {
    if GDWindow__sinit != 1 { GDWindow__clinit(); if jexc != 0 { return 0; } }
    jfm := jr_enter();
        { return jr_ret(GDWindow__sget_instance(), jfm); }
    return 0;
}
GDWindow__s_install_1 :: proc(p_window: i64) -> i64 {
    if GDWindow__sinit != 1 { GDWindow__clinit(); if jexc != 0 { return 0; } }
    l_window: i64 = p_window;
    jfm := jr_enter();
        GDWindow__sset_instance(l_window);
        jr_tpop(jfm);
    return 0;
}
GDWindow__m_watchClose_0 :: proc(this: i64) -> i64 {
    return 0;
}
GDWindow__m_close_0 :: proc(this: i64) -> i64 {
    return 0;
}

