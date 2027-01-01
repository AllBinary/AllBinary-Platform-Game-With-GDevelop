// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.layout
// jimport java.io.File

// jclass GDScreenshot extends Object
GDScreenshot__sinit: i64 = 0;
GDScreenshot__sv_backend: i64 = 0;
GDScreenshot__sget_backend :: proc() -> i64 { if GDScreenshot__sinit != 1 { GDScreenshot__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDScreenshot__sv_backend); }
GDScreenshot__sset_backend :: proc(v: i64) -> i64 { if GDScreenshot__sinit != 1 { GDScreenshot__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDScreenshot__sv_backend, v); return v; }
GDScreenshot__sbody :: proc() -> i64 {
    jfm := jr_enter();
    jr_sset(&GDScreenshot__sv_backend, GDScreenshot__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDScreenshot__clinit :: proc() -> i64 {
    if GDScreenshot__sinit != 0 { return jr_classInitAgain(GDScreenshot__sinit, "org.allbinary.game.layout.GDScreenshot"); }
    GDScreenshot__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDScreenshot__sinit = 2; return 0; }
    GDScreenshot__sbody();
    if jexc != 0 { GDScreenshot__sinit = 2; jr_classInitFailed(); }
    return 0;
}
GDScreenshot__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDScreenshot__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GDScreenshot__initFields(this);
}
GDScreenshot__new_0 :: proc() -> i64 {
    if GDScreenshot__sinit != 1 { GDScreenshot__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDScreenshot, jsize_GDScreenshot);
    GDScreenshot__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDScreenshot__s_install_1 :: proc(p_service: i64) -> i64 {
    if GDScreenshot__sinit != 1 { GDScreenshot__clinit(); if jexc != 0 { return 0; } }
    l_service: i64 = p_service;
    jfm := jr_enter();
        GDScreenshot__sset_backend(l_service);
        jr_tpop(jfm);
    return 0;
}
GDScreenshot__s_getInstance_0 :: proc() -> i64 {
    if GDScreenshot__sinit != 1 { GDScreenshot__clinit(); if jexc != 0 { return 0; } }
    jfm := jr_enter();
        { return jr_ret(GDScreenshot__sget_backend(), jfm); }
    return 0;
}
GDScreenshot__m_desktopPath_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        { return jr_ret(jm_getPath_0((jx(File__new_2((jx(System__s_getProperty_1(jr_str("user.home"))) or_break jbody), jr_str("Desktop"))) or_break jbody)), jfm); }
    }
    return 0;
}
GDScreenshot__m_save_1 :: proc(this: i64, p_filename: i64) -> i64 {
    l_filename: i64 = p_filename;
    jfm := jr_enter();
        jthrow(UnsupportedOperationException__new_1(jr_str("No screenshot backend installed")));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}

