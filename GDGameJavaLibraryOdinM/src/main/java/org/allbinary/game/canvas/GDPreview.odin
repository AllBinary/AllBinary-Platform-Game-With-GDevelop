// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.canvas

// jclass GDPreview extends Object
GDPreview__sinit: i64 = 0;
GDPreview__sv_service: i64 = 0;
GDPreview__sget_service :: proc() -> i64 { if GDPreview__sinit != 1 { GDPreview__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDPreview__sv_service); }
GDPreview__sset_service :: proc(v: i64) -> i64 { if GDPreview__sinit != 1 { GDPreview__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDPreview__sv_service, v); return v; }
GDPreview__sbody :: proc() -> i64 {
    jfm := jr_enter();
    jr_sset(&GDPreview__sv_service, GDPreview__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDPreview__clinit :: proc() -> i64 {
    if GDPreview__sinit != 0 { return jr_classInitAgain(GDPreview__sinit, "org.allbinary.game.canvas.GDPreview"); }
    GDPreview__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDPreview__sinit = 2; return 0; }
    GDPreview__sbody();
    if jexc != 0 { GDPreview__sinit = 2; jr_classInitFailed(); }
    return 0;
}
GDPreview__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDPreview__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GDPreview__initFields(this);
}
GDPreview__new_0 :: proc() -> i64 {
    if GDPreview__sinit != 1 { GDPreview__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDPreview, jsize_GDPreview);
    GDPreview__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDPreview__s_install_1 :: proc(p_service: i64) -> i64 {
    if GDPreview__sinit != 1 { GDPreview__clinit(); if jexc != 0 { return 0; } }
    l_service: i64 = p_service;
    jfm := jr_enter();
        GDPreview__sset_service(l_service);
        jr_tpop(jfm);
    return 0;
}
GDPreview__s_getInstance_0 :: proc() -> i64 {
    if GDPreview__sinit != 1 { GDPreview__clinit(); if jexc != 0 { return 0; } }
    jfm := jr_enter();
        { return jr_ret(GDPreview__sget_service(), jfm); }
    return 0;
}
GDPreview__m_load_1 :: proc(this: i64, p_path: i64) -> i64 {
    l_path: i64 = p_path;
    return 0;
}
GDPreview__m_show_0 :: proc(this: i64) -> i64 {
    return 0;
}
GDPreview__m_show_2 :: proc(this: i64, p_path: i64, p_text: i64) -> i64 {
    l_path: i64 = p_path;
    l_text: i64 = p_text;
    return 0;
}

