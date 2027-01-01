// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.canvas
// jimport org.allbinary.logic.io.file.FileSystem

// jclass GDDirectories extends Object
GDDirectories__sinit: i64 = 0;
GDDirectories__sv_OK: i64 = 0;
GDDirectories__sget_OK :: proc() -> i64 { return jr_str("ok"); }
GDDirectories__sset_OK :: proc(v: i64) -> i64 { if GDDirectories__sinit != 1 { GDDirectories__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDDirectories__sv_OK, v); return v; }
GDDirectories__sv_ERROR: i64 = 0;
GDDirectories__sget_ERROR :: proc() -> i64 { return jr_str("error"); }
GDDirectories__sset_ERROR :: proc(v: i64) -> i64 { if GDDirectories__sinit != 1 { GDDirectories__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDDirectories__sv_ERROR, v); return v; }
GDDirectories__sv_service: i64 = 0;
GDDirectories__sget_service :: proc() -> i64 { if GDDirectories__sinit != 1 { GDDirectories__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDDirectories__sv_service); }
GDDirectories__sset_service :: proc(v: i64) -> i64 { if GDDirectories__sinit != 1 { GDDirectories__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDDirectories__sv_service, v); return v; }
GDDirectories__sbody :: proc() -> i64 {
    jfm := jr_enter();
    jr_sset(&GDDirectories__sv_OK, jr_str("ok"));
    jr_tpop(jfm);
    jr_sset(&GDDirectories__sv_ERROR, jr_str("error"));
    jr_tpop(jfm);
    jr_sset(&GDDirectories__sv_service, GDDirectories__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDDirectories__clinit :: proc() -> i64 {
    if GDDirectories__sinit != 0 { return jr_classInitAgain(GDDirectories__sinit, "org.allbinary.game.canvas.GDDirectories"); }
    GDDirectories__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDDirectories__sinit = 2; return 0; }
    GDDirectories__sbody();
    if jexc != 0 { GDDirectories__sinit = 2; jr_classInitFailed(); }
    return 0;
}
GDDirectories__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDDirectories__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GDDirectories__initFields(this);
}
GDDirectories__new_0 :: proc() -> i64 {
    if GDDirectories__sinit != 1 { GDDirectories__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDDirectories, jsize_GDDirectories);
    GDDirectories__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDDirectories__s_install_1 :: proc(p_service: i64) -> i64 {
    if GDDirectories__sinit != 1 { GDDirectories__clinit(); if jexc != 0 { return 0; } }
    l_service: i64 = p_service;
    jfm := jr_enter();
        GDDirectories__sset_service(l_service);
        jr_tpop(jfm);
    return 0;
}
GDDirectories__s_getInstance_0 :: proc() -> i64 {
    if GDDirectories__sinit != 1 { GDDirectories__clinit(); if jexc != 0 { return 0; } }
    jfm := jr_enter();
        { return jr_ret(GDDirectories__sget_service(), jfm); }
    return 0;
}
GDDirectories__m_desktopPath_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_ret(FileSystem__s_DesktopPath_0(), jfm); }
    return 0;
}
GDDirectories__m_documentsPath_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_ret(jr_str(""), jfm); }
    return 0;
}
GDDirectories__m_makeDirectory_1 :: proc(this: i64, p_path: i64) -> i64 {
    l_path: i64 = p_path;
        { return 0; }
    return 0;
}

