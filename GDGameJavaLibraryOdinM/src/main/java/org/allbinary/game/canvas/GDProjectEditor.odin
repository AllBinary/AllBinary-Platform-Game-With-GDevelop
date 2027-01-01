// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.canvas
// jimport javax.microedition.lcdui.Graphics

// jclass GDProjectEditor extends Object
GDProjectEditor__sinit: i64 = 0;
GDProjectEditor__sv_service: i64 = 0;
GDProjectEditor__sget_service :: proc() -> i64 { if GDProjectEditor__sinit != 1 { GDProjectEditor__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDProjectEditor__sv_service); }
GDProjectEditor__sset_service :: proc(v: i64) -> i64 { if GDProjectEditor__sinit != 1 { GDProjectEditor__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDProjectEditor__sv_service, v); return v; }
GDProjectEditor__sbody :: proc() -> i64 {
    jfm := jr_enter();
    jr_sset(&GDProjectEditor__sv_service, GDProjectEditor__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDProjectEditor__clinit :: proc() -> i64 {
    if GDProjectEditor__sinit != 0 { return jr_classInitAgain(GDProjectEditor__sinit, "org.allbinary.game.canvas.GDProjectEditor"); }
    GDProjectEditor__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDProjectEditor__sinit = 2; return 0; }
    GDProjectEditor__sbody();
    if jexc != 0 { GDProjectEditor__sinit = 2; jr_classInitFailed(); }
    return 0;
}
GDProjectEditor__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDProjectEditor__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GDProjectEditor__initFields(this);
}
GDProjectEditor__new_0 :: proc() -> i64 {
    if GDProjectEditor__sinit != 1 { GDProjectEditor__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDProjectEditor, jsize_GDProjectEditor);
    GDProjectEditor__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDProjectEditor__s_install_1 :: proc(p_service: i64) -> i64 {
    if GDProjectEditor__sinit != 1 { GDProjectEditor__clinit(); if jexc != 0 { return 0; } }
    l_service: i64 = p_service;
    jfm := jr_enter();
        GDProjectEditor__sset_service(l_service);
        jr_tpop(jfm);
    return 0;
}
GDProjectEditor__s_getInstance_0 :: proc() -> i64 {
    if GDProjectEditor__sinit != 1 { GDProjectEditor__clinit(); if jexc != 0 { return 0; } }
    jfm := jr_enter();
        { return jr_ret(GDProjectEditor__sget_service(), jfm); }
    return 0;
}
GDProjectEditor__m_run_2 :: proc(this: i64, p_command: i64, p_argument: i64) -> i64 {
    l_command: i64 = p_command;
    l_argument: i64 = p_argument;
    jfm := jr_enter();
        { return jr_ret(jr_str(""), jfm); }
    return 0;
}
GDProjectEditor__m_text_3 :: proc(this: i64, p_part: i64, p_row: i64, p_key: i64) -> i64 {
    l_part: i64 = p_part;
    l_row: i64 = p_row;
    l_key: i64 = p_key;
    jfm := jr_enter();
        { return jr_ret(jr_str(""), jfm); }
    return 0;
}
GDProjectEditor__m_number_3 :: proc(this: i64, p_part: i64, p_row: i64, p_key: i64) -> i64 {
    l_part: i64 = p_part;
    l_row: i64 = p_row;
    l_key: i64 = p_key;
        { return 0; }
    return 0;
}
GDProjectEditor__m_mayClose_0 :: proc(this: i64) -> i64 {
        { return 1; }
    return 0;
}
GDProjectEditor__m_paintPart_6 :: proc(this: i64, p_graphics: i64, p_part: i64, p_x: i64, p_y: i64, p_width: i64, p_height: i64) -> i64 {
    l_graphics: i64 = p_graphics;
    l_part: i64 = p_part;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    return 0;
}

