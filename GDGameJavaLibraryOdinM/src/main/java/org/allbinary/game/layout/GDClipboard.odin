// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.layout

// jclass GDClipboard extends Object
GDClipboard__sinit: i64 = 0;
GDClipboard__sv_instance: i64 = 0;
GDClipboard__sget_instance :: proc() -> i64 { if GDClipboard__sinit != 1 { GDClipboard__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDClipboard__sv_instance); }
GDClipboard__sset_instance :: proc(v: i64) -> i64 { if GDClipboard__sinit != 1 { GDClipboard__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDClipboard__sv_instance, v); return v; }
GDClipboard__sbody :: proc() -> i64 {
    jfm := jr_enter();
    jr_sset(&GDClipboard__sv_instance, GDClipboard__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDClipboard__clinit :: proc() -> i64 {
    if GDClipboard__sinit != 0 { return jr_classInitAgain(GDClipboard__sinit, "org.allbinary.game.layout.GDClipboard"); }
    GDClipboard__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDClipboard__sinit = 2; return 0; }
    GDClipboard__sbody();
    if jexc != 0 { GDClipboard__sinit = 2; jr_classInitFailed(); }
    return 0;
}
GDClipboard__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDClipboard__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GDClipboard__initFields(this);
}
GDClipboard__new_0 :: proc() -> i64 {
    if GDClipboard__sinit != 1 { GDClipboard__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDClipboard, jsize_GDClipboard);
    GDClipboard__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDClipboard__s_getInstance_0 :: proc() -> i64 {
    if GDClipboard__sinit != 1 { GDClipboard__clinit(); if jexc != 0 { return 0; } }
    jfm := jr_enter();
        { return jr_ret(GDClipboard__sget_instance(), jfm); }
    return 0;
}
GDClipboard__s_install_1 :: proc(p_clipboard: i64) -> i64 {
    if GDClipboard__sinit != 1 { GDClipboard__clinit(); if jexc != 0 { return 0; } }
    l_clipboard: i64 = p_clipboard;
    jfm := jr_enter();
        GDClipboard__sset_instance(l_clipboard);
        jr_tpop(jfm);
    return 0;
}
GDClipboard__m_watchPaste_0 :: proc(this: i64) -> i64 {
    return 0;
}

